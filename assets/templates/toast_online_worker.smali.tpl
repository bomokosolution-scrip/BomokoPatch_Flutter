.class Lbomoko/gen/{{CLS}}$1;
.super Ljava/lang/Object;
.source "{{CLS}}.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lbomoko/gen/{{CLS}};

.field private msg:Ljava/lang/String;

.field private newId:I

.field private phase:I


# direct methods
.method constructor <init>(Lbomoko/gen/{{CLS}};)V
    .locals 0

    iput-object p1, p0, Lbomoko/gen/{{CLS}}$1;->this$0:Lbomoko/gen/{{CLS}};

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/util/Scanner;

    const-string v1, "UTF-8"

    invoke-direct {v0, p1, v1}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const-string v1, "\\A"

    invoke-virtual {v0, v1}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;

    invoke-virtual {v0}, Ljava/util/Scanner;->hasNext()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/util/Scanner;->next()Ljava/lang/String;

    move-result-object v2

    :cond_0
    invoke-virtual {v0}, Ljava/util/Scanner;->close()V

    return-object v2
.end method


# virtual methods
.method public run()V
    .locals 7

    iget v0, p0, Lbomoko/gen/{{CLS}}$1;->phase:I

    if-nez v0, :cond_2

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URL;

    const-string v3, "{{FIREBASE_URL}}/config/toast.json"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    const/16 v3, 0x3a98

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {p0, v3}, Lbomoko/gen/{{CLS}}$1;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    const-string v2, "null"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "message"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lbomoko/gen/{{CLS}}$1;->msg:Ljava/lang/String;

    const-string v3, "id"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lbomoko/gen/{{CLS}}$1;->newId:I

    :cond_1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :goto_0
    const/4 v1, 0x1

    iput v1, p0, Lbomoko/gen/{{CLS}}$1;->phase:I

    :try_start_1
    iget-object v1, p0, Lbomoko/gen/{{CLS}}$1;->this$0:Lbomoko/gen/{{CLS}};

    invoke-virtual {v1}, Lbomoko/gen/{{CLS}};->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :goto_1
    return-void

    :catch_1
    move-exception v1

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lbomoko/gen/{{CLS}}$1;->msg:Ljava/lang/String;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_3

    iget v2, p0, Lbomoko/gen/{{CLS}}$1;->newId:I

    iget-object v3, p0, Lbomoko/gen/{{CLS}}$1;->this$0:Lbomoko/gen/{{CLS}};

    invoke-virtual {v3}, Lbomoko/gen/{{CLS}};->lastId()I

    move-result v3

    if-eq v2, v3, :cond_3

    iget-object v3, p0, Lbomoko/gen/{{CLS}}$1;->this$0:Lbomoko/gen/{{CLS}};

    invoke-virtual {v3, v1, v2}, Lbomoko/gen/{{CLS}};->onMessage(Ljava/lang/String;I)V

    :cond_3
    return-void
.end method
