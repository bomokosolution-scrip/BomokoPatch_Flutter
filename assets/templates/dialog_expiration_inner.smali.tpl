.class Lbomoko/gen/{{CLS}}$1;
.super Ljava/lang/Object;
.source "{{CLS}}.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lbomoko/gen/{{CLS}};

.field private left:I


# direct methods
.method constructor <init>(Lbomoko/gen/{{CLS}};)V
    .locals 1

    iput-object p1, p0, Lbomoko/gen/{{CLS}}$1;->this$0:Lbomoko/gen/{{CLS}};

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, {{SECONDS}}

    iput v0, p0, Lbomoko/gen/{{CLS}}$1;->left:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    :try_start_0
    iget v0, p0, Lbomoko/gen/{{CLS}}$1;->left:I

    iget-object v1, p0, Lbomoko/gen/{{CLS}}$1;->this$0:Lbomoko/gen/{{CLS}};

    # #calls: Lbomoko/gen/{{CLS}};->countLabel:Landroid/widget/TextView;
    invoke-static {v1}, Lbomoko/gen/{{CLS}};->access$0(Lbomoko/gen/{{CLS}};)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_0

    if-gtz v0, :cond_1

    const-string v2, "{{EXPIRED}}"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    div-int/lit8 v2, v0, 0x3c

    rem-int/lit8 v3, v0, 0x3c

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "m "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "s"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lbomoko/gen/{{CLS}}$1;->left:I

    iget-object v1, p0, Lbomoko/gen/{{CLS}}$1;->this$0:Lbomoko/gen/{{CLS}};

    invoke-static {v1}, Lbomoko/gen/{{CLS}};->access$1(Lbomoko/gen/{{CLS}};)Landroid/os/Handler;

    move-result-object v1

    const-wide/16 v5, 0x3e8

    invoke-virtual {v1, p0, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    :goto_0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method
