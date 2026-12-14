.class public abstract LX/0Ct1;
.super LX/07Ld;
.source ""

# interfaces
.implements LX/0xmi;


# direct methods
.method public static final A00(LX/07BE;LX/07Qc;)V
    .locals 6

    iget-object v1, p1, LX/07Qc;->A0v:Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v0, "item_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v1, p1, LX/07Qc;->A0q:Ljava/lang/String;

    if-eqz v1, :cond_1

    const-string v0, "client_context"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-object v1, p1, LX/07Qc;->A1B:Ljava/lang/String;

    if-eqz v1, :cond_2

    const-string/jumbo v0, "timestamp"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object v0, p1, LX/07Qc;->A0n:Ljava/lang/Long;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string/jumbo v0, "timestamp_in_micro"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_3
    iget-object v0, p1, LX/07Qc;->A0b:Ljava/lang/Integer;

    invoke-static {v0}, LX/06Lx;->A00(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v0, "status"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0X:LX/04IL;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v0, "item_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    iget-object v0, p1, LX/07Qc;->A0a:Ljava/lang/Integer;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "forward_score"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_5
    const-string v1, "is_ephemeral_exception"

    iget-boolean v0, p1, LX/07Qc;->A1V:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string v1, "is_pinned"

    iget-boolean v0, p1, LX/07Qc;->A1a:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string v1, "is_replyable_in_bc"

    iget-boolean v0, p1, LX/07Qc;->A1e:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string v1, "is_sent_by_viewer"

    iget-boolean v0, p1, LX/07Qc;->A1g:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string v1, "is_shh_mode"

    iget-boolean v0, p1, LX/07Qc;->A1i:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v1, p1, LX/07Qc;->A12:Ljava/lang/String;

    if-eqz v1, :cond_6

    const-string v0, "otid"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    const-string/jumbo v1, "show_forward_attribution"

    iget-boolean v0, p1, LX/07Qc;->A1W:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v1, p1, LX/07Qc;->A1F:Ljava/lang/String;

    if-eqz v1, :cond_7

    const-string/jumbo v0, "user_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    iget-object v1, p1, LX/07Qc;->A1A:Ljava/lang/String;

    if-eqz v1, :cond_8

    const-string/jumbo v0, "text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    iget-object v1, p1, LX/07Qc;->A1H:Ljava/lang/String;

    if-eqz v1, :cond_9

    const-string/jumbo v0, "wa_link_text_navigation_url"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    iget-object v1, p1, LX/07Qc;->A11:Ljava/lang/String;

    if-eqz v1, :cond_a

    const-string v0, "original_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    iget-object v1, p1, LX/07Qc;->A0x:Ljava/lang/String;

    if-eqz v1, :cond_b

    const-string v0, "message_dialect"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    iget-object v1, p1, LX/07Qc;->A1E:Ljava/lang/String;

    if-eqz v1, :cond_c

    const-string/jumbo v0, "translated_message"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    iget-object v1, p1, LX/07Qc;->A1D:Ljava/lang/String;

    if-eqz v1, :cond_d

    const-string/jumbo v0, "translated_locale"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p1, LX/07Qc;->A03:LX/04Iq;

    const/4 v3, 0x1

    if-eqz v0, :cond_e

    const-string v0, "paid_partnership_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A03:LX/04Iq;

    if-eqz v0, :cond_e

    invoke-virtual {p0}, LX/07BE;->A0r()V

    const-string v1, "is_paid_partnership"

    iget-boolean v0, v0, LX/04Iq;->A00:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_e
    iget-object v1, p1, LX/07Qc;->A0p:Ljava/lang/String;

    if-eqz v1, :cond_f

    const-string v0, "auxiliary_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    const-string v1, "auxiliary_text_source_type"

    iget v0, p1, LX/07Qc;->A00:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v0, p1, LX/07Qc;->A0S:LX/01ZS;

    if-eqz v0, :cond_10

    const-string v0, "placeholder"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0S:LX/01ZS;

    invoke-static {p0, v0}, LX/01ZR;->A00(LX/07BE;LX/01ZS;)V

    :cond_10
    iget-object v0, p1, LX/07Qc;->A0L:LX/0Gt0;

    if-eqz v0, :cond_13

    const-string v0, "expired_placeholder"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v2, p1, LX/07Qc;->A0L:LX/0Gt0;

    if-eqz v2, :cond_13

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v2, LX/0Gt0;->A01:Ljava/lang/String;

    if-eqz v1, :cond_11

    const-string/jumbo v0, "title"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    iget-object v1, v2, LX/0Gt0;->A00:Ljava/lang/String;

    if-eqz v1, :cond_12

    const-string v0, "message"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_13
    iget-object v0, p1, LX/07Qc;->A0T:LX/0HfN;

    if-eqz v0, :cond_14

    const-string v0, "one_click_upsell"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0T:LX/0HfN;

    invoke-static {p0, v0}, LX/0Dab;->A00(LX/07BE;LX/0HfN;)V

    :cond_14
    iget-object v0, p1, LX/07Qc;->A1n:Lcom/instagram/direct/model/genai/GenAIParamsMetadata;

    if-eqz v0, :cond_15

    const-string v0, "genai_params"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A1n:Lcom/instagram/direct/model/genai/GenAIParamsMetadata;

    invoke-static {p0, v0}, LX/04JM;->A00(LX/07BE;Lcom/instagram/direct/model/genai/GenAIParamsMetadata;)V

    :cond_15
    iget-object v0, p1, LX/07Qc;->A0E:LX/05IU;

    if-eqz v0, :cond_16

    const-string v0, "link"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0E:LX/05IU;

    invoke-static {p0, v0}, LX/05IR;->A00(LX/07BE;LX/05IU;)V

    :cond_16
    iget-object v0, p1, LX/07Qc;->A0J:LX/04KG;

    if-eqz v0, :cond_17

    const-string/jumbo v0, "video_call_event"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0J:LX/04KG;

    invoke-static {p0, v0}, LX/04KF;->A00(LX/07BE;LX/04KG;)V

    :cond_17
    iget-object v0, p1, LX/07Qc;->A0N:LX/0Gwp;

    if-eqz v0, :cond_1a

    const-string v0, "in_app_notification_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v2, p1, LX/07Qc;->A0N:LX/0Gwp;

    if-eqz v2, :cond_1a

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v0, v2, LX/0Gwp;->A00:Ljava/lang/Boolean;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string/jumbo v0, "should_in_app_notify"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    :cond_18
    iget-object v1, v2, LX/0Gwp;->A01:Ljava/lang/String;

    if-eqz v1, :cond_19

    const-string v0, "notification_message"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_19
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_1a
    iget-object v0, p1, LX/07Qc;->A08:LX/0FvO;

    if-eqz v0, :cond_1c

    const-string v0, "bloks_xma"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A08:LX/0FvO;

    if-eqz v0, :cond_1c

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v0, LX/0FvO;->A00:Ljava/lang/String;

    if-eqz v1, :cond_1b

    const-string v0, "bloks_payload"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1b
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_1c
    iget-object v0, p1, LX/07Qc;->A0M:LX/08Tu;

    if-eqz v0, :cond_1d

    const-string v0, "ctx_ad_conversation_starter_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0M:LX/08Tu;

    invoke-static {p0, v0}, LX/08Ts;->A00(LX/07BE;LX/08Tu;)V

    :cond_1d
    iget-object v0, p1, LX/07Qc;->A07:LX/0JAh;

    if-eqz v0, :cond_1e

    const-string v0, "biz_ai_agent_ad_conversation_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A07:LX/0JAh;

    invoke-static {p0, v0}, LX/0DZl;->A00(LX/07BE;LX/0JAh;)V

    :cond_1e
    const-string v1, "is_disappearing"

    iget-boolean v0, p1, LX/07Qc;->A1T:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v0, p1, LX/07Qc;->A06:LX/085O;

    if-eqz v0, :cond_1f

    const-string v0, "armadillo_express_data"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A06:LX/085O;

    invoke-static {p0, v0}, LX/0LK2;->A00(LX/07BE;LX/085O;)V

    :cond_1f
    iget-object v0, p1, LX/07Qc;->A0O:LX/0GxM;

    if-eqz v0, :cond_26

    const-string v0, "instamadillo_action_log"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v2, p1, LX/07Qc;->A0O:LX/0GxM;

    if-eqz v2, :cond_26

    invoke-virtual {p0}, LX/07BE;->A0r()V

    const-string v1, "action_log_type"

    iget v0, v2, LX/0GxM;->A00:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v2, v2, LX/0GxM;->A01:LX/0Jjj;

    if-eqz v2, :cond_25

    const-string v0, "context"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v2, LX/0Jjj;->A01:Ljava/lang/String;

    if-eqz v1, :cond_20

    const-string/jumbo v0, "theme_title"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_20
    iget-object v1, v2, LX/0Jjj;->A00:Ljava/lang/String;

    if-eqz v1, :cond_21

    const-string v0, "screenshot_subtype"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_21
    iget-object v1, v2, LX/0Jjj;->A03:Ljava/util/List;

    if-eqz v1, :cond_23

    const-string/jumbo v0, "target_usernames"

    invoke-static {p0, v0, v1}, LX/0033;->A0x(LX/07BE;Ljava/lang/String;Ljava/util/List;)Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-static {p0, v1}, LX/0033;->A1A(LX/07BE;Ljava/util/Iterator;)V

    goto :goto_0

    :cond_22
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_23
    iget-object v1, v2, LX/0Jjj;->A02:Ljava/lang/String;

    if-eqz v1, :cond_24

    const-string/jumbo v0, "thread_name"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_24
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_25
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_26
    iget-object v0, p1, LX/07Qc;->A0Q:LX/05pQ;

    if-eqz v0, :cond_29

    const-string v0, "media_reaction_group"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v1, p1, LX/07Qc;->A0Q:LX/05pQ;

    if-eqz v1, :cond_29

    invoke-virtual {p0}, LX/07BE;->A0r()V

    const-string v0, "media_reaction_group_reactions"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-virtual {p0}, LX/07BE;->A0q()V

    iget-object v0, v1, LX/05pQ;->A00:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    if-nez v1, :cond_27

    const-string v0, "INVOKE_RETURN"

    invoke-static {v1, v0}, LX/01KH;->A0j(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, LX/0003;->createAndThrow()LX/0003;

    move-result-object v0

    throw v0

    :cond_27
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, LX/01KH;->A0J(Ljava/lang/Object;)V

    check-cast v0, LX/0sRj;

    invoke-static {p0, v0}, LX/0lU8;->A00(LX/07BE;LX/0sRj;)V

    goto :goto_1

    :cond_28
    invoke-virtual {p0}, LX/07BE;->A0n()V

    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_29
    iget-object v0, p1, LX/07Qc;->A1O:Ljava/util/List;

    if-eqz v0, :cond_2c

    const-string v0, "mustache_ctas"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A1O:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2a
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/07Kv;

    if-eqz v0, :cond_2a

    invoke-static {p0, v0}, LX/07Ku;->A00(LX/07BE;LX/07Kv;)V

    goto :goto_2

    :cond_2b
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_2c
    const-string v1, "can_create_event"

    iget-boolean v0, p1, LX/07Qc;->A1P:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v0, p1, LX/07Qc;->A0B:LX/0JkN;

    if-eqz v0, :cond_33

    const-string v0, "direct_event_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v4, p1, LX/07Qc;->A0B:LX/0JkN;

    if-eqz v4, :cond_33

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v4, LX/0JkN;->A05:Ljava/lang/String;

    if-eqz v1, :cond_2d

    const-string/jumbo v0, "title"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2d
    iget-object v0, v4, LX/0JkN;->A01:Ljava/lang/Long;

    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    const-string/jumbo v2, "start_time"

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_2e
    iget-object v0, v4, LX/0JkN;->A00:Ljava/lang/Long;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "end_time"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_2f
    iget-object v1, v4, LX/0JkN;->A04:Ljava/lang/String;

    if-eqz v1, :cond_30

    const-string v0, "raw_location"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_30
    iget-object v0, v4, LX/0JkN;->A02:Ljava/lang/Long;

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string/jumbo v0, "thread_id"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_31
    iget-object v1, v4, LX/0JkN;->A03:Ljava/lang/String;

    if-eqz v1, :cond_32

    const-string v0, "notification_reminder_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_32
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_33
    iget-object v0, p1, LX/07Qc;->A0P:LX/0m1C;

    if-eqz v0, :cond_34

    const-string v0, "media_event_metadata"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0P:LX/0m1C;

    invoke-static {p0, v0}, LX/0fRU;->A00(LX/07BE;LX/0m1C;)V

    :cond_34
    iget-object v0, p1, LX/07Qc;->A0I:LX/04Jw;

    if-eqz v0, :cond_35

    const-string v0, "reactions"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0I:LX/04Jw;

    invoke-static {p0, v0}, LX/04Jq;->A00(LX/07BE;LX/04Jw;)V

    :cond_35
    iget-object v0, p1, LX/07Qc;->A1N:Ljava/util/List;

    if-eqz v0, :cond_38

    const-string v0, "edit_history"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A1N:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_36
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/instagram/direct/model/json/DirectMessageEditHistory;

    if-eqz v4, :cond_36

    invoke-virtual {p0}, LX/07BE;->A0r()V

    const-string v1, "body"

    iget-object v0, v4, Lcom/instagram/direct/model/json/DirectMessageEditHistory;->A01:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v2, "timestamp"

    iget-wide v0, v4, Lcom/instagram/direct/model/json/DirectMessageEditHistory;->A00:J

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    invoke-virtual {p0}, LX/07BE;->A0o()V

    goto :goto_3

    :cond_37
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_38
    iget-object v0, p1, LX/07Qc;->A0A:LX/0Jbb;

    if-eqz v0, :cond_3b

    const-string v0, "cta_link"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v2, p1, LX/07Qc;->A0A:LX/0Jbb;

    if-eqz v2, :cond_3b

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v2, LX/0Jbb;->A00:Ljava/lang/String;

    if-eqz v1, :cond_39

    const-string v0, "cta_link_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_39
    iget-object v1, v2, LX/0Jbb;->A01:Ljava/lang/String;

    if-eqz v1, :cond_3a

    const-string v0, "direct_app_status"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3a
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_3b
    iget-object v1, p1, LX/07Qc;->A0w:Ljava/lang/String;

    if-eqz v1, :cond_3c

    const-string v0, "like"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3c
    const-string v1, "hide_in_thread"

    iget-boolean v0, p1, LX/07Qc;->A1R:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v1, p1, LX/07Qc;->A1G:Ljava/lang/String;

    if-eqz v1, :cond_3d

    const-string/jumbo v0, "view_mode"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3d
    iget-object v1, p1, LX/07Qc;->A0s:Ljava/lang/String;

    if-eqz v1, :cond_3e

    const-string v0, "forward_source_invite_link"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3e
    iget-object v1, p1, LX/07Qc;->A0t:Ljava/lang/String;

    if-eqz v1, :cond_3f

    const-string v0, "forward_source_item_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3f
    iget-object v1, p1, LX/07Qc;->A0u:Ljava/lang/String;

    if-eqz v1, :cond_40

    const-string v0, "forward_source_name"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_40
    const-string v1, "is_forwarded_from_meta_ai"

    iget-boolean v0, p1, LX/07Qc;->A1X:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string v1, "highly_forwarded_message"

    iget-boolean v0, p1, LX/07Qc;->A1l:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string v1, "send_silently"

    iget-boolean v0, p1, LX/07Qc;->A1h:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string/jumbo v1, "skip_bump_thread"

    iget-boolean v0, p1, LX/07Qc;->A1m:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string v1, "can_have_attachment"

    iget-boolean v0, p1, LX/07Qc;->A1Q:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string v1, "is_biz_chat_bot_instant_reply_vertical"

    iget-boolean v0, p1, LX/07Qc;->A1Z:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v0, p1, LX/07Qc;->A0c:Ljava/lang/Integer;

    if-eqz v0, :cond_41

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "save_icon_state"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_41
    const-string v1, "processed_business_suggestion"

    iget-boolean v0, p1, LX/07Qc;->A1b:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v1, p1, LX/07Qc;->A18:Ljava/lang/String;

    if-eqz v1, :cond_42

    const-string v0, "serialized_receiver_fetch_params"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_42
    iget-object v1, p1, LX/07Qc;->A16:Ljava/lang/String;

    if-eqz v1, :cond_43

    const-string v0, "serialized_content_ref"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_43
    iget-object v0, p1, LX/07Qc;->A0m:Ljava/lang/Long;

    if-eqz v0, :cond_44

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string/jumbo v0, "tq_seq_id"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_44
    iget-object v0, p1, LX/07Qc;->A0Z:Ljava/lang/Integer;

    if-eqz v0, :cond_45

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "channel_message_seen_count"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_45
    iget-object v1, p1, LX/07Qc;->A19:Ljava/lang/String;

    if-eqz v1, :cond_46

    const/16 v0, 0xcf9

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_46
    const-string v1, "is_saved_sticker"

    iget-boolean v0, p1, LX/07Qc;->A1f:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string v1, "is_from_msys"

    iget-boolean v0, p1, LX/07Qc;->A1Y:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v0, p1, LX/07Qc;->A0f:Ljava/lang/Long;

    if-eqz v0, :cond_47

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "message_expiration_timestamp_ms"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_47
    iget-object v0, p1, LX/07Qc;->A0e:Ljava/lang/Long;

    if-eqz v0, :cond_48

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "message_ephemeral_lifetime_ms"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_48
    iget-object v0, p1, LX/07Qc;->A0d:Ljava/lang/Long;

    if-eqz v0, :cond_49

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "ephemeral_duration_sec"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_49
    iget-object v0, p1, LX/07Qc;->A0i:Ljava/lang/Long;

    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "ephemeral_view_timestamp_ms"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_4a
    iget-object v0, p1, LX/07Qc;->A0g:Ljava/lang/Long;

    if-eqz v0, :cond_4b

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const/16 v0, 0x210

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_4b
    iget-object v0, p1, LX/07Qc;->A0Y:Ljava/lang/Boolean;

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v0, "is_seen_by_both"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    :cond_4c
    iget-object v0, p1, LX/07Qc;->A0h:Ljava/lang/Long;

    if-eqz v0, :cond_4d

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "ephemeral_after_view_expiration_timestamp_ms"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_4d
    const-string v1, "is_receiver_fetch_copy_message"

    iget-boolean v0, p1, LX/07Qc;->A1c:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v1, p1, LX/07Qc;->A14:Ljava/lang/String;

    if-eqz v1, :cond_4e

    const-string v0, "receiver_fetch_action_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4e
    iget-object v1, p1, LX/07Qc;->A17:Ljava/lang/String;

    if-eqz v1, :cond_4f

    const-string v0, "receiver_fetch_content_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4f
    iget-object v1, p1, LX/07Qc;->A15:Ljava/lang/String;

    if-eqz v1, :cond_50

    const-string v0, "receiver_fetch_content_owner"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_50
    const-string v1, "is_edit_with_ai_eligible"

    iget-boolean v0, p1, LX/07Qc;->A1U:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v0, p1, LX/07Qc;->A0j:Ljava/lang/Long;

    if-eqz v0, :cond_51

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "pending_message_follow_timestamp"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_51
    iget-object v1, p1, LX/07Qc;->A0z:Ljava/lang/String;

    if-eqz v1, :cond_52

    const-string v0, "message_trace_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_52
    const-string v1, "edit_count"

    iget v0, p1, LX/07Qc;->A01:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v1, p1, LX/07Qc;->A0r:Ljava/lang/String;

    if-eqz v1, :cond_53

    const-string v0, "decryption_merge_error"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_53
    const-string v1, "is_taken_down"

    iget-boolean v0, p1, LX/07Qc;->A1j:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v0, p1, LX/07Qc;->A0l:Ljava/lang/Long;

    if-eqz v0, :cond_54

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "scheduled_timestamp"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_54
    const-string v1, "is_regenerated_bot_response"

    iget-boolean v0, p1, LX/07Qc;->A1d:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v1, p1, LX/07Qc;->A0o:Ljava/lang/String;

    if-eqz v1, :cond_55

    const-string v0, "action_log_item_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_55
    iget-object v0, p1, LX/07Qc;->A0k:Ljava/lang/Long;

    if-eqz v0, :cond_56

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "progressive_image_step"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_56
    iget-object v1, p1, LX/07Qc;->A13:Ljava/lang/String;

    if-eqz v1, :cond_57

    const-string v0, "progressive_image_raw_image_data_b64"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_57
    iget-object v0, p1, LX/07Qc;->A0W:LX/04IL;

    if-eqz v0, :cond_58

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v0, "message_item_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_58
    iget-object v0, p1, LX/07Qc;->A1J:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_5c

    const-string/jumbo v0, "user_based_emoji_reactions"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v0, p1, LX/07Qc;->A1J:Ljava/util/LinkedHashMap;

    invoke-static {v0}, LX/000H;->A0u(Ljava/util/AbstractMap;)Ljava/util/Iterator;

    move-result-object v2

    :cond_59
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-static {v2}, LX/000H;->A0x(Ljava/util/Iterator;)Ljava/util/Map$Entry;

    move-result-object v1

    invoke-static {p0, v1}, LX/02fh;->A0I(LX/07BE;Ljava/util/Map$Entry;)Z

    move-result v0

    if-nez v0, :cond_59

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/04KY;

    invoke-static {v0, v3}, LX/01KH;->A0c(Ljava/lang/Object;I)V

    invoke-virtual {p0}, LX/07BE;->A0q()V

    iget-object v0, v0, LX/04KY;->A00:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/04Jv;

    invoke-static {p0, v0}, LX/04Js;->A00(LX/07BE;LX/04Jv;)V

    goto :goto_5

    :cond_5a
    invoke-virtual {p0}, LX/07BE;->A0n()V

    goto :goto_4

    :cond_5b
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_5c
    iget-object v0, p1, LX/07Qc;->A1K:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_5f

    const-string v0, "media_interventions"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v0, p1, LX/07Qc;->A1K:Ljava/util/LinkedHashMap;

    invoke-static {v0}, LX/000H;->A0u(Ljava/util/AbstractMap;)Ljava/util/Iterator;

    move-result-object v2

    :cond_5d
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5e

    invoke-static {v2}, LX/000H;->A0x(Ljava/util/Iterator;)Ljava/util/Map$Entry;

    move-result-object v1

    invoke-static {p0, v1}, LX/02fh;->A0I(LX/07BE;Ljava/util/Map$Entry;)Z

    move-result v0

    if-nez v0, :cond_5d

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, LX/000H;->A03(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p0, v0}, LX/07BE;->A0v(I)V

    goto :goto_6

    :cond_5e
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_5f
    iget-object v0, p1, LX/07Qc;->A0V:Lcom/instagram/model/direct/DirectThreadKey;

    if-eqz v0, :cond_60

    const-string/jumbo v0, "thread_key"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0V:Lcom/instagram/model/direct/DirectThreadKey;

    invoke-static {p0, v0}, LX/04Iu;->A00(LX/07BE;Lcom/instagram/model/direct/DirectThreadKey;)V

    :cond_60
    iget-object v0, p1, LX/07Qc;->A0U:LX/04Iw;

    if-eqz v0, :cond_61

    const-string v0, "direct_thread_id"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0U:LX/04Iw;

    if-eqz v0, :cond_61

    invoke-virtual {p0}, LX/07BE;->A0r()V

    const-string/jumbo v1, "threadId"

    iget-object v0, v0, LX/04Iw;->A00:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_61
    iget-object v0, p1, LX/07Qc;->A0G:LX/0Jbc;

    if-eqz v0, :cond_63

    const-string v0, "message_power_up"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v2, p1, LX/07Qc;->A0G:LX/0Jbc;

    if-eqz v2, :cond_63

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v0, v2, LX/0Jbc;->A00:LX/04OJ;

    iget v1, v0, LX/04OJ;->A00:I

    const-string/jumbo v0, "style"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v1, v2, LX/0Jbc;->A01:Ljava/lang/String;

    if-eqz v1, :cond_62

    const-string v0, "attachment_url"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_62
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_63
    iget-object v0, p1, LX/07Qc;->A1M:Ljava/util/List;

    if-eqz v0, :cond_66

    const-string v0, "commands"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A1M:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_64
    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_65

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/0PUW;

    if-eqz v0, :cond_64

    invoke-static {p0, v0}, LX/0IUj;->A00(LX/07BE;LX/0PUW;)V

    goto :goto_7

    :cond_65
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_66
    iget-object v0, p1, LX/07Qc;->A0K:LX/0HyN;

    if-eqz v0, :cond_67

    const-string/jumbo v0, "voting_info_center"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0K:LX/0HyN;

    if-eqz v0, :cond_67

    invoke-virtual {p0}, LX/07BE;->A0r()V

    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_67
    iget-object v0, p1, LX/07Qc;->A0H:LX/0Jto;

    if-eqz v0, :cond_68

    const-string v0, "policy_violation"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0H:LX/0Jto;

    invoke-static {p0, v0}, LX/0Daa;->A00(LX/07BE;LX/0Jto;)V

    :cond_68
    iget-object v1, p1, LX/07Qc;->A1C:Ljava/lang/String;

    if-eqz v1, :cond_69

    const-string/jumbo v0, "tombstone_reason"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_69
    const-string v1, "is_tombstone_revealable"

    iget-boolean v0, p1, LX/07Qc;->A1k:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v0, p1, LX/07Qc;->A0F:LX/0Aor;

    if-eqz v0, :cond_6a

    const-string v0, "expressive_text_data"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0F:LX/0Aor;

    invoke-static {p0, v0}, LX/0DZo;->A00(LX/07BE;LX/0Aor;)V

    :cond_6a
    iget-object v0, p1, LX/07Qc;->A09:LX/0Jkt;

    if-eqz v0, :cond_80

    const-string v0, "bot_metadata"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v2, p1, LX/07Qc;->A09:LX/0Jkt;

    if-eqz v2, :cond_80

    invoke-virtual {p0}, LX/07BE;->A0r()V

    const-string v1, "response_id"

    iget-object v0, v2, LX/0Jkt;->A08:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v2, LX/0Jkt;->A05:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-eq v1, v3, :cond_70

    const/4 v1, 0x0

    :goto_8
    const-string/jumbo v0, "streaming_state"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v1, v2, LX/0Jkt;->A03:LX/0HAT;

    if-eqz v1, :cond_6b

    const-string v0, "sentiment"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/0DZm;->A00(LX/07BE;LX/0HAT;)V

    :cond_6b
    iget-object v1, v2, LX/0Jkt;->A07:Ljava/lang/String;

    if-eqz v1, :cond_6c

    const-string v0, "bot_invocation_otid"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6c
    iget-object v1, v2, LX/0Jkt;->A0F:Ljava/lang/String;

    if-eqz v1, :cond_6d

    const-string/jumbo v0, "thread_subscription_action"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6d
    iget-object v1, v2, LX/0Jkt;->A0A:Ljava/lang/String;

    if-eqz v1, :cond_6e

    const-string v0, "message_image_source"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6e
    iget-object v1, v2, LX/0Jkt;->A0D:Ljava/lang/String;

    if-eqz v1, :cond_6f

    const-string v0, "prompt"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6f
    iget-object v1, v2, LX/0Jkt;->A0I:Ljava/util/List;

    if-eqz v1, :cond_72

    const-string v0, "bot_response_additional_message_otids"

    invoke-static {p0, v0, v1}, LX/0033;->A0x(LX/07BE;Ljava/lang/String;Ljava/util/List;)Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_71

    invoke-static {p0, v1}, LX/0033;->A1A(LX/07BE;Ljava/util/Iterator;)V

    goto :goto_9

    :cond_70
    const/4 v1, 0x1

    goto :goto_8

    :cond_71
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_72
    iget-object v1, v2, LX/0Jkt;->A0H:Ljava/lang/String;

    if-eqz v1, :cond_73

    const-string/jumbo v0, "thread_subscription_product_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_73
    iget-object v1, v2, LX/0Jkt;->A0G:Ljava/lang/String;

    if-eqz v1, :cond_74

    const-string v0, "bot_subscription_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_74
    iget-object v1, v2, LX/0Jkt;->A06:Ljava/lang/String;

    if-eqz v1, :cond_75

    const-string v0, "bot_invocation_message_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_75
    iget-object v0, v2, LX/0Jkt;->A04:Ljava/lang/Integer;

    if-eqz v0, :cond_76

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "bot_proactive_message_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_76
    iget-object v1, v2, LX/0Jkt;->A0B:Ljava/lang/String;

    if-eqz v1, :cond_77

    const-string v0, "messaging_source"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_77
    iget-object v1, v2, LX/0Jkt;->A0E:Ljava/lang/String;

    if-eqz v1, :cond_78

    const-string/jumbo v0, "stream_status"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_78
    iget-object v1, v2, LX/0Jkt;->A02:LX/0FJm;

    if-eqz v1, :cond_79

    const-string/jumbo v0, "stream_status_type"

    invoke-static {p0, v1, v0}, LX/0033;->A19(LX/07BE;Ljava/lang/Object;Ljava/lang/String;)V

    :cond_79
    iget-object v1, v2, LX/0Jkt;->A01:Ljava/lang/String;

    if-eqz v1, :cond_7a

    const-string v0, "latest_regenerated_message_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7a
    iget-object v0, v2, LX/0Jkt;->A00:Ljava/lang/Integer;

    if-eqz v0, :cond_7b

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "regen_index"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_7b
    iget-object v1, v2, LX/0Jkt;->A09:Ljava/lang/String;

    if-eqz v1, :cond_7c

    const-string v0, "infra_source"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7c
    iget-object v1, v2, LX/0Jkt;->A0J:Ljava/util/List;

    if-eqz v1, :cond_7e

    const-string/jumbo v0, "tools_used"

    invoke-static {p0, v0, v1}, LX/0033;->A0x(LX/07BE;Ljava/lang/String;Ljava/util/List;)Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7d

    invoke-static {p0, v1}, LX/0033;->A1A(LX/07BE;Ljava/util/Iterator;)V

    goto :goto_a

    :cond_7d
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_7e
    iget-object v1, v2, LX/0Jkt;->A0C:Ljava/lang/String;

    if-eqz v1, :cond_7f

    const-string v0, "plugin_api_name"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7f
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_80
    iget-object v0, p1, LX/07Qc;->A0R:LX/0FB4;

    if-eqz v0, :cond_81

    iget v1, v0, LX/0FB4;->A00:I

    const-string v0, "pending_message_send_status"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_81
    iget-object v0, p1, LX/07Qc;->A05:LX/04Jn;

    if-eqz v0, :cond_82

    const-string v0, "action_log"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A05:LX/04Jn;

    invoke-static {p0, v0}, LX/04JN;->A00(LX/07BE;LX/04Jn;)V

    :cond_82
    iget-object v0, p1, LX/07Qc;->A1L:Ljava/util/List;

    if-eqz v0, :cond_85

    const-string v0, "clip_watched_action_logs"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A1L:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_83
    :goto_b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_84

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LX/0Fzy;

    if-eqz v3, :cond_83

    invoke-virtual {p0}, LX/07BE;->A0r()V

    const-string/jumbo v1, "user_igid"

    iget-object v0, v3, LX/0Fzy;->A01:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v2, "watched_at_ms"

    iget-wide v0, v3, LX/0Fzy;->A00:J

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    invoke-virtual {p0}, LX/07BE;->A0o()V

    goto :goto_b

    :cond_84
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_85
    iget-object v0, p1, LX/07Qc;->A02:LX/0JAb;

    if-eqz v0, :cond_88

    const-string v0, "instant_reply_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A02:LX/0JAb;

    if-eqz v0, :cond_88

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v0, LX/0JAb;->A00:Ljava/util/List;

    if-eqz v1, :cond_87

    const-string v0, "instant_replies"

    invoke-static {p0, v0, v1}, LX/0033;->A0x(LX/07BE;Ljava/lang/String;Ljava/util/List;)Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_86

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/09FF;

    invoke-static {p0, v0}, LX/09FE;->A00(LX/07BE;LX/09FF;)V

    goto :goto_c

    :cond_86
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_87
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_88
    iget-object v0, p1, LX/07Qc;->A04:LX/0Jix;

    if-eqz v0, :cond_8c

    const-string v0, "ai_consumption_params"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v2, p1, LX/07Qc;->A04:LX/0Jix;

    if-eqz v2, :cond_8c

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v2, LX/0Jix;->A02:Ljava/lang/String;

    if-eqz v1, :cond_89

    const-string v0, "prompt"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_89
    iget-object v1, v2, LX/0Jix;->A00:Ljava/lang/String;

    if-eqz v1, :cond_8a

    const-string v0, "content_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8a
    iget-object v1, v2, LX/0Jix;->A01:Ljava/lang/String;

    if-eqz v1, :cond_8b

    const-string v0, "mimicry_caption"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8b
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_8c
    iget-object v1, p1, LX/07Qc;->A1I:Ljava/lang/String;

    if-eqz v1, :cond_8d

    const/16 v0, 0x48

    invoke-static {v0}, LX/0821;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8d
    const-string v1, "is_cutout_sticker_creation_allowed"

    iget-boolean v0, p1, LX/07Qc;->A1S:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v1, p1, LX/07Qc;->A10:Ljava/lang/String;

    if-eqz v1, :cond_8e

    const-string v0, "original_media_igid"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8e
    iget-object v0, p1, LX/07Qc;->A0D:LX/0dB9;

    if-eqz v0, :cond_8f

    const-string v0, "lightbox_subtitle"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0D:LX/0dB9;

    invoke-static {p0, v0}, LX/0YZH;->A00(LX/07BE;LX/0dB9;)V

    :cond_8f
    iget-object v0, p1, LX/07Qc;->A0C:LX/0Jiy;

    if-eqz v0, :cond_90

    const/16 v0, 0x4c7

    invoke-static {v0}, LX/0005;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    iget-object v0, p1, LX/07Qc;->A0C:LX/0Jiy;

    invoke-static {p0, v0}, LX/0DZn;->A00(LX/07BE;LX/0Jiy;)V

    :cond_90
    iget-object v1, p1, LX/07Qc;->A0y:Ljava/lang/String;

    if-eqz v1, :cond_91

    const-string v0, "message_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_91
    return-void
.end method

.method public static final A01(LX/07BG;LX/07Qc;Ljava/lang/String;)V
    .locals 6

    const-string v0, "item_id"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0v:Ljava/lang/String;

    :cond_0
    return-void

    :cond_1
    const-string v0, "client_context"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0q:Ljava/lang/String;

    return-void

    :cond_2
    const-string/jumbo v0, "timestamp"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A1B:Ljava/lang/String;

    return-void

    :cond_3
    const-string/jumbo v0, "timestamp_in_micro"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0}, LX/0033;->A0j(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, LX/07Qc;->A0G(Ljava/lang/Long;)V

    return-void

    :cond_4
    const-string/jumbo v0, "status"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, LX/07BG;->A1M()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LX/02fh;->A0G(Ljava/lang/Object;)V

    const-string v0, "UNSET"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, LX/0007;->A00:Ljava/lang/Integer;

    :goto_0
    iput-object v0, p1, LX/07Qc;->A0b:Ljava/lang/Integer;

    return-void

    :cond_5
    const/16 v0, 0x401

    invoke-static {v0}, LX/0018;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, LX/0007;->A01:Ljava/lang/Integer;

    goto :goto_0

    :cond_6
    const/16 v0, 0x66

    invoke-static {v0}, LX/0123;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-object v0, LX/0007;->A0C:Ljava/lang/Integer;

    goto :goto_0

    :cond_7
    const/16 v0, 0x4a

    invoke-static {v0}, LX/0C2B;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object v0, LX/0007;->A0N:Ljava/lang/Integer;

    goto :goto_0

    :cond_8
    const/16 v0, 0x442

    invoke-static {v0}, LX/0018;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object v0, LX/0007;->A0Y:Ljava/lang/Integer;

    goto :goto_0

    :cond_9
    const/16 v0, 0x8c8

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9b

    sget-object v0, LX/0007;->A0j:Ljava/lang/Integer;

    goto :goto_0

    :cond_a
    const-string v0, "item_type"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a5

    const-string v0, "content_type"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a5

    const-string v0, "forward_score"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {p0}, LX/0033;->A0h(LX/07BG;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0a:Ljava/lang/Integer;

    return-void

    :cond_b
    const-string v0, "is_ephemeral_exception"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1V:Z

    return-void

    :cond_c
    const-string v0, "is_pinned"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1a:Z

    return-void

    :cond_d
    const-string v0, "is_replyable_in_bc"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1e:Z

    return-void

    :cond_e
    const-string v0, "is_sent_by_viewer"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1g:Z

    return-void

    :cond_f
    const-string v0, "is_shh_mode"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1i:Z

    return-void

    :cond_10
    const-string v0, "otid"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A12:Ljava/lang/String;

    return-void

    :cond_11
    const-string/jumbo v0, "show_forward_attribution"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1W:Z

    return-void

    :cond_12
    const-string/jumbo v0, "user_id"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A1F:Ljava/lang/String;

    return-void

    :cond_13
    const-string/jumbo v0, "text"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a4

    const-string v0, "reaction"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a4

    const-string/jumbo v0, "wa_link_text_navigation_url"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A1H:Ljava/lang/String;

    return-void

    :cond_14
    const-string v0, "original_text"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A11:Ljava/lang/String;

    return-void

    :cond_15
    const-string v0, "message_dialect"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0x:Ljava/lang/String;

    return-void

    :cond_16
    const-string/jumbo v0, "translated_message"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A1E:Ljava/lang/String;

    return-void

    :cond_17
    const-string/jumbo v0, "translated_locale"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A1D:Ljava/lang/String;

    return-void

    :cond_18
    const-string v0, "paid_partnership_info"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_19

    sget-object v0, LX/04Ip;->A00:LX/04Ip;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/04Iq;

    :cond_19
    iput-object v2, p1, LX/07Qc;->A03:LX/04Iq;

    return-void

    :cond_1a
    const-string v0, "auxiliary_text"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0p:Ljava/lang/String;

    return-void

    :cond_1b
    const-string v0, "auxiliary_text_source_type"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/07Qc;->A00:I

    return-void

    :cond_1c
    const-string v0, "placeholder"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_1d

    sget-object v0, LX/01ZR;->A00:LX/01ZR;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/01ZS;

    :cond_1d
    iput-object v2, p1, LX/07Qc;->A0S:LX/01ZS;

    return-void

    :cond_1e
    const-string v0, "expired_placeholder"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_1f

    sget-object v0, LX/024J;->A00:LX/024J;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0Gt0;

    :cond_1f
    iput-object v2, p1, LX/07Qc;->A0L:LX/0Gt0;

    return-void

    :cond_20
    const-string v0, "one_click_upsell"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_21

    sget-object v0, LX/0Dab;->A00:LX/0Dab;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0HfN;

    :cond_21
    iput-object v2, p1, LX/07Qc;->A0T:LX/0HfN;

    return-void

    :cond_22
    const-string v0, "genai_params"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_23

    sget-object v0, LX/04JM;->A00:LX/04JM;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/instagram/direct/model/genai/GenAIParamsMetadata;

    :cond_23
    iput-object v2, p1, LX/07Qc;->A1n:Lcom/instagram/direct/model/genai/GenAIParamsMetadata;

    return-void

    :cond_24
    const-string v0, "link"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_25

    sget-object v0, LX/05IR;->A00:LX/05IR;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/05IU;

    :cond_25
    iput-object v2, p1, LX/07Qc;->A0E:LX/05IU;

    return-void

    :cond_26
    const-string/jumbo v0, "video_call_event"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_27

    sget-object v0, LX/04KF;->A00:LX/04KF;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/04KG;

    :cond_27
    iput-object v2, p1, LX/07Qc;->A0J:LX/04KG;

    return-void

    :cond_28
    const-string v0, "in_app_notification_info"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_29

    sget-object v0, LX/0DBm;->A00:LX/0DBm;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0Gwp;

    :cond_29
    iput-object v2, p1, LX/07Qc;->A0N:LX/0Gwp;

    return-void

    :cond_2a
    const-string v0, "bloks_xma"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_2b

    sget-object v0, LX/0DBI;->A00:LX/0DBI;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0FvO;

    :cond_2b
    iput-object v2, p1, LX/07Qc;->A08:LX/0FvO;

    return-void

    :cond_2c
    const-string v0, "ctx_ad_conversation_starter_info"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_2d

    sget-object v0, LX/08Ts;->A00:LX/08Ts;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/08Tu;

    :cond_2d
    iput-object v2, p1, LX/07Qc;->A0M:LX/08Tu;

    return-void

    :cond_2e
    const-string v0, "biz_ai_agent_ad_conversation_info"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_2f

    sget-object v0, LX/0DZl;->A00:LX/0DZl;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0JAh;

    :cond_2f
    iput-object v2, p1, LX/07Qc;->A07:LX/0JAh;

    return-void

    :cond_30
    const-string v0, "is_disappearing"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1T:Z

    return-void

    :cond_31
    const-string v0, "armadillo_express_data"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_32

    sget-object v0, LX/0LK2;->A00:LX/0LK2;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/085O;

    :cond_32
    iput-object v2, p1, LX/07Qc;->A06:LX/085O;

    return-void

    :cond_33
    const-string v0, "instamadillo_action_log"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_34

    sget-object v0, LX/0DCm;->A00:LX/0DCm;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0GxM;

    :cond_34
    iput-object v2, p1, LX/07Qc;->A0O:LX/0GxM;

    return-void

    :cond_35
    const-string v0, "media_reaction_group"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_36

    sget-object v0, LX/04It;->A00:LX/04It;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/05pQ;

    :cond_36
    iput-object v2, p1, LX/07Qc;->A0Q:LX/05pQ;

    return-void

    :cond_37
    const-string v0, "mustache_ctas"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-ne v1, v0, :cond_9c

    invoke-static {}, LX/000H;->A0r()Ljava/util/ArrayList;

    move-result-object v2

    :cond_38
    :goto_1
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_9c

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_38

    sget-object v0, LX/07Ku;->A00:LX/07Ku;

    invoke-static {p0, v0, v2}, LX/0033;->A1B(LX/07BG;LX/07Ld;Ljava/util/AbstractCollection;)V

    goto :goto_1

    :cond_39
    const-string v0, "can_create_event"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1P:Z

    return-void

    :cond_3a
    const-string v0, "direct_event_info"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_3b

    sget-object v0, LX/0DBY;->A00:LX/0DBY;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0JkN;

    :cond_3b
    iput-object v2, p1, LX/07Qc;->A0B:LX/0JkN;

    return-void

    :cond_3c
    const-string v0, "media_event_metadata"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_3d

    sget-object v0, LX/0fRU;->A00:LX/0fRU;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0m1C;

    :cond_3d
    iput-object v2, p1, LX/07Qc;->A0P:LX/0m1C;

    return-void

    :cond_3e
    const-string v0, "reactions"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_3f

    sget-object v0, LX/04Jq;->A00:LX/04Jq;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/04Jw;

    :cond_3f
    iput-object v2, p1, LX/07Qc;->A0I:LX/04Jw;

    return-void

    :cond_40
    const-string v0, "edit_history"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-ne v1, v0, :cond_9d

    invoke-static {}, LX/000H;->A0r()Ljava/util/ArrayList;

    move-result-object v2

    :cond_41
    :goto_2
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_9d

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_41

    sget-object v0, LX/019R;->A00:LX/019R;

    invoke-static {p0, v0, v2}, LX/0033;->A1B(LX/07BG;LX/07Ld;Ljava/util/AbstractCollection;)V

    goto :goto_2

    :cond_42
    const-string v0, "cta_link"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_43

    sget-object v0, LX/0DBM;->A00:LX/0DBM;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0Jbb;

    :cond_43
    iput-object v2, p1, LX/07Qc;->A0A:LX/0Jbb;

    return-void

    :cond_44
    const-string v0, "like"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0w:Ljava/lang/String;

    return-void

    :cond_45
    const-string v0, "hide_in_thread"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1R:Z

    return-void

    :cond_46
    const-string/jumbo v0, "view_mode"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A1G:Ljava/lang/String;

    return-void

    :cond_47
    const-string v0, "forward_source_invite_link"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0s:Ljava/lang/String;

    return-void

    :cond_48
    const-string v0, "forward_source_item_id"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0t:Ljava/lang/String;

    return-void

    :cond_49
    const-string v0, "forward_source_name"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0u:Ljava/lang/String;

    return-void

    :cond_4a
    const-string v0, "is_forwarded_from_meta_ai"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1X:Z

    return-void

    :cond_4b
    const-string v0, "highly_forwarded_message"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1l:Z

    return-void

    :cond_4c
    const-string v0, "send_silently"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1h:Z

    return-void

    :cond_4d
    const-string/jumbo v0, "skip_bump_thread"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1m:Z

    return-void

    :cond_4e
    const-string v0, "can_have_attachment"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1Q:Z

    return-void

    :cond_4f
    const-string v0, "is_biz_chat_bot_instant_reply_vertical"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1Z:Z

    return-void

    :cond_50
    const-string v0, "save_icon_state"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-static {p0}, LX/0033;->A0h(LX/07BG;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0c:Ljava/lang/Integer;

    return-void

    :cond_51
    const-string v0, "processed_business_suggestion"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1b:Z

    return-void

    :cond_52
    const-string v0, "serialized_receiver_fetch_params"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A18:Ljava/lang/String;

    return-void

    :cond_53
    const-string v0, "serialized_content_ref"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A16:Ljava/lang/String;

    return-void

    :cond_54
    const-string/jumbo v0, "tq_seq_id"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-static {p0}, LX/0033;->A0j(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0m:Ljava/lang/Long;

    return-void

    :cond_55
    const-string v0, "channel_message_seen_count"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    invoke-static {p0}, LX/0033;->A0h(LX/07BG;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0Z:Ljava/lang/Integer;

    return-void

    :cond_56
    const/16 v0, 0xcf9

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_57

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A19:Ljava/lang/String;

    return-void

    :cond_57
    const-string v0, "is_saved_sticker"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1f:Z

    return-void

    :cond_58
    const-string v0, "is_from_msys"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_59

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1Y:Z

    return-void

    :cond_59
    const-string v0, "message_expiration_timestamp_ms"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0f:Ljava/lang/Long;

    return-void

    :cond_5a
    const-string v0, "message_ephemeral_lifetime_ms"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0e:Ljava/lang/Long;

    return-void

    :cond_5b
    const-string v0, "ephemeral_duration_sec"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0d:Ljava/lang/Long;

    return-void

    :cond_5c
    const-string v0, "ephemeral_view_timestamp_ms"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0i:Ljava/lang/Long;

    return-void

    :cond_5d
    const/16 v0, 0x210

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0g:Ljava/lang/Long;

    return-void

    :cond_5e
    const-string v0, "is_seen_by_both"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-static {p0}, LX/0033;->A0e(LX/07BG;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0Y:Ljava/lang/Boolean;

    return-void

    :cond_5f
    const-string v0, "ephemeral_after_view_expiration_timestamp_ms"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0h:Ljava/lang/Long;

    return-void

    :cond_60
    const-string v0, "is_receiver_fetch_copy_message"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1c:Z

    return-void

    :cond_61
    const-string v0, "receiver_fetch_action_type"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_62

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A14:Ljava/lang/String;

    return-void

    :cond_62
    const-string v0, "receiver_fetch_content_type"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A17:Ljava/lang/String;

    return-void

    :cond_63
    const-string v0, "receiver_fetch_content_owner"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A15:Ljava/lang/String;

    return-void

    :cond_64
    const-string v0, "is_edit_with_ai_eligible"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1U:Z

    return-void

    :cond_65
    const-string v0, "pending_message_follow_timestamp"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-static {p0}, LX/0033;->A0j(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0j:Ljava/lang/Long;

    return-void

    :cond_66
    const-string v0, "message_trace_id"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0z:Ljava/lang/String;

    return-void

    :cond_67
    const-string v0, "edit_count"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_68

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/07Qc;->A01:I

    return-void

    :cond_68
    const-string v0, "decryption_merge_error"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0r:Ljava/lang/String;

    return-void

    :cond_69
    const-string v0, "is_taken_down"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1j:Z

    return-void

    :cond_6a
    const-string v0, "scheduled_timestamp"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6b

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0l:Ljava/lang/Long;

    return-void

    :cond_6b
    const-string v0, "is_regenerated_bot_response"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6c

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1d:Z

    return-void

    :cond_6c
    const-string v0, "action_log_item_id"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6d

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0o:Ljava/lang/String;

    return-void

    :cond_6d
    const-string v0, "progressive_image_step"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6e

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0k:Ljava/lang/Long;

    return-void

    :cond_6e
    const-string v0, "progressive_image_raw_image_data_b64"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6f

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A13:Ljava/lang/String;

    return-void

    :cond_6f
    const-string v0, "message_item_type"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_70

    invoke-virtual {p0}, LX/07BG;->A1M()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LX/02fh;->A0G(Ljava/lang/Object;)V

    invoke-static {v0}, LX/04IL;->A00(Ljava/lang/String;)LX/04IL;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0W:LX/04IL;

    return-void

    :cond_70
    const-string/jumbo v0, "user_based_emoji_reactions"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0E:LX/02fa;

    if-ne v1, v0, :cond_9f

    invoke-static {}, LX/0020;->A0p()Ljava/util/LinkedHashMap;

    move-result-object v5

    :goto_3
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0A:LX/02fa;

    if-eq v1, v0, :cond_9e

    invoke-static {p0}, LX/02fh;->A0A(LX/07BG;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-ne v1, v0, :cond_71

    invoke-virtual {v5, v4, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_71
    invoke-static {}, LX/000H;->A0r()Ljava/util/ArrayList;

    move-result-object v3

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-eq v1, v0, :cond_73

    invoke-virtual {p0}, LX/07BG;->A1c()V

    :cond_72
    new-instance v0, LX/04KY;

    invoke-direct {v0, v3}, LX/04KY;-><init>(Ljava/util/List;)V

    invoke-virtual {v5, v4, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_73
    :goto_4
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_72

    sget-object v0, LX/04Js;->A00:LX/04Js;

    invoke-static {p0, v0, v3}, LX/0033;->A1B(LX/07BG;LX/07Ld;Ljava/util/AbstractCollection;)V

    goto :goto_4

    :cond_74
    const-string v0, "media_interventions"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0E:LX/02fa;

    if-ne v1, v0, :cond_a1

    invoke-static {}, LX/0020;->A0p()Ljava/util/LinkedHashMap;

    move-result-object v4

    :goto_5
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0A:LX/02fa;

    if-eq v1, v0, :cond_a0

    invoke-static {p0}, LX/02fh;->A0A(LX/07BG;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-ne v1, v0, :cond_75

    invoke-virtual {v4, v3, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_75
    invoke-static {p0}, LX/0033;->A0h(LX/07BG;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v3, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_76
    const-string/jumbo v0, "thread_key"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_78

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_77

    sget-object v0, LX/04Iu;->A00:LX/04Iu;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/instagram/model/direct/DirectThreadKey;

    :cond_77
    iput-object v2, p1, LX/07Qc;->A0V:Lcom/instagram/model/direct/DirectThreadKey;

    return-void

    :cond_78
    const-string v0, "direct_thread_id"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7a

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_79

    sget-object v0, LX/04Iv;->A00:LX/04Iv;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/04Iw;

    :cond_79
    iput-object v2, p1, LX/07Qc;->A0U:LX/04Iw;

    return-void

    :cond_7a
    const-string v0, "message_power_up"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_7b

    sget-object v0, LX/0DBj;->A00:LX/0DBj;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0Jbc;

    :cond_7b
    iput-object v2, p1, LX/07Qc;->A0G:LX/0Jbc;

    return-void

    :cond_7c
    const-string v0, "commands"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-ne v1, v0, :cond_a2

    invoke-static {}, LX/000H;->A0r()Ljava/util/ArrayList;

    move-result-object v2

    :cond_7d
    :goto_6
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_a2

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_7d

    sget-object v0, LX/0IUj;->A00:LX/0IUj;

    invoke-static {p0, v0, v2}, LX/0033;->A1B(LX/07BG;LX/07Ld;Ljava/util/AbstractCollection;)V

    goto :goto_6

    :cond_7e
    const-string/jumbo v0, "voting_info_center"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_80

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_7f

    sget-object v0, LX/0DBl;->A00:LX/0DBl;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0HyN;

    :cond_7f
    iput-object v2, p1, LX/07Qc;->A0K:LX/0HyN;

    return-void

    :cond_80
    const-string v0, "policy_violation"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_82

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_81

    sget-object v0, LX/0Daa;->A00:LX/0Daa;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0Jto;

    :cond_81
    iput-object v2, p1, LX/07Qc;->A0H:LX/0Jto;

    return-void

    :cond_82
    const-string/jumbo v0, "tombstone_reason"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_83

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A1C:Ljava/lang/String;

    return-void

    :cond_83
    const-string v0, "is_tombstone_revealable"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1k:Z

    return-void

    :cond_84
    const-string v0, "expressive_text_data"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_86

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_85

    sget-object v0, LX/0DZo;->A00:LX/0DZo;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0Aor;

    :cond_85
    iput-object v2, p1, LX/07Qc;->A0F:LX/0Aor;

    return-void

    :cond_86
    const-string v0, "bot_metadata"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_87

    sget-object v0, LX/0DBL;->A00:LX/0DBL;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0Jkt;

    :cond_87
    iput-object v2, p1, LX/07Qc;->A09:LX/0Jkt;

    return-void

    :cond_88
    const-string v0, "pending_message_send_status"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8b

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v4

    const/4 v3, 0x0

    sget-object v0, LX/0FB4;->A01:Lkotlin/enums/EnumEntries;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_89
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, LX/0FB4;

    iget v0, v0, LX/0FB4;->A00:I

    if-ne v0, v4, :cond_89

    move-object v3, v1

    :cond_8a
    check-cast v3, LX/0FB4;

    iput-object v3, p1, LX/07Qc;->A0R:LX/0FB4;

    return-void

    :cond_8b
    const-string v0, "action_log"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8d

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_8c

    sget-object v0, LX/04JN;->A00:LX/04JN;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/04Jn;

    :cond_8c
    iput-object v2, p1, LX/07Qc;->A05:LX/04Jn;

    return-void

    :cond_8d
    const-string v0, "clip_watched_action_logs"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8f

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-ne v1, v0, :cond_a3

    invoke-static {}, LX/000H;->A0r()Ljava/util/ArrayList;

    move-result-object v2

    :cond_8e
    :goto_7
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_a3

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_8e

    sget-object v0, LX/0DBK;->A00:LX/0DBK;

    invoke-static {p0, v0, v2}, LX/0033;->A1B(LX/07BG;LX/07Ld;Ljava/util/AbstractCollection;)V

    goto :goto_7

    :cond_8f
    const-string v0, "instant_reply_info"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_91

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_90

    sget-object v0, LX/0DAm;->A00:LX/0DAm;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0JAb;

    :cond_90
    iput-object v2, p1, LX/07Qc;->A02:LX/0JAb;

    return-void

    :cond_91
    const-string v0, "ai_consumption_params"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_93

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_92

    sget-object v0, LX/0DBG;->A00:LX/0DBG;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0Jix;

    :cond_92
    iput-object v2, p1, LX/07Qc;->A04:LX/0Jix;

    return-void

    :cond_93
    const/16 v0, 0x48

    invoke-static {v0}, LX/0821;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_94

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A1I:Ljava/lang/String;

    return-void

    :cond_94
    const-string v0, "is_cutout_sticker_creation_allowed"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_95

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/07Qc;->A1S:Z

    return-void

    :cond_95
    const-string v0, "original_media_igid"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_96

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A10:Ljava/lang/String;

    return-void

    :cond_96
    const-string v0, "lightbox_subtitle"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_98

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_97

    sget-object v0, LX/0YZH;->A00:LX/0YZH;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0dB9;

    :cond_97
    iput-object v2, p1, LX/07Qc;->A0D:LX/0dB9;

    return-void

    :cond_98
    const/16 v0, 0x4c7

    invoke-static {v0}, LX/0005;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9a

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_99

    sget-object v0, LX/0DZn;->A00:LX/0DZn;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0Jiy;

    :cond_99
    iput-object v2, p1, LX/07Qc;->A0C:LX/0Jiy;

    return-void

    :cond_9a
    const-string v0, "message_id"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0y:Ljava/lang/String;

    return-void

    :cond_9b
    invoke-static {v1}, LX/000H;->A0S(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    :cond_9c
    iput-object v2, p1, LX/07Qc;->A1O:Ljava/util/List;

    return-void

    :cond_9d
    iput-object v2, p1, LX/07Qc;->A1N:Ljava/util/List;

    return-void

    :cond_9e
    move-object v2, v5

    :cond_9f
    iput-object v2, p1, LX/07Qc;->A1J:Ljava/util/LinkedHashMap;

    return-void

    :cond_a0
    move-object v2, v4

    :cond_a1
    iput-object v2, p1, LX/07Qc;->A1K:Ljava/util/LinkedHashMap;

    return-void

    :cond_a2
    iput-object v2, p1, LX/07Qc;->A1M:Ljava/util/List;

    return-void

    :cond_a3
    iput-object v2, p1, LX/07Qc;->A1L:Ljava/util/List;

    return-void

    :cond_a4
    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A1A:Ljava/lang/String;

    return-void

    :cond_a5
    invoke-virtual {p0}, LX/07BG;->A1M()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LX/02fh;->A0G(Ljava/lang/Object;)V

    invoke-static {v0}, LX/04IL;->A00(Ljava/lang/String;)LX/04IL;

    move-result-object v0

    iput-object v0, p1, LX/07Qc;->A0X:LX/04IL;

    return-void
.end method
