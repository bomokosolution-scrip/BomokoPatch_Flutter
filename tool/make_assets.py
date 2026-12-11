"""Genere l'icone (tous les mipmap) et les animations Lottie. Usage : python3 tool/make_assets.py"""
import json, os, math
from PIL import Image, ImageDraw, ImageFont, ImageFilter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RES = os.path.join(ROOT, "android_overlay/app/src/main/res")
C1, C2 = (139, 92, 246), (6, 182, 212)
FONT = "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"

def gradient(size):
    img = Image.new("RGB", (size, size))
    px = img.load()
    for y in range(size):
        for x in range(size):
            t = (x + y) / (2 * (size - 1))
            px[x, y] = tuple(int(C1[i] + (C2[i] - C1[i]) * t) for i in range(3))
    return img

def glyph(size, with_bg_shadow=True):
    """Calque transparent : lettre B + etincelle, dans la zone sure (66%)."""
    layer = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    f = ImageFont.truetype(FONT, int(size * 0.50))
    bbox = d.textbbox((0, 0), "B", font=f)
    w, h = bbox[2] - bbox[0], bbox[3] - bbox[1]
    x = (size - w) / 2 - bbox[0] - size * 0.015
    y = (size - h) / 2 - bbox[1] + size * 0.01
    if with_bg_shadow:
        sh = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        ImageDraw.Draw(sh).text((x, y + size * 0.015), "B", font=f, fill=(20, 10, 60, 90))
        layer = Image.alpha_composite(layer, sh.filter(ImageFilter.GaussianBlur(size * 0.012)))
        d = ImageDraw.Draw(layer)
    d.text((x, y), "B", font=f, fill=(255, 255, 255, 255))
    # etincelle (losange concave) en haut a droite
    cx, cy, r = size * 0.70, size * 0.29, size * 0.085
    pts = []
    for i in range(8):
        a = math.pi / 4 * i - math.pi / 2
        rr = r if i % 2 == 0 else r * 0.28
        pts.append((cx + rr * math.cos(a), cy + rr * math.sin(a)))
    d.polygon(pts, fill=(255, 255, 255, 255))
    return layer

def rounded_mask(size, radius_ratio):
    m = Image.new("L", (size, size), 0)
    ImageDraw.Draw(m).rounded_rectangle([0, 0, size - 1, size - 1], radius=int(size * radius_ratio), fill=255)
    return m

def circle_mask(size):
    m = Image.new("L", (size, size), 0)
    ImageDraw.Draw(m).ellipse([0, 0, size - 1, size - 1], fill=255)
    return m

BIG = 1024
bg = gradient(BIG)
g_full = glyph(BIG)
# icone de base pleine (Play Store / asset)
base = bg.convert("RGBA")
base = Image.alpha_composite(base, g_full)
legacy_sq = Image.new("RGBA", (BIG, BIG), (0, 0, 0, 0)); legacy_sq.paste(base, (0, 0), rounded_mask(BIG, 0.22))
legacy_rd = Image.new("RGBA", (BIG, BIG), (0, 0, 0, 0)); legacy_rd.paste(base, (0, 0), circle_mask(BIG))
# calque adaptatif : le glyphe tient dans 66% du carre 108dp
fg_big = Image.new("RGBA", (BIG, BIG), (0, 0, 0, 0))
small = glyph(int(BIG * 0.80))
fg_big.paste(small, (int(BIG * 0.10), int(BIG * 0.10)), small)

dens = {"mdpi": (48, 108), "hdpi": (72, 162), "xhdpi": (96, 216), "xxhdpi": (144, 324), "xxxhdpi": (192, 432)}
for name, (ic, fg) in dens.items():
    d = os.path.join(RES, f"mipmap-{name}"); os.makedirs(d, exist_ok=True)
    legacy_sq.resize((ic, ic), Image.LANCZOS).save(os.path.join(d, "ic_launcher.png"))
    legacy_rd.resize((ic, ic), Image.LANCZOS).save(os.path.join(d, "ic_launcher_round.png"))
    fg_big.resize((fg, fg), Image.LANCZOS).save(os.path.join(d, "ic_launcher_foreground.png"))
os.makedirs(os.path.join(ROOT, "assets/images"), exist_ok=True)
legacy_sq.resize((512, 512), Image.LANCZOS).save(os.path.join(ROOT, "assets/images/icon.png"))

open(os.path.join(RES, "drawable/ic_launcher_bg.xml"), "w").write("""<?xml version="1.0" encoding="utf-8"?>
<shape xmlns:android="http://schemas.android.com/apk/res/android" android:shape="rectangle">
    <gradient android:angle="315" android:startColor="#FF8B5CF6" android:endColor="#FF06B6D4" android:type="linear"/>
</shape>
""")
adaptive = """<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/ic_launcher_bg"/>
    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>
</adaptive-icon>
"""
for n in ("ic_launcher.xml", "ic_launcher_round.xml"):
    open(os.path.join(RES, "mipmap-anydpi-v26", n), "w").write(adaptive)

