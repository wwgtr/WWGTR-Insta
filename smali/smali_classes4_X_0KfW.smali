.class public final LX/0KfW;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements LX/0yko;
.implements LX/0smV;


# instance fields
.field public A00:LX/05pM;

.field public A01:LX/02u8;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final BVA(Landroid/content/Context;)LX/0FnM;
    .locals 8

    iget-object v2, p0, LX/0KfW;->A01:LX/02u8;

    iget-object v5, p0, LX/0KfW;->A00:LX/05pM;

    if-eqz v2, :cond_8

    if-eqz v5, :cond_8

    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "message_id"

    invoke-virtual {v5}, LX/05pM;->A0o()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v1, "thread_id"

    invoke-interface {v2}, LX/0MtA;->Dix()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-interface {v2}, LX/0MrW;->Ckx()LX/05pM;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LX/05pM;->A0o()Ljava/lang/String;

    move-result-object v1

    :goto_0
    const-string/jumbo v0, "thread_oldest_unseen_visual_message_cursor"

    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v1, "thread_unseen_visual_message_server_count"

    invoke-interface {v2}, LX/0MtA;->Dsy()I

    move-result v0

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v2, v5, LX/05pM;->A0J:LX/06Ij;

    goto :goto_1

    :cond_0
    move-object v1, v3

    goto :goto_0

    :goto_1
    if-eqz v2, :cond_1

    iget-object v7, v2, LX/06Ij;->A04:LX/04Kv;

    goto :goto_2

    :cond_1
    move-object v7, v3

    :goto_2
    const/4 v6, 0x1

    if-eqz v7, :cond_5

    const-string v1, "media_id"

    iget-object v0, v7, LX/04Kv;->A0E:Ljava/lang/String;

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "media_type"

    iget-object v0, v7, LX/04Kv;->A07:Lcom/instagram/model/mediatype/MediaType;

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-boolean v0, v7, LX/04Kv;->A0R:Z

    if-eqz v0, :cond_2

    iget-object v0, v7, LX/04Kv;->A08:LX/00xB;

    iget-object v0, v0, LX/00xB;->A0U:Ljava/lang/String;

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_2
    iget-object v0, v7, LX/04Kv;->A06:LX/0BFm;

    if-eqz v0, :cond_4

    invoke-static {v0}, LX/0C23;->A0V(LX/06d8;)LX/04Pu;

    move-result-object v0

    invoke-virtual {v0}, LX/04Pu;->A0C()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_4

    :cond_3
    :goto_3
    const/4 v1, 0x1

    goto :goto_5

    :cond_4
    :goto_4
    const/4 v1, 0x0

    :goto_5
    const-string v0, "has_url_info"

    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "is_visual_media_url_stale"

    invoke-virtual {v2}, LX/06Ij;->A00()Z

    move-result v0

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_5
    const-string v1, "seen_count"

    iget-object v0, v5, LX/05pM;->A0J:LX/06Ij;

    if-eqz v0, :cond_6

    iget v0, v0, LX/06Ij;->A00:I

    :goto_6
    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "message_timestamp"

    invoke-virtual {v5}, LX/05pM;->A0J()J

    move-result-wide v0

    invoke-virtual {v4, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "has_uploaded_media"

    iget-object v0, v5, LX/05pM;->A0J:LX/06Ij;

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    goto :goto_6
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_7
    invoke-static {v0}, LX/0020;->A1X(Ljava/lang/Object;)Z

    move-result v0

    :try_start_1
    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v1, "has_pending_media"

    iget-object v0, v5, LX/05pM;->A0a:LX/06Gy;

    if-nez v0, :cond_7

    const/4 v6, 0x0

    :cond_7
    invoke-virtual {v4, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string/jumbo v1, "view_mode"

    invoke-virtual {v5}, LX/05pM;->A0s()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v4}, LX/01KH;->A08(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, LX/0CpN;

    invoke-direct {v1, v0}, LX/0CpN;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iput-object v3, p0, LX/0KfW;->A01:LX/02u8;

    iput-object v3, p0, LX/0KfW;->A00:LX/05pM;

    return-object v1

    :catch_0
    move-exception v2

    :try_start_2
    const-string v1, "DirectVisualMessageBugReportLogger"

    const-string v0, "Unable to log"

    invoke-static {v1, v0, v2}, LX/01pe;->A0E(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    iput-object v3, p0, LX/0KfW;->A01:LX/02u8;

    iput-object v3, p0, LX/0KfW;->A00:LX/05pM;

    throw v0

    :cond_8
    const-string v0, "No thread summary or direct message available"

    new-instance v1, LX/0Cp1;

    invoke-direct {v1, v0}, LX/0Cp1;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method public final Bx5()Ljava/lang/String;
    .locals 1

    const-string v0, "direct_visual_message_log"

    return-object v0
.end method

.method public final Bx6()Ljava/lang/String;
    .locals 1

    const-string v0, ".json"

    return-object v0
.end method

.method public final synthetic DOO()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final synthetic DQ1()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final DeQ()Ljava/lang/String;
    .locals 1

    const-string v0, "DirectVisualMessageBugReportLogger"

    return-object v0
.end method

.method public final onSessionWillEnd()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, LX/0KfW;->A00:LX/05pM;

    return-void
.end method
