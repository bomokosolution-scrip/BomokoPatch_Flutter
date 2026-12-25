.class Lbomoko/gen/{{CLS}}$1;
.super Ljava/lang/Object;
.source "{{CLS}}.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lbomoko/gen/{{CLS}};

.field private btn:Ljava/lang/String;

.field private fetchedId:I

.field private force:Z

.field private link:Ljava/lang/String;

.field private msg:Ljava/lang/String;

.field private phase:I

.field private title:Ljava/lang/String;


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
    .locals 8

    iget v0, p0, Lbomoko/gen/{{CLS}}$1;->phase:I

    if-nez v0, :cond_2

    :try_start_0
    new-instance v1, Ljava/net/URL;

    const-string v2, "{{FIREBASE_URL}}/config/update.json"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    const/16 v2, 0x3a98

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {p0, v2}, Lbomoko/gen/{{CLS}}$1;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    const-string v1, "null"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "title"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lbomoko/gen/{{CLS}}$1;->title:Ljava/lang/String;

    const-string v2, "message"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lbomoko/gen/{{CLS}}$1;->msg:Ljava/lang/String;

    const-string v2, "button"

    const-string v4, "Mettre \u00e0 jour"

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lbomoko/gen/{{CLS}}$1;->btn:Ljava/lang/String;

    const-string v2, "link"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lbomoko/gen/{{CLS}}$1;->link:Ljava/lang/String;

    const-string v2, "force"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lbomoko/gen/{{CLS}}$1;->force:Z

    const-string v2, "id"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lbomoko/gen/{{CLS}}$1;->fetchedId:I

    :cond_1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    const/4 v0, 0x1

    iput v0, p0, Lbomoko/gen/{{CLS}}$1;->phase:I

    :try_start_1
    iget-object v0, p0, Lbomoko/gen/{{CLS}}$1;->this$0:Lbomoko/gen/{{CLS}};

    invoke-virtual {v0}, Lbomoko/gen/{{CLS}};->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :goto_1
    return-void

    :catch_1
    move-exception v0

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lbomoko/gen/{{CLS}}$1;->msg:Ljava/lang/String;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lbomoko/gen/{{CLS}}$1;->force:Z

    if-nez v1, :cond_3

    iget-object v2, p0, Lbomoko/gen/{{CLS}}$1;->this$0:Lbomoko/gen/{{CLS}};

    invoke-virtual {v2}, Lbomoko/gen/{{CLS}};->lastId()I

    move-result v2

    iget v3, p0, Lbomoko/gen/{{CLS}}$1;->fetchedId:I

    if-eq v2, v3, :cond_4

    :cond_3
    iget-object v1, p0, Lbomoko/gen/{{CLS}}$1;->this$0:Lbomoko/gen/{{CLS}};

    iget-object v2, p0, Lbomoko/gen/{{CLS}}$1;->title:Ljava/lang/String;

    iget-object v3, p0, Lbomoko/gen/{{CLS}}$1;->msg:Ljava/lang/String;

    iget-object v4, p0, Lbomoko/gen/{{CLS}}$1;->btn:Ljava/lang/String;

    iget-object v5, p0, Lbomoko/gen/{{CLS}}$1;->link:Ljava/lang/String;

    iget-boolean v6, p0, Lbomoko/gen/{{CLS}}$1;->force:Z

    iget v7, p0, Lbomoko/gen/{{CLS}}$1;->fetchedId:I

    invoke-virtual/range {v1 .. v7}, Lbomoko/gen/{{CLS}};->onUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    :cond_4
    return-void
.end method
