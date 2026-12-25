.class public final Lbomoko/gen/{{CLS}};
.super Ljava/lang/Object;
.source "{{CLS}}.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# static fields
.field private static final FIREBASE_URL:Ljava/lang/String; = "{{FIREBASE_URL}}"


# instance fields
.field private ctx:Landroid/content/Context;

.field private density:F

.field private dialog:Landroid/app/Dialog;

.field private force:Z

.field private handler:Landroid/os/Handler;

.field private id:I

.field private link:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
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
    .locals 3

    :try_start_0
    new-instance v0, Lbomoko/gen/{{CLS}};

    invoke-direct {v0, p0}, Lbomoko/gen/{{CLS}};-><init>(Landroid/content/Context;)V

    new-instance v1, Lbomoko/gen/{{CLS}}$1;

    invoke-direct {v1, v0}, Lbomoko/gen/{{CLS}}$1;-><init>(Lbomoko/gen/{{CLS}};)V

    new-instance v2, Ljava/lang/Thread;

    invoke-direct {v2, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private dp(F)I
    .locals 1

    iget v0, p0, Lbomoko/gen/{{CLS}};->density:F

    mul-float/2addr v0, p1

    float-to-int v0, v0

    return v0
.end method

.method private cardWidth()I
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

.method private shape(III)Landroid/graphics/drawable/GradientDrawable;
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

.method private gradient(I)Landroid/graphics/drawable/GradientDrawable;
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

.method private text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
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

.method private lp(IIF)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, p3}, Lbomoko/gen/{{CLS}};->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

    return-object v0
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lbomoko/gen/{{CLS}};->handler:Landroid/os/Handler;

    return-object v0
.end method

.method public lastId()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

    const-string v1, "{{CLS}}_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "last_id"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

.method private rememberSeen()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

    const-string v1, "{{CLS}}_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_id"

    iget v2, p0, Lbomoko/gen/{{CLS}};->id:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lbomoko/gen/{{CLS}};->link:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    iget-object v2, p0, Lbomoko/gen/{{CLS}};->link:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v1, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_0
    iget-boolean v0, p0, Lbomoko/gen/{{CLS}};->force:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lbomoko/gen/{{CLS}};->rememberSeen()V

    iget-object v0, p0, Lbomoko/gen/{{CLS}};->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public run()V
    .locals 0

    return-void
.end method

# Construit et affiche le dialogue (appelee sur le thread principal).
.method public onUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 11

    iput-object p4, p0, Lbomoko/gen/{{CLS}};->link:Ljava/lang/String;

    iput-boolean p5, p0, Lbomoko/gen/{{CLS}};->force:Z

    iput p6, p0, Lbomoko/gen/{{CLS}};->id:I

    :try_start_0
    iget-object v1, p0, Lbomoko/gen/{{CLS}};->ctx:Landroid/content/Context;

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

    # ----- icone -----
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
    const/high16 v7, 0x41a00000    # 20.0f

    const/4 v8, -0x1

    const/4 v9, 0x1

    invoke-direct {p0, p1, v7, v8, v9}, Lbomoko/gen/{{CLS}};->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v7, -0x1

    const/4 v8, -0x2

    const/high16 v9, 0x41800000    # 16.0f

    invoke-direct {p0, v7, v8, v9}, Lbomoko/gen/{{CLS}};->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    # ----- message -----
    const/high16 v7, 0x41700000    # 15.0f

    const v8, -0x655c39    # 0xff9aa3c7

    const/4 v9, 0x0

    invoke-direct {p0, p2, v7, v8, v9}, Lbomoko/gen/{{CLS}};->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v7, -0x1

    const/4 v8, -0x2

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v7, v8, v9}, Lbomoko/gen/{{CLS}};->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    # ----- bouton -----
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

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

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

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

    # ----- affichage -----
    invoke-direct {p0}, Lbomoko/gen/{{CLS}};->cardWidth()I

    move-result v6

    new-instance v7, Landroid/view/ViewGroup$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v6, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v7}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-boolean v6, p0, Lbomoko/gen/{{CLS}};->force:Z

    xor-int/lit8 v6, v6, 0x1

    invoke-virtual {v0, v6}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v0, v6}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
