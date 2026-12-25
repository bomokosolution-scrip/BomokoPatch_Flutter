.class public final Lbomoko/gen/{{CLS}};
.super Ljava/lang/Object;
.source "{{CLS}}.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public ctx:Landroid/content/Context;

.field public density:F

.field public dialog:Landroid/app/Dialog;

.field public handler:Landroid/os/Handler;

.field public phase:I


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

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lbomoko/gen/{{CLS}};->handler:Landroid/os/Handler;

    return-void
.end method

.method public static show(Landroid/content/Context;)V
    .locals 2

    :try_start_0
    new-instance v0, Lbomoko/gen/{{CLS}};

    invoke-direct {v0, p0}, Lbomoko/gen/{{CLS}};-><init>(Landroid/content/Context;)V

    iget-object v1, v0, Lbomoko/gen/{{CLS}};->handler:Landroid/os/Handler;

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

# Degrade violet -> cyan (rayon en dp)
.method public gradient(I)Landroid/graphics/drawable/GradientDrawable;
    .locals 5

    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->{{DIRECTION}}:Landroid/graphics/drawable/GradientDrawable$Orientation;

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

# virtual methods
.method public run()V
    .locals 9

    :try_start_0
    iget v0, p0, Lbomoko/gen/{{CLS}};->phase:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lbomoko/gen/{{CLS}};->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput v0, p0, Lbomoko/gen/{{CLS}};->phase:I

    iget-object v1, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

    new-instance v2, Landroid/app/Dialog;

    invoke-direct {v2, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lbomoko/gen/{{CLS}};->dialog:Landroid/app/Dialog;

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_1

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/view/Window;->clearFlags(I)V

    const/16 v4, 0x18

    invoke-virtual {v3, v4}, Landroid/view/Window;->addFlags(I)V

    const/16 v4, {{POSITION}}

    invoke-virtual {v3, v4}, Landroid/view/Window;->setGravity(I)V

    const/4 v4, -0x2

    invoke-virtual {v3, v4, v4}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {v3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v4

    const v5, {{OFFSET}}

    int-to-float v5, v5

    invoke-direct {p0, v5}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v5

    iput v5, v4, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {v3, v4}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_1
    const-string v4, "{{MESSAGE}}"

    const/high16 v5, 0x41600000    # 14.0f

    const v6, {{C_TEXT}}

    const/4 v7, 0x1

    invoke-direct {p0, v4, v5, v6, v7}, Lbomoko/gen/{{CLS}};->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x43a00000    # 320.0f

    invoke-direct {p0, v5}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxWidth(I)V

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {p0, v5}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {p0, v6}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v6

    invoke-virtual {v4, v5, v6, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    const/16 v5, 0x18

    invoke-direct {p0, v5}, Lbomoko/gen/{{CLS}};->gradient(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {p0, v5}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v4}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v5, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    const-wide/16 v6, 0x15e

    invoke-virtual {v5, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->start()V

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    iget-object v5, p0, Lbomoko/gen/{{CLS}};->handler:Landroid/os/Handler;

    const-wide/32 v6, {{DURATION}}

    invoke-virtual {v5, p0, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
