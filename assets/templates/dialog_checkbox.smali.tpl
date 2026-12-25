.class public final Lbomoko/gen/{{CLS}};
.super Ljava/lang/Object;
.source "{{CLS}}.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# static fields
.field public static final FORCE:I = {{FORCE}}

.field public static final LINK:Ljava/lang/String; = "{{LINK}}"

.field public static shown:Z


# instance fields
.field public ctx:Landroid/content/Context;

.field public density:F

.field public dialog:Landroid/app/Dialog;

.field public later:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lbomoko/gen/{{CLS}};->density:F

    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .locals 3

    :try_start_0
    sget-boolean v0, Lbomoko/gen/{{CLS}};->shown:Z

    if-nez v0, :goto_0

    const/4 v0, 0x1

    sput-boolean v0, Lbomoko/gen/{{CLS}};->shown:Z

    new-instance v0, Lbomoko/gen/{{CLS}};

    invoke-direct {v0, p0}, Lbomoko/gen/{{CLS}};-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

# dp -> pixels
.method public dp(F)I
    .locals 1

    iget v0, p0, Lbomoko/gen/{{CLS}};->density:F

    mul-float/2addr v0, p1

    float-to-int v0, v0

    return v0
.end method

# Largeur de la carte : 320dp max, sans depasser l'ecran
.method public cardWidth()I
    .locals 3

    const/high16 v0, 0x43a00000    # 320.0f

    invoke-direct {p0, v0}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v0

    iget-object v1, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v2, 0x42200000    # 40.0f

    invoke-direct {p0, v2}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