# ---------------------------------------------------------------- Lottie
def col(c): return [c[0] / 255, c[1] / 255, c[2] / 255, 1]
EASE = {"i": {"x": [0.42], "y": [1]}, "o": {"x": [0.58], "y": [0]}}
LIN = {"i": {"x": [1], "y": [1]}, "o": {"x": [0], "y": [0]}}
def kf(frames, ease=EASE):
    out = []
    for idx, (t, s) in enumerate(frames):
        k = {"t": t, "s": s if isinstance(s, list) else [s]}
        if idx < len(frames) - 1: k.update(ease)
        out.append(k)
    return {"a": 1, "k": out}
def st(v): return {"a": 0, "k": v}
def tr(p=(0, 0), s=(100, 100)):
    return {"ty": "tr", "p": st(list(p)), "a": st([0, 0]), "s": st(list(s)), "r": st(0), "o": st(100), "sk": st(0), "sa": st(0)}
def ring(size, color, width, trim_end, name):
    return {"ty": "gr", "nm": name, "it": [
        {"ty": "el", "p": st([0, 0]), "s": st([size, size]), "nm": "e"},
        {"ty": "st", "c": st(col(color)), "o": st(100), "w": st(width), "lc": 2, "lj": 2, "nm": "s"},
        {"ty": "tm", "s": st(0), "e": st(trim_end), "o": st(0), "m": 1, "nm": "t"},
        tr()]}
def dot(size, color, name):
    return {"ty": "gr", "nm": name, "it": [
        {"ty": "el", "p": st([0, 0]), "s": st([size, size]), "nm": "e"},
        {"ty": "fl", "c": st(col(color)), "o": st(100), "r": 1, "nm": "f"}, tr()]}
def layer(ind, name, shapes, ks_over, op):
    ks = {"o": st(100), "r": st(0), "p": st([100, 100, 0]), "a": st([0, 0, 0]), "s": st([100, 100, 100])}
    ks.update(ks_over)
    return {"ddd": 0, "ind": ind, "ty": 4, "nm": name, "sr": 1, "ks": ks, "ao": 0, "shapes": shapes, "ip": 0, "op": op, "st": 0, "bm": 0}
def comp(name, layers, op, fr=30):
    return {"v": "5.7.0", "fr": fr, "ip": 0, "op": op, "w": 200, "h": 200, "nm": name, "ddd": 0, "assets": [], "layers": layers}

# hero : deux anneaux tournants + point central qui pulse + orbites
hero = comp("hero", [
    layer(1, "centre", [dot(34, (255, 255, 255), "c")], {"s": kf([(0, [88, 88, 100]), (45, [118, 118, 100]), (90, [88, 88, 100])])}, 90),
    layer(2, "halo", [dot(70, C2, "h")], {"o": kf([(0, 35), (45, 8), (90, 35)]), "s": kf([(0, [90, 90, 100]), (45, [140, 140, 100]), (90, [90, 90, 100])])}, 90),
    layer(3, "anneau1", [ring(128, C1, 9, 62, "r1")], {"r": kf([(0, 0), (90, 360)], LIN)}, 90),
    layer(4, "anneau2", [ring(164, C2, 7, 45, "r2")], {"r": kf([(0, 360), (90, 0)], LIN)}, 90),
    layer(5, "orbite", [ring(98, (255, 255, 255), 3, 25, "r3")], {"r": kf([(0, 0), (60, 360)], LIN)}, 90),
], 90)
# succes : cercle qui grandit puis coche qui se dessine
check = {"ty": "gr", "nm": "coche", "it": [
    {"ty": "sh", "ks": {"a": 0, "k": {"i": [[0, 0], [0, 0], [0, 0]], "o": [[0, 0], [0, 0], [0, 0]], "v": [[-24, 2], [-7, 20], [26, -18]], "c": False}}, "nm": "p"},
    {"ty": "st", "c": st(col((255, 255, 255))), "o": st(100), "w": st(11), "lc": 2, "lj": 2, "nm": "s"},
    {"ty": "tm", "s": st(0), "e": kf([(0, 0), (22, 0), (42, 100)]), "o": st(0), "m": 1, "nm": "t"},
    tr()]}
success = comp("success", [
    layer(1, "coche", [check], {}, 60),
    layer(2, "disque", [{"ty": "gr", "nm": "d", "it": [
        {"ty": "el", "p": st([0, 0]), "s": st([120, 120]), "nm": "e"},
        {"ty": "gf", "o": st(100), "r": 1, "t": 1, "s": st([-60, -60]), "e": st([60, 60]),
         "g": {"p": 2, "k": st([0, C1[0] / 255, C1[1] / 255, C1[2] / 255, 1, C2[0] / 255, C2[1] / 255, C2[2] / 255])}, "nm": "g"},
        tr()]}], {"s": kf([(0, [0, 0, 100]), (16, [112, 112, 100]), (24, [100, 100, 100])])}, 60),
    layer(3, "onde", [ring(120, C2, 4, 100, "o")], {"o": kf([(14, 70), (50, 0)]), "s": kf([(14, [100, 100, 100]), (50, [170, 170, 100])])}, 60),
], 60)
os.makedirs(os.path.join(ROOT, "assets/lottie"), exist_ok=True)
json.dump(hero, open(os.path.join(ROOT, "assets/lottie/hero.json"), "w"), separators=(",", ":"))
json.dump(success, open(os.path.join(ROOT, "assets/lottie/success.json"), "w"), separators=(",", ":"))
print("ok")