# Forme arrondie (couleur, rayon en dp, couleur du contour ou 0)
.method public shape(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v1, p2

    iget v2, p0, Lbomoko/gen/{{CLS}};->density:F

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p3, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v1

    invoke-virtual {v0, v1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

# Degrade violet -> cyan (rayon en dp)
.method public gradient(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 5

    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2, v0, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    int-to-float v3, p1

    iget v4, p0, Lbomoko/gen/{{CLS}};->density:F

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v2

    :array_0
    .array-data 4
        {{C_ACC1}}
        {{C_ACC2}}
    .end array-data
.end method

# Texte centre (texte, taille sp, couleur, gras)
.method public text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz p4, :cond_0

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method

# Parametres de mise en page (largeur px, hauteur px, marge haute dp)
.method public lp(IIF)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, p3}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lbomoko/gen/{{CLS}};->box:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

    const-string v1, "{{CLS}}_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hide"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_a
    iget-object v0, p0, Lbomoko/gen/{{CLS}};->later:Landroid/view/View;

    if-eq p1, v0, :cond_0

    sget-object v0, Lbomoko/gen/{{CLS}};->LINK:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v2, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    sget v0, Lbomoko/gen/{{CLS}};->FORCE:I

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lbomoko/gen/{{CLS}};->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    return-void

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public run()V
    .locals 11

    :try_start_0
    iget-object v1, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

    const-string v2, "{{CLS}}_prefs"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "hide"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_9

    return-void

    :cond_9

    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lbomoko/gen/{{CLS}};->dialog:Landroid/app/Dialog;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_0

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v4, -0x2

    invoke-virtual {v3, v4, v4}, Landroid/view/Window;->setLayout(II)V

    :cond_0
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v6, {{C_CARD}}

    const/16 v7, 0x1c

    const v8, -0xd9d4ab    # 0xff262b55

    invoke-direct {p0, v6, v7, v8}, Lbomoko/gen/{{CLS}};->shape(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-direct {p0, v6}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v6

    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    # ----- pastille icone -----
    const-string v6, "{{ICON}}"

    const/high16 v7, 0x41c00000    # 24.0f

    const/4 v8, -0x1

    const/4 v9, 0x1

    invoke-direct {p0, v6, v7, v8, v9}, Lbomoko/gen/{{CLS}};->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x1c

    invoke-direct {p0, v7}, Lbomoko/gen/{{CLS}};->gradient(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v7, 0x42600000    # 56.0f

    invoke-direct {p0, v7}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v7

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v2, v8, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v6, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    # ----- titre -----
    const-string v6, "{{TITLE}}"

    const/high16 v7, 0x41a00000    # 20.0f

    const/4 v8, -0x1

    const/4 v9, 0x1

    invoke-direct {p0, v6, v7, v8, v9}, Lbomoko/gen/{{CLS}};->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v7, -0x1

    const/4 v8, -0x2

    const/high16 v9, 0x41800000    # 16.0f

    invoke-direct {p0, v7, v8, v9}, Lbomoko/gen/{{CLS}};->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    # ----- message -----
    const-string v6, "{{MESSAGE}}"

    const/high16 v7, 0x41700000    # 15.0f

    const v8, -0x655c39    # 0xff9aa3c7

    const/4 v9, 0x0

    invoke-direct {p0, v6, v7, v8, v9}, Lbomoko/gen/{{CLS}};->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v7, -0x1

    const/4 v8, -0x2

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v7, v8, v9}, Lbomoko/gen/{{CLS}};->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    # ----- case a cocher -----
    new-instance v6, Landroid/widget/CheckBox;

    invoke-direct {v6, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v7, "{{CHECKBOX}}"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v7, -0x655c39    # 0xff9aa3c7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    iput-object v6, p0, Lbomoko/gen/{{CLS}};->box:Landroid/widget/CheckBox;

    const/4 v7, -0x1

    const/4 v8, -0x2

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v7, v8, v9}, Lbomoko/gen/{{CLS}};->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    # ----- bouton principal -----
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v7, "{{BUTTON}}"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, -0x1

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v7, 0x10

    invoke-direct {p0, v7}, Lbomoko/gen/{{CLS}};->gradient(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x15

    if-lt v8, v9, :cond_1

    const v8, 0x40ffffff

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    new-instance v9, Landroid/graphics/drawable/RippleDrawable;

    const/4 v10, 0x0

    invoke-direct {v9, v8, v7, v10}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    invoke-virtual {v6, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v7, 0x42500000    # 52.0f

    invoke-direct {p0, v7}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v7

    const/4 v8, -0x1

    const/high16 v9, 0x41b00000    # 22.0f

    invoke-direct {p0, v8, v7, v9}, Lbomoko/gen/{{CLS}};->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    # ----- bouton secondaire (optionnel) -----
    const-string v6, "{{LATER}}"

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_2

    const/high16 v7, 0x41600000    # 14.0f

    const v8, -0x655c39    # 0xff9aa3c7

    const/4 v9, 0x0

    invoke-direct {p0, v6, v7, v8, v9}, Lbomoko/gen/{{CLS}};->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v6, v8, v7, v8, v7}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v6, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v6, p0, Lbomoko/gen/{{CLS}};->later:Landroid/view/View;

    const/4 v7, -0x1

    const/4 v8, -0x2

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {p0, v7, v8, v9}, Lbomoko/gen/{{CLS}};->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_2
    # ----- affichage -----
    invoke-direct {p0}, Lbomoko/gen/{{CLS}};->cardWidth()I

    move-result v6

    new-instance v7, Landroid/view/ViewGroup$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v6, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v7}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget v6, Lbomoko/gen/{{CLS}};->FORCE:I

    xor-int/lit8 v6, v6, 0x1

    invoke-virtual {v0, v6}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v0, v6}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/view/View;->setAlpha(F)V

    const v6, 0x3f6b851f    # 0.92f

    invoke-virtual {v5, v6}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setScaleY(F)V

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-direct {p0, v6}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v6, v7}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v7}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6, v7}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    const-wide/16 v7, 0x1c2

    invoke-virtual {v6, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->start()V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return-void

    :catch_0
    move-exception v0

    goto :goto_1
.end method
