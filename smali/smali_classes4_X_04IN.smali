.class public final LX/04IN;
.super LX/07Ld;
.source ""

# interfaces
.implements LX/0xmi;


# static fields
.field public static final A00:LX/04IN;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, LX/04IN;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LX/04IN;->A00:LX/04IN;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final A00(LX/07BE;LX/04IY;)V
    .locals 4

    if-eqz p1, :cond_96

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, p1, LX/04IY;->A1O:Ljava/lang/String;

    if-eqz v1, :cond_0

    const/16 v0, 0x6f

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v1, p1, LX/04IY;->A0S:LX/0Jkw;

    if-eqz v1, :cond_5

    const-string v0, "ai_music_clip_template_data"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v1, LX/0Jkw;->A00:Ljava/util/List;

    if-eqz v1, :cond_4

    const-string/jumbo v0, "words_timestamps"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/0Jiv;

    if-eqz v2, :cond_1

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v2, LX/0Jiv;->A02:Ljava/lang/String;

    if-eqz v1, :cond_2

    const-string/jumbo v0, "word"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-string/jumbo v1, "start_ms"

    iget v0, v2, LX/0Jiv;->A01:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    const-string v1, "end_ms"

    iget v0, v2, LX/0Jiv;->A00:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    invoke-virtual {p0}, LX/07BE;->A0o()V

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_4
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_5
    iget-object v1, p1, LX/04IY;->A1x:Ljava/lang/String;

    if-eqz v1, :cond_6

    const-string/jumbo v0, "xma_template_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    const-string/jumbo v1, "xma_layout_type"

    iget v0, p1, LX/04IY;->A03:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v2, p1, LX/04IY;->A0Y:LX/0Jiw;

    if-eqz v2, :cond_c

    const-string v0, "preview_icon_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v2, LX/0Jiw;->A01:Ljava/lang/String;

    if-eqz v1, :cond_7

    const-string v0, "preview_icon_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    iget-object v1, v2, LX/0Jiw;->A00:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_8

    const-string/jumbo v0, "url_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    :cond_8
    iget-object v1, v2, LX/0Jiw;->A02:Ljava/util/List;

    if-eqz v1, :cond_b

    const-string/jumbo v0, "urls_info"

    invoke-static {p0, v0, v1}, LX/0033;->A0x(LX/07BE;Ljava/lang/String;Ljava/util/List;)Ljava/util/Iterator;

    move-result-object v1

    :cond_9
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v0, :cond_9

    invoke-static {p0, v0}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    goto :goto_1

    :cond_a
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_b
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_c
    iget-object v1, p1, LX/04IY;->A0k:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_d

    const-string v0, "preview_url_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    :cond_d
    iget-object v1, p1, LX/04IY;->A1p:Ljava/lang/String;

    if-eqz v1, :cond_e

    const-string v0, "preview_url_mime_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    iget-object v0, p1, LX/04IY;->A0V:LX/04IZ;

    iget v1, v0, LX/04IZ;->A00:I

    const-string v0, "preview_layout_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v1, p1, LX/04IY;->A2E:Ljava/util/List;

    if-eqz v1, :cond_10

    const-string v0, "preview_extra_urls_info"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    invoke-static {p0, v0}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    goto :goto_2

    :cond_f
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_10
    const-string v2, "preview_media_fbid"

    iget-wide v0, p1, LX/04IY;->A0N:J

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    const-string v1, "preview_image_decoration_type"

    iget v0, p1, LX/04IY;->A0A:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    const-string v1, "preview_image_fallback_type"

    iget v0, p1, LX/04IY;->A0B:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v1, p1, LX/04IY;->A1S:Ljava/lang/String;

    if-eqz v1, :cond_11

    const-string v0, "header_title_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    iget-object v1, p1, LX/04IY;->A1R:Ljava/lang/String;

    if-eqz v1, :cond_12

    const-string v0, "header_subtitle_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    iget-object v1, p1, LX/04IY;->A1T:Ljava/lang/String;

    if-eqz v1, :cond_13

    const-string v0, "header_title_display_name"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_13
    iget-object v1, p1, LX/04IY;->A0g:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_14

    const-string v0, "header_icon_url_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    :cond_14
    iget-object v1, p1, LX/04IY;->A1Q:Ljava/lang/String;

    if-eqz v1, :cond_15

    const-string v0, "header_icon_url_mime_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    iget-object v1, p1, LX/04IY;->A2A:Ljava/util/List;

    if-eqz v1, :cond_17

    const-string v0, "header_icons_url_info"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    invoke-static {p0, v0}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    goto :goto_3

    :cond_16
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_17
    const-string v1, "header_icons_count"

    iget v0, p1, LX/04IY;->A02:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v0, p1, LX/04IY;->A1A:Ljava/lang/Long;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "collapsible_id"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_18
    iget-object v1, p1, LX/04IY;->A1u:Ljava/lang/String;

    if-eqz v1, :cond_19

    const-string/jumbo v0, "stack_creator_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_19
    iget-object v1, p1, LX/04IY;->A20:Ljava/lang/String;

    if-eqz v1, :cond_1a

    const-string/jumbo v0, "title_icon_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1a
    iget-object v1, p1, LX/04IY;->A1z:Ljava/lang/String;

    if-eqz v1, :cond_1b

    const-string/jumbo v0, "title_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1b
    iget-object v1, p1, LX/04IY;->A1J:Ljava/lang/String;

    if-eqz v1, :cond_1c

    const-string v0, "caption_body_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1c
    iget-object v1, p1, LX/04IY;->A1w:Ljava/lang/String;

    if-eqz v1, :cond_1d

    const-string/jumbo v0, "subtitle_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    iget-object v2, p1, LX/04IY;->A0T:LX/0Gwm;

    if-eqz v2, :cond_20

    const-string v0, "facepile_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-virtual {p0}, LX/07BE;->A0r()V

    const-string v0, "facepile_view_urls"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    iget-object v0, v2, LX/0Gwm;->A01:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, LX/07BE;->A1E(Ljava/lang/String;)V

    goto :goto_4

    :cond_1e
    invoke-virtual {p0}, LX/07BE;->A0n()V

    iget-object v0, v2, LX/0Gwm;->A00:Ljava/lang/Integer;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "facepile_count"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_1f
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_20
    iget-object v1, p1, LX/04IY;->A21:Ljava/lang/String;

    if-eqz v1, :cond_21

    const-string/jumbo v0, "title_text_color"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_21
    const-string v1, "max_title_num_of_lines"

    iget v0, p1, LX/04IY;->A08:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    const-string v1, "max_subtitle_num_of_lines"

    iget v0, p1, LX/04IY;->A07:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v1, p1, LX/04IY;->A1P:Ljava/lang/String;

    if-eqz v1, :cond_22

    const-string v0, "group_name"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_22
    iget-object v1, p1, LX/04IY;->A1L:Ljava/lang/String;

    if-eqz v1, :cond_23

    const-string/jumbo v0, "target_url"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_23
    iget-object v1, p1, LX/04IY;->A1H:Ljava/lang/String;

    if-eqz v1, :cond_24

    const-string v0, "attachment_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_24
    iget-object v1, p1, LX/04IY;->A1M:Ljava/lang/String;

    if-eqz v1, :cond_25

    const-string v0, "default_cta_title"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    iget-object v1, p1, LX/04IY;->A1N:Ljava/lang/String;

    if-eqz v1, :cond_26

    const-string v0, "default_cta_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_26
    iget-object v1, p1, LX/04IY;->A28:Ljava/util/List;

    if-eqz v1, :cond_28

    const-string v0, "cta_buttons"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/07Kv;

    invoke-static {p0, v0}, LX/07Ku;->A00(LX/07BE;LX/07Kv;)V

    goto :goto_5

    :cond_27
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_28
    iget-object v1, p1, LX/04IY;->A1U:Ljava/lang/String;

    if-eqz v1, :cond_29

    const-string v0, "ig_template_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_29
    iget-object v1, p1, LX/04IY;->A0m:Lcom/instagram/model/mediasize/GifUrlImpl;

    if-eqz v1, :cond_2a

    const-string v0, "playable_url_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, Lcom/instagram/model/mediasize/GifUrlImpl__JsonHelper;->A00(LX/07BE;Lcom/instagram/model/mediasize/GifUrlImpl;)V

    :cond_2a
    iget-object v1, p1, LX/04IY;->A0e:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_2b

    const-string v0, "accessory_preview_url_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    :cond_2b
    iget-object v1, p1, LX/04IY;->A0d:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_2c

    const-string v0, "accessory_playable_url_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    :cond_2c
    const/16 v0, 0x951

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v1

    iget v0, p1, LX/04IY;->A00:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v1, p1, LX/04IY;->A1G:Ljava/lang/String;

    if-eqz v1, :cond_2d

    const-string v0, "accessibility_summary_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2d
    iget-object v1, p1, LX/04IY;->A1F:Ljava/lang/String;

    if-eqz v1, :cond_2e

    const-string v0, "accessibility_summary_hint"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2e
    const-string v1, "is_sharable"

    iget-boolean v0, p1, LX/04IY;->A2I:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string v2, "list_items_id"

    iget-wide v0, p1, LX/04IY;->A0G:J

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    iget-object v1, p1, LX/04IY;->A1Y:Ljava/lang/String;

    if-eqz v1, :cond_2f

    const-string v0, "list_items_description_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2f
    iget-object v1, p1, LX/04IY;->A1c:Ljava/lang/String;

    if-eqz v1, :cond_30

    const-string v0, "list_items_secondary_description_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_30
    const-string v2, "list_item_id_1"

    iget-wide v0, p1, LX/04IY;->A0H:J

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    iget-object v1, p1, LX/04IY;->A1d:Ljava/lang/String;

    if-eqz v1, :cond_31

    const-string v0, "list_item_title_text_1"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_31
    iget-object v1, p1, LX/04IY;->A1Z:Ljava/lang/String;

    if-eqz v1, :cond_32

    const-string v0, "list_item_media_url_1"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_32
    const-string v1, "list_item_progress_bar_filled_percentage_1"

    iget v0, p1, LX/04IY;->A04:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    const-string/jumbo v1, "verified_type"

    iget v0, p1, LX/04IY;->A0E:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    const-string v2, "list_item_total_votes_count_1"

    iget-wide v0, p1, LX/04IY;->A0K:J

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    iget-object v1, p1, LX/04IY;->A1V:Ljava/lang/String;

    if-eqz v1, :cond_33

    const-string v0, "list_item_accessibility_text_1"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_33
    iget-object v1, p1, LX/04IY;->A24:Ljava/util/List;

    if-eqz v1, :cond_35

    const-string v0, "list_item_voter_urls_1"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, LX/07BE;->A1E(Ljava/lang/String;)V

    goto :goto_6

    :cond_34
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_35
    const-string v2, "list_item_id_2"

    iget-wide v0, p1, LX/04IY;->A0I:J

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    iget-object v1, p1, LX/04IY;->A1e:Ljava/lang/String;

    if-eqz v1, :cond_36

    const-string v0, "list_item_title_text_2"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_36
    iget-object v1, p1, LX/04IY;->A1a:Ljava/lang/String;

    if-eqz v1, :cond_37

    const-string v0, "list_item_media_url_2"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_37
    const-string v1, "list_item_progress_bar_filled_percentage_2"

    iget v0, p1, LX/04IY;->A05:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    const-string v2, "list_item_total_votes_count_2"

    iget-wide v0, p1, LX/04IY;->A0L:J

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    iget-object v1, p1, LX/04IY;->A1W:Ljava/lang/String;

    if-eqz v1, :cond_38

    const-string v0, "list_item_accessibility_text_2"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_38
    iget-object v1, p1, LX/04IY;->A25:Ljava/util/List;

    if-eqz v1, :cond_3a

    const-string v0, "list_item_voter_urls_2"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, LX/07BE;->A1E(Ljava/lang/String;)V

    goto :goto_7

    :cond_39
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_3a
    const-string v2, "list_item_id_3"

    iget-wide v0, p1, LX/04IY;->A0J:J

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    iget-object v1, p1, LX/04IY;->A1f:Ljava/lang/String;

    if-eqz v1, :cond_3b

    const-string v0, "list_item_title_text_3"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3b
    iget-object v1, p1, LX/04IY;->A1b:Ljava/lang/String;

    if-eqz v1, :cond_3c

    const-string v0, "list_item_media_url_3"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3c
    const-string v1, "list_item_progress_bar_filled_percentage_3"

    iget v0, p1, LX/04IY;->A06:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    const-string v2, "list_item_total_votes_count_3"

    iget-wide v0, p1, LX/04IY;->A0M:J

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    iget-object v1, p1, LX/04IY;->A1X:Ljava/lang/String;

    if-eqz v1, :cond_3d

    const-string v0, "list_item_accessibility_text_3"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3d
    iget-object v1, p1, LX/04IY;->A26:Ljava/util/List;

    if-eqz v1, :cond_3f

    const-string v0, "list_item_voter_urls_3"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, LX/07BE;->A1E(Ljava/lang/String;)V

    goto :goto_8

    :cond_3e
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_3f
    iget-object v1, p1, LX/04IY;->A0a:LX/04Jn;

    if-eqz v1, :cond_40

    const-string v0, "action_log"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/04JN;->A00(LX/07BE;LX/04Jn;)V

    :cond_40
    iget-object v1, p1, LX/04IY;->A1i:Ljava/lang/String;

    if-eqz v1, :cond_41

    const-string v0, "list_items_author_user_igid"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_41
    iget-object v1, p1, LX/04IY;->A2B:Ljava/util/List;

    if-eqz v1, :cond_43

    const-string v0, "list_item_voter_igids_1"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, LX/07BE;->A1E(Ljava/lang/String;)V

    goto :goto_9

    :cond_42
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_43
    iget-object v1, p1, LX/04IY;->A2C:Ljava/util/List;

    if-eqz v1, :cond_45

    const-string v0, "list_item_voter_igids_2"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, LX/07BE;->A1E(Ljava/lang/String;)V

    goto :goto_a

    :cond_44
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_45
    iget-object v1, p1, LX/04IY;->A2D:Ljava/util/List;

    if-eqz v1, :cond_47

    const-string v0, "list_item_voter_igids_3"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, LX/07BE;->A1E(Ljava/lang/String;)V

    goto :goto_b

    :cond_46
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_47
    iget-object v1, p1, LX/04IY;->A0R:Lcom/instagram/common/typedurl/ImageUrl;

    if-eqz v1, :cond_48

    const-string v0, "list_items_author_user_image_url"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fm;->A01(LX/07BE;Lcom/instagram/common/typedurl/ImageUrl;)V

    :cond_48
    iget-object v1, p1, LX/04IY;->A0f:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_49

    const-string v0, "favicon_url_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    :cond_49
    iget-object v1, p1, LX/04IY;->A29:Ljava/util/List;

    if-eqz v1, :cond_4b

    const-string v0, "favicons_url_info"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    invoke-static {p0, v0}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    goto :goto_c

    :cond_4a
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_4b
    iget-object v0, p1, LX/04IY;->A0U:LX/04Ih;

    if-eqz v0, :cond_4c

    const-string v1, "favicon_style"

    iget v0, v0, LX/04Ih;->A00:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_4c
    iget-object v1, p1, LX/04IY;->A1n:Ljava/lang/String;

    if-eqz v1, :cond_4d

    const-string v0, "playable_audio_url"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4d
    iget-object v0, p1, LX/04IY;->A19:Ljava/lang/Long;

    if-eqz v0, :cond_4e

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "audio_segment_start_time_ms"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_4e
    iget-object v0, p1, LX/04IY;->A18:Ljava/lang/Long;

    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "audio_segment_duration_ms"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_4f
    iget-object v0, p1, LX/04IY;->A16:Ljava/lang/Long;

    if-eqz v0, :cond_50

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "audio_asset_id"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_50
    iget-object v0, p1, LX/04IY;->A0p:Ljava/lang/Boolean;

    if-eqz v0, :cond_51

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v0, "is_explicit"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    :cond_51
    iget-object v0, p1, LX/04IY;->A17:Ljava/lang/Long;

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const/16 v0, 0x27

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_52
    iget-object v0, p1, LX/04IY;->A1D:Ljava/lang/Long;

    if-eqz v0, :cond_53

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "overlap_duration_in_ms"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_53
    iget-object v1, p1, LX/04IY;->A2G:Ljava/util/List;

    if-eqz v1, :cond_55

    const-string v0, "music_preview_countries_allowed"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, LX/07BE;->A1E(Ljava/lang/String;)V

    goto :goto_d

    :cond_54
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_55
    iget-object v0, p1, LX/04IY;->A1E:Ljava/lang/Long;

    if-eqz v0, :cond_56

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string/jumbo v0, "target_expiry_timestamp_ms"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_56
    const-string v1, "cta_layout_style"

    iget v0, p1, LX/04IY;->A01:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v0, p1, LX/04IY;->A1B:Ljava/lang/Long;

    if-eqz v0, :cond_57

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "countdown_timestamp_ms"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_57
    iget-object v1, p1, LX/04IY;->A1g:Ljava/lang/String;

    if-eqz v1, :cond_58

    const-string v0, "logging_generic_xma_content_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_58
    iget-object v0, p1, LX/04IY;->A1C:Ljava/lang/Long;

    if-eqz v0, :cond_59

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    const-string v0, "logging_generic_xma_content_id"

    invoke-virtual {p0, v0, v1, v2}, LX/07BE;->A0c(Ljava/lang/String;J)V

    :cond_59
    iget-object v0, p1, LX/04IY;->A0y:Ljava/lang/Integer;

    if-eqz v0, :cond_5a

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "original_image_width"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_5a
    iget-object v0, p1, LX/04IY;->A0x:Ljava/lang/Integer;

    if-eqz v0, :cond_5b

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "original_image_height"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_5b
    iget-object v1, p1, LX/04IY;->A0n:Lcom/instagram/model/mediasize/ImageInfoImpl;

    if-eqz v1, :cond_5c

    const-string v0, "image_versions2"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/06mc;->A01(LX/07BE;Lcom/instagram/model/mediasize/ImageInfoImpl;)V

    :cond_5c
    iget-object v1, p1, LX/04IY;->A1K:Ljava/lang/String;

    if-eqz v1, :cond_5d

    const-string v0, "color_hex"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5d
    iget-object v1, p1, LX/04IY;->A1I:Ljava/lang/String;

    if-eqz v1, :cond_5e

    const-string v0, "background_color"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5e
    iget-object v0, p1, LX/04IY;->A12:Ljava/lang/Integer;

    if-eqz v0, :cond_5f

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "placeholder_reason"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_5f
    iget-object v0, p1, LX/04IY;->A11:Ljava/lang/Integer;

    if-eqz v0, :cond_60

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "placeholder_detail_reason"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_60
    iget-object v1, p1, LX/04IY;->A0b:LX/0JtO;

    if-eqz v1, :cond_61

    const-string v0, "direct_event_data"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/0e1L;->A00(LX/07BE;LX/0JtO;)V

    :cond_61
    iget-object v0, p1, LX/04IY;->A0z:Ljava/lang/Integer;

    if-eqz v0, :cond_62

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "overlay_icon_glyph"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_62
    iget-object v1, p1, LX/04IY;->A1k:Ljava/lang/String;

    if-eqz v1, :cond_63

    const/16 v0, 0x9a

    invoke-static {v0}, LX/0SS4;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_63
    iget-object v0, p1, LX/04IY;->A10:Ljava/lang/Integer;

    if-eqz v0, :cond_64

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "overlay_layout"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_64
    iget-object v1, p1, LX/04IY;->A1j:Ljava/lang/String;

    if-eqz v1, :cond_65

    const-string v0, "overlay_description"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_65
    iget-object v1, p1, LX/04IY;->A1t:Ljava/lang/String;

    if-eqz v1, :cond_66

    const-string v0, "serialized_content_ref"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_66
    iget-object v0, p1, LX/04IY;->A0s:Ljava/lang/Boolean;

    if-eqz v0, :cond_67

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string/jumbo v0, "should_respect_server_preview_size"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    :cond_67
    iget-object v0, p1, LX/04IY;->A0q:Ljava/lang/Boolean;

    if-eqz v0, :cond_68

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v0, "is_borderless"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    :cond_68
    iget-object v1, p1, LX/04IY;->A1v:Ljava/lang/String;

    if-eqz v1, :cond_69

    const-string/jumbo v0, "sticker_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_69
    const-string v1, "is_text_above_xma"

    iget-boolean v0, p1, LX/04IY;->A2J:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v0, p1, LX/04IY;->A0v:Ljava/lang/Integer;

    if-eqz v0, :cond_6a

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "save_icon_state"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_6a
    iget-object v0, p1, LX/04IY;->A0r:Ljava/lang/Boolean;

    if-eqz v0, :cond_6b

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v0, "is_quoted"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    :cond_6b
    iget-object v1, p1, LX/04IY;->A1o:Ljava/lang/String;

    if-eqz v1, :cond_6c

    const-string v0, "presence_source"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6c
    iget-object v0, p1, LX/04IY;->A0w:Ljava/lang/Integer;

    if-eqz v0, :cond_6d

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "nux_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_6d
    iget-object v0, p1, LX/04IY;->A13:Ljava/lang/Integer;

    if-eqz v0, :cond_6e

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string/jumbo v0, "subtitle_decoration_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_6e
    iget-object v1, p1, LX/04IY;->A1q:Ljava/lang/String;

    if-eqz v1, :cond_6f

    const-string v0, "quoted_attribution_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6f
    iget-object v1, p1, LX/04IY;->A1r:Ljava/lang/String;

    if-eqz v1, :cond_70

    const-string v0, "quoted_caption_body_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_70
    iget-object v1, p1, LX/04IY;->A1s:Ljava/lang/String;

    if-eqz v1, :cond_71

    const-string v0, "quoted_title_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_71
    iget-object v1, p1, LX/04IY;->A0l:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_72

    const-string v0, "quoted_favicon_url_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    :cond_72
    const-string v1, "quoted_author_verified_type"

    iget v0, p1, LX/04IY;->A0C:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v1, p1, LX/04IY;->A1m:Ljava/lang/String;

    if-eqz v1, :cond_73

    const-string v0, "parent_post_title_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_73
    iget-object v1, p1, LX/04IY;->A1l:Ljava/lang/String;

    if-eqz v1, :cond_74

    const-string v0, "parent_post_caption_body_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_74
    iget-object v1, p1, LX/04IY;->A0h:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_75

    const-string v0, "parent_post_favicon_url_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    :cond_75
    const-string v1, "parent_post_author_verified_type"

    iget v0, p1, LX/04IY;->A09:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    iget-object v1, p1, LX/04IY;->A0i:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_76

    const-string v0, "parent_post_preview_url_info"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    :cond_76
    iget-object v1, p1, LX/04IY;->A1y:Ljava/lang/String;

    if-eqz v1, :cond_77

    const-string/jumbo v0, "threads_post_igid"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_77
    iget-object v0, p1, LX/04IY;->A14:Ljava/lang/Integer;

    if-eqz v0, :cond_78

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string/jumbo v0, "threads_post_truncation_length"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_78
    iget-object v2, p1, LX/04IY;->A0Z:LX/0Jjw;

    if-eqz v2, :cond_7e

    const-string v0, "linked_media_playlist_data"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v2, LX/0Jjw;->A03:Ljava/lang/String;

    if-eqz v1, :cond_79

    const-string v0, "playlist_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_79
    iget-object v1, v2, LX/0Jjw;->A04:Ljava/lang/String;

    if-eqz v1, :cond_7a

    const-string/jumbo v0, "title"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7a
    iget-object v1, v2, LX/0Jjw;->A02:Ljava/lang/String;

    if-eqz v1, :cond_7b

    const-string v0, "episode_order_text"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7b
    iget-object v0, v2, LX/0Jjw;->A01:Ljava/lang/Integer;

    if-eqz v0, :cond_7c

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "order"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_7c
    iget-object v0, v2, LX/0Jjw;->A00:Ljava/lang/Integer;

    if-eqz v0, :cond_7d

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "count"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_7d
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_7e
    const-string/jumbo v1, "should_refresh"

    iget-boolean v0, p1, LX/04IY;->A2K:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    const-string v1, "is_from_receiver_fetch"

    iget-boolean v0, p1, LX/04IY;->A2H:Z

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    iget-object v1, p1, LX/04IY;->A0j:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_7f

    const-string v0, "preview_immersive_url"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fk;->A00(LX/07BE;Lcom/instagram/model/mediasize/ExtendedImageUrl;)V

    :cond_7f
    iget-object v0, p1, LX/04IY;->A0t:Ljava/lang/Boolean;

    if-eqz v0, :cond_80

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string/jumbo v0, "should_mute_audio"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    :cond_80
    const-string v2, "last_refreshed_timestamp_ms"

    iget-wide v0, p1, LX/04IY;->A0F:J

    invoke-virtual {p0, v2, v0, v1}, LX/07BE;->A0c(Ljava/lang/String;J)V

    iget-object v1, p1, LX/04IY;->A27:Ljava/util/List;

    if-eqz v1, :cond_84

    const-string v0, "children"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_81
    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_83

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/0Jgy;

    if-eqz v0, :cond_81

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v0, LX/0Jgy;->A00:LX/04IY;

    if-eqz v1, :cond_82

    const-string/jumbo v0, "xma"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/04IN;->A00(LX/07BE;LX/04IY;)V

    :cond_82
    invoke-virtual {p0}, LX/07BE;->A0o()V

    goto :goto_e

    :cond_83
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_84
    iget-object v1, p1, LX/04IY;->A0O:LX/0MuM;

    if-eqz v1, :cond_85

    const-string/jumbo v0, "unified_response"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {v1}, LX/0xeJ;->A00(LX/0N1p;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LX/01KH;->A0J(Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, LX/07BE;->A1D(Ljava/lang/String;)V

    :cond_85
    iget-object v2, p1, LX/04IY;->A0W:LX/0Jht;

    if-eqz v2, :cond_88

    const-string v0, "cache_metadata"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-virtual {p0}, LX/07BE;->A0r()V

    iget-object v1, v2, LX/0Jht;->A01:Ljava/lang/String;

    if-eqz v1, :cond_86

    const-string v0, "section_id"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_86
    iget-object v0, v2, LX/0Jht;->A00:Ljava/lang/Integer;

    if-eqz v0, :cond_87

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string v0, "cache_status"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_87
    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_88
    iget-object v1, p1, LX/04IY;->A2F:Ljava/util/List;

    if-eqz v1, :cond_8a

    const-string/jumbo v0, "table"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_89

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/api/schemas/GenericFBAttachmentTableRowImpl;

    invoke-static {p0, v0}, LX/0CtY;->A00(LX/07BE;Lcom/instagram/api/schemas/GenericFBAttachmentTableRowImpl;)V

    goto :goto_f

    :cond_89
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_8a
    iget-object v1, p1, LX/04IY;->A0P:Lcom/instagram/api/schemas/GenericFBAttachmentCodeImpl;

    if-eqz v1, :cond_8b

    const-string v0, "code"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/0gRA;->A00(LX/07BE;Lcom/instagram/api/schemas/GenericFBAttachmentCodeImpl;)V

    :cond_8b
    iget-object v1, p1, LX/04IY;->A0X:LX/0PUO;

    if-eqz v1, :cond_8c

    const-string v0, "block_latex"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/0IUA;->A00(LX/07BE;LX/0PUO;)V

    :cond_8c
    iget-object v1, p1, LX/04IY;->A23:Ljava/util/List;

    if-eqz v1, :cond_8e

    const-string v0, "inline_latex"

    invoke-static {p0, v0}, LX/02fh;->A0F(LX/07BE;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/0PUP;

    invoke-static {p0, v0}, LX/0IUJ;->A00(LX/07BE;LX/0PUP;)V

    goto :goto_10

    :cond_8d
    invoke-virtual {p0}, LX/07BE;->A0n()V

    :cond_8e
    iget-object v0, p1, LX/04IY;->A15:Ljava/lang/Integer;

    if-eqz v0, :cond_8f

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    const-string/jumbo v0, "view_count"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0b(Ljava/lang/String;I)V

    :cond_8f
    iget-object v1, p1, LX/04IY;->A22:Ljava/lang/String;

    if-eqz v1, :cond_90

    const-string/jumbo v0, "view_mode"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_90
    iget-object v1, p1, LX/04IY;->A1h:Ljava/lang/String;

    if-eqz v1, :cond_91

    const-string v0, "ig_product_type"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_91
    iget-object v1, p1, LX/04IY;->A0Q:Lcom/instagram/common/typedurl/ImageUrl;

    if-eqz v1, :cond_92

    const/16 v0, 0xc5

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/02fm;->A01(LX/07BE;Lcom/instagram/common/typedurl/ImageUrl;)V

    :cond_92
    iget-object v0, p1, LX/04IY;->A0o:Ljava/lang/Boolean;

    if-eqz v0, :cond_93

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v0, "disable_copy_option"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0e(Ljava/lang/String;Z)V

    :cond_93
    iget-object v0, p1, LX/04IY;->A0u:Ljava/lang/Float;

    if-eqz v0, :cond_94

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const-string v0, "doodle_space_height"

    invoke-virtual {p0, v0, v1}, LX/07BE;->A0a(Ljava/lang/String;F)V

    :cond_94
    iget-object v1, p1, LX/04IY;->A0c:Lcom/instagram/direct/model/riff/IGDirectAttributionMetadata;

    if-eqz v1, :cond_95

    const-string v0, "attribution_metadata"

    invoke-virtual {p0, v0}, LX/07BE;->A1A(Ljava/lang/String;)V

    invoke-static {p0, v1}, LX/0YZY;->A00(LX/07BE;Lcom/instagram/direct/model/riff/IGDirectAttributionMetadata;)V

    :cond_95
    const-string/jumbo v1, "story_repost_reason"

    iget v0, p1, LX/04IY;->A0D:I

    invoke-virtual {p0, v1, v0}, LX/07BE;->A0b(Ljava/lang/String;I)V

    invoke-virtual {p0}, LX/07BE;->A0o()V

    :cond_96
    return-void
.end method

.method public static final A01(LX/07BG;LX/04IY;Ljava/lang/String;)V
    .locals 5

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    shr-int/lit8 v0, v1, 0x6

    and-int/lit8 v0, v0, 0xf

    packed-switch v0, :pswitch_data_0

    :cond_0
    return-void

    :pswitch_0
    sparse-switch v1, :sswitch_data_0

    return-void

    :sswitch_0
    const-string v0, "parent_post_preview_url_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0i:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    return-void

    :sswitch_1
    const-string/jumbo v0, "table"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-ne v1, v0, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_1
    :goto_0
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_d

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_1

    sget-object v0, LX/0CtY;->A00:LX/0CtY;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v2, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :sswitch_2
    const-string v0, "doodle_space_height"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A0W()D

    move-result-wide v1

    double-to-float v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0u:Ljava/lang/Float;

    return-void

    :sswitch_3
    const-string v0, "parent_post_caption_body_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1l:Ljava/lang/String;

    return-void

    :sswitch_4
    const-string v0, "presence_source"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1o:Ljava/lang/String;

    return-void

    :sswitch_5
    const-string v0, "favicon_style"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result p0

    invoke-static {}, LX/04Ih;->values()[LX/04Ih;

    move-result-object v4

    array-length v3, v4

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v3, :cond_e

    aget-object v1, v4, v2

    iget v0, v1, LX/04Ih;->A00:I

    if-eq v0, p0, :cond_f

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :pswitch_1
    sparse-switch v1, :sswitch_data_1

    return-void

    :sswitch_6
    const-string v0, "list_item_media_url_3"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1b:Ljava/lang/String;

    return-void

    :sswitch_7
    const-string v0, "list_item_media_url_2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1a:Ljava/lang/String;

    return-void

    :sswitch_8
    const-string v0, "list_item_media_url_1"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1Z:Ljava/lang/String;

    return-void

    :sswitch_9
    const-string v0, "header_title_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1S:Ljava/lang/String;

    return-void

    :sswitch_a
    const-string v0, "preview_image_fallback_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A0B:I

    return-void

    :sswitch_b
    const-string v0, "overlap_duration_in_ms"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1D:Ljava/lang/Long;

    return-void

    :sswitch_c
    const-string v0, "is_text_above_xma"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/04IY;->A2J:Z

    return-void

    :pswitch_2
    sparse-switch v1, :sswitch_data_2

    return-void

    :sswitch_d
    const-string v0, "cache_metadata"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/0DB6;->A00:LX/0DB6;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/0Jht;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0W:LX/0Jht;

    return-void

    :sswitch_e
    const-string v0, "quoted_caption_body_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1r:Ljava/lang/String;

    return-void

    :sswitch_f
    const-string v0, "preview_extra_urls_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-ne v1, v0, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_2
    :goto_2
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_10

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_2

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v2, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :sswitch_10
    const-string v0, "favicon_url_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0f:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    return-void

    :sswitch_11
    const-string v0, "header_icon_url_mime_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1Q:Ljava/lang/String;

    return-void

    :sswitch_12
    const-string/jumbo v0, "subtitle_decoration_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A13:Ljava/lang/Integer;

    return-void

    :sswitch_13
    const-string/jumbo v0, "xma_layout_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A03:I

    return-void

    :sswitch_14
    const/16 v0, 0x6f

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1O:Ljava/lang/String;

    return-void

    :sswitch_15
    const-string v0, "max_subtitle_num_of_lines"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A07:I

    return-void

    :pswitch_3
    sparse-switch v1, :sswitch_data_3

    return-void

    :sswitch_16
    const-string v0, "parent_post_favicon_url_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0h:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    return-void

    :sswitch_17
    const-string v0, "preview_media_fbid"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    iput-wide v0, p1, LX/04IY;->A0N:J

    return-void

    :sswitch_18
    const/16 v0, 0x27

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A17:Ljava/lang/Long;

    return-void

    :sswitch_19
    const-string v0, "is_from_receiver_fetch"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/04IY;->A2H:Z

    return-void

    :sswitch_1a
    const-string v0, "is_sharable"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/04IY;->A2I:Z

    return-void

    :sswitch_1b
    const-string v0, "nux_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0w:Ljava/lang/Integer;

    return-void

    :sswitch_1c
    const-string v0, "audio_segment_duration_ms"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A18:Ljava/lang/Long;

    return-void

    :sswitch_1d
    const-string v0, "image_versions2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/06mc;->A00:LX/06mc;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ImageInfoImpl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0n:Lcom/instagram/model/mediasize/ImageInfoImpl;

    return-void

    :sswitch_1e
    const-string v0, "audio_asset_id"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A16:Ljava/lang/Long;

    return-void

    :pswitch_4
    sparse-switch v1, :sswitch_data_4

    return-void

    :sswitch_1f
    const-string v0, "default_cta_title"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1M:Ljava/lang/String;

    return-void

    :sswitch_20
    const-string v0, "list_item_accessibility_text_3"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1X:Ljava/lang/String;

    return-void

    :sswitch_21
    const-string v0, "list_item_accessibility_text_2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1W:Ljava/lang/String;

    return-void

    :sswitch_22
    const-string v0, "list_item_accessibility_text_1"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1V:Ljava/lang/String;

    return-void

    :sswitch_23
    const-string v0, "header_subtitle_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1R:Ljava/lang/String;

    return-void

    :sswitch_24
    const-string v0, "list_items_description_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1Y:Ljava/lang/String;

    return-void

    :sswitch_25
    const-string v0, "list_items_author_user_image_url"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    invoke-static {p0}, LX/02fm;->A00(LX/07BG;)Lcom/instagram/common/typedurl/SimpleImageUrl;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0R:Lcom/instagram/common/typedurl/ImageUrl;

    return-void

    :sswitch_26
    const-string v0, "accessibility_summary_hint"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1F:Ljava/lang/String;

    return-void

    :sswitch_27
    const-string v0, "logging_generic_xma_content_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1g:Ljava/lang/String;

    return-void

    :sswitch_28
    const-string v0, "attribution_metadata"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/0YZY;->A00:LX/0YZY;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/direct/model/riff/IGDirectAttributionMetadata;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0c:Lcom/instagram/direct/model/riff/IGDirectAttributionMetadata;

    return-void

    :sswitch_29
    const-string/jumbo v0, "view_count"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A15:Ljava/lang/Integer;

    return-void

    :sswitch_2a
    const-string/jumbo v0, "view_mode"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A22:Ljava/lang/String;

    return-void

    :sswitch_2b
    const-string v0, "quoted_attribution_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1q:Ljava/lang/String;

    return-void

    :pswitch_5
    sparse-switch v1, :sswitch_data_5

    return-void

    :sswitch_2c
    const-string v0, "caption_body_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1J:Ljava/lang/String;

    return-void

    :sswitch_2d
    const/16 v0, 0x951

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A00:I

    return-void

    :sswitch_2e
    const-string v0, "placeholder_reason"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A12:Ljava/lang/Integer;

    return-void

    :sswitch_2f
    const-string/jumbo v0, "threads_post_truncation_length"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A14:Ljava/lang/Integer;

    return-void

    :sswitch_30
    const-string v0, "overlay_description"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1j:Ljava/lang/String;

    return-void

    :sswitch_31
    const-string/jumbo v0, "title_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1z:Ljava/lang/String;

    return-void

    :pswitch_6
    const v0, -0x4902d9af

    if-eq v1, v0, :cond_4

    const v0, -0x25a449a5

    if-eq v1, v0, :cond_3

    const v0, 0x72aeca7e

    if-ne v1, v0, :cond_0

    const-string v0, "ig_template_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1U:Ljava/lang/String;

    return-void

    :cond_3
    const-string v0, "list_items_secondary_description_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1c:Ljava/lang/String;

    return-void

    :cond_4
    const-string/jumbo v0, "verified_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A0E:I

    return-void

    :pswitch_7
    sparse-switch v1, :sswitch_data_6

    return-void

    :sswitch_32
    const-string v0, "ig_product_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1h:Ljava/lang/String;

    return-void

    :sswitch_33
    const-string v0, "parent_post_title_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1m:Ljava/lang/String;

    return-void

    :sswitch_34
    const-string v0, "list_item_progress_bar_filled_percentage_3"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A06:I

    return-void

    :sswitch_35
    const-string v0, "list_item_progress_bar_filled_percentage_2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A05:I

    return-void

    :sswitch_36
    const-string v0, "list_item_progress_bar_filled_percentage_1"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A04:I

    return-void

    :sswitch_37
    const-string v0, "ai_music_clip_template_data"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/0DAs;->A00:LX/0DAs;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/0Jkw;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0S:LX/0Jkw;

    return-void

    :sswitch_38
    const-string v0, "is_quoted"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0r:Ljava/lang/Boolean;

    return-void

    :sswitch_39
    const-string/jumbo v0, "title_text_color"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A21:Ljava/lang/String;

    return-void

    :sswitch_3a
    const-string/jumbo v0, "title_icon_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A20:Ljava/lang/String;

    return-void

    :sswitch_3b
    const-string v0, "cta_layout_style"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A01:I

    return-void

    :pswitch_8
    sparse-switch v1, :sswitch_data_7

    return-void

    :sswitch_3c
    const-string v0, "facepile_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/0DB5;->A00:LX/0DB5;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/0Gwm;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0T:LX/0Gwm;

    return-void

    :sswitch_3d
    const-string v0, "children"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-ne v1, v0, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_5
    :goto_3
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_11

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_5

    sget-object v0, LX/0DB7;->A00:LX/0DB7;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v2, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :sswitch_3e
    const-string/jumbo v0, "target_url"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1L:Ljava/lang/String;

    return-void

    :sswitch_3f
    const-string v0, "code"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/0gRA;->A00:LX/0gRA;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/api/schemas/GenericFBAttachmentCodeImpl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0P:Lcom/instagram/api/schemas/GenericFBAttachmentCodeImpl;

    return-void

    :sswitch_40
    const-string v0, "is_borderless"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0q:Ljava/lang/Boolean;

    return-void

    :sswitch_41
    const-string v0, "quoted_title_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1s:Ljava/lang/String;

    return-void

    :sswitch_42
    const-string v0, "overlay_layout"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A10:Ljava/lang/Integer;

    return-void

    :sswitch_43
    const-string/jumbo v0, "threads_post_igid"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1y:Ljava/lang/String;

    return-void

    :sswitch_44
    const-string v0, "audio_segment_start_time_ms"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A19:Ljava/lang/Long;

    return-void

    :pswitch_9
    sparse-switch v1, :sswitch_data_8

    return-void

    :sswitch_45
    const-string v0, "linked_media_playlist_data"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/0DBF;->A00:LX/0DBF;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/0Jjw;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0Z:LX/0Jjw;

    return-void

    :sswitch_46
    const-string v0, "action_log"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/04JN;->A00:LX/04JN;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/04Jn;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0a:LX/04Jn;

    return-void

    :sswitch_47
    const-string v0, "is_explicit"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0p:Ljava/lang/Boolean;

    return-void

    :sswitch_48
    const-string v0, "parent_post_author_verified_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A09:I

    return-void

    :sswitch_49
    const-string v0, "disable_copy_option"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0o:Ljava/lang/Boolean;

    return-void

    :sswitch_4a
    const-string v0, "preview_immersive_url"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0j:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    return-void

    :sswitch_4b
    const/16 v0, 0x9a

    invoke-static {v0}, LX/0SS4;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1k:Ljava/lang/String;

    return-void

    :sswitch_4c
    const-string v0, "serialized_content_ref"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1t:Ljava/lang/String;

    return-void

    :sswitch_4d
    const-string v0, "list_item_title_text_3"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1f:Ljava/lang/String;

    return-void

    :sswitch_4e
    const-string v0, "list_item_title_text_2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1e:Ljava/lang/String;

    return-void

    :sswitch_4f
    const-string v0, "list_item_title_text_1"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1d:Ljava/lang/String;

    return-void

    :sswitch_50
    const-string v0, "attachment_id"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1H:Ljava/lang/String;

    return-void

    :sswitch_51
    const-string v0, "accessory_preview_url_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0e:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    return-void

    :pswitch_a
    sparse-switch v1, :sswitch_data_9

    return-void

    :sswitch_52
    const-string v0, "header_title_display_name"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1T:Ljava/lang/String;

    return-void

    :sswitch_53
    const-string/jumbo v0, "target_expiry_timestamp_ms"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1E:Ljava/lang/Long;

    return-void

    :sswitch_54
    const-string v0, "preview_image_decoration_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A0A:I

    return-void

    :sswitch_55
    const-string v0, "collapsible_id"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A1A:Ljava/lang/Long;

    return-void

    :sswitch_56
    const-string v0, "list_item_id_3"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    iput-wide v0, p1, LX/04IY;->A0J:J

    return-void

    :sswitch_57
    const-string v0, "list_item_id_2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    iput-wide v0, p1, LX/04IY;->A0I:J

    return-void

    :sswitch_58
    const-string v0, "list_item_id_1"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    iput-wide v0, p1, LX/04IY;->A0H:J

    return-void

    :sswitch_59
    const-string v0, "inline_latex"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-ne v1, v0, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_6
    :goto_4
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_12

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_6

    sget-object v0, LX/0IUJ;->A00:LX/0IUJ;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v2, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :sswitch_5a
    const-string v0, "save_icon_state"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0v:Ljava/lang/Integer;

    return-void

    :sswitch_5b
    const-string v0, "preview_url_mime_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1p:Ljava/lang/String;

    return-void

    :sswitch_5c
    const-string v0, "accessibility_summary_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1G:Ljava/lang/String;

    return-void

    :sswitch_5d
    const-string v0, "quoted_favicon_url_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0l:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    return-void

    :pswitch_b
    sparse-switch v1, :sswitch_data_a

    return-void

    :sswitch_5e
    const-string v0, "background_color"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1I:Ljava/lang/String;

    return-void

    :sswitch_5f
    const-string v0, "preview_layout_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v3

    sget-object v0, LX/04IZ;->A01:Lkotlin/enums/EnumEntries;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LX/04IZ;

    iget v0, v1, LX/04IZ;->A00:I

    if-ne v0, v3, :cond_7

    :goto_5
    iput-object v1, p1, LX/04IY;->A0V:LX/04IZ;

    return-void

    :cond_8
    sget-object v1, LX/04IZ;->A08:LX/04IZ;

    goto :goto_5

    :sswitch_60
    const-string v0, "quoted_author_verified_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A0C:I

    return-void

    :sswitch_61
    const-string v0, "overlay_icon_glyph"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0z:Ljava/lang/Integer;

    return-void

    :sswitch_62
    const-string/jumbo v0, "should_respect_server_preview_size"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0s:Ljava/lang/Boolean;

    return-void

    :sswitch_63
    const-string v0, "list_item_total_votes_count_3"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    iput-wide v0, p1, LX/04IY;->A0M:J

    return-void

    :sswitch_64
    const-string v0, "list_item_total_votes_count_2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    iput-wide v0, p1, LX/04IY;->A0L:J

    return-void

    :sswitch_65
    const-string v0, "list_item_total_votes_count_1"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    iput-wide v0, p1, LX/04IY;->A0K:J

    return-void

    :sswitch_66
    const-string v0, "playable_audio_url"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1n:Ljava/lang/String;

    return-void

    :sswitch_67
    const-string v0, "list_item_voter_urls_3"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A0B(LX/07BG;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A26:Ljava/util/List;

    return-void

    :sswitch_68
    const-string v0, "list_item_voter_urls_2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A0B(LX/07BG;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A25:Ljava/util/List;

    return-void

    :sswitch_69
    const-string v0, "list_item_voter_urls_1"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A0B(LX/07BG;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A24:Ljava/util/List;

    return-void

    :pswitch_c
    sparse-switch v1, :sswitch_data_b

    return-void

    :sswitch_6a
    const-string v0, "header_icons_count"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A02:I

    return-void

    :sswitch_6b
    const-string v0, "logging_generic_xma_content_id"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A1C:Ljava/lang/Long;

    return-void

    :sswitch_6c
    const-string/jumbo v0, "subtitle_text"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1w:Ljava/lang/String;

    return-void

    :sswitch_6d
    const-string v0, "music_preview_countries_allowed"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A0B(LX/07BG;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A2G:Ljava/util/List;

    return-void

    :sswitch_6e
    const-string v0, "favicons_url_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-ne v1, v0, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_9
    :goto_6
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_13

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_9

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v2, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :sswitch_6f
    const-string v0, "preview_icon_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/0DBC;->A00:LX/0DBC;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/0Jiw;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0Y:LX/0Jiw;

    return-void

    :sswitch_70
    const-string/jumbo v0, "xma_template_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1x:Ljava/lang/String;

    return-void

    :sswitch_71
    const-string/jumbo v0, "story_repost_reason"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A0D:I

    return-void

    :sswitch_72
    const-string v0, "header_icons_url_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-ne v1, v0, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_a
    :goto_7
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_14

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_a

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v2, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :sswitch_73
    const-string/jumbo v0, "sticker_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1v:Ljava/lang/String;

    return-void

    :pswitch_d
    sparse-switch v1, :sswitch_data_c

    return-void

    :sswitch_74
    const-string v0, "countdown_timestamp_ms"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A04(LX/07BG;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1B:Ljava/lang/Long;

    return-void

    :sswitch_75
    const-string v0, "list_item_voter_igids_3"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A0B(LX/07BG;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A2D:Ljava/util/List;

    return-void

    :sswitch_76
    const-string v0, "list_item_voter_igids_2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A0B(LX/07BG;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A2C:Ljava/util/List;

    return-void

    :sswitch_77
    const-string v0, "list_item_voter_igids_1"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A0B(LX/07BG;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A2B:Ljava/util/List;

    return-void

    :sswitch_78
    const-string v0, "last_refreshed_timestamp_ms"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    iput-wide v0, p1, LX/04IY;->A0F:J

    return-void

    :pswitch_e
    sparse-switch v1, :sswitch_data_d

    return-void

    :sswitch_79
    const-string v0, "direct_event_data"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/0e1L;->A00:LX/0e1L;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/0JtO;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0b:LX/0JtO;

    return-void

    :sswitch_7a
    const-string v0, "group_name"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1P:Ljava/lang/String;

    return-void

    :sswitch_7b
    const-string v0, "block_latex"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/0IUA;->A00:LX/0IUA;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX/0PUO;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0X:LX/0PUO;

    return-void

    :sswitch_7c
    const-string v0, "list_items_author_user_igid"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1i:Ljava/lang/String;

    return-void

    :sswitch_7d
    const-string v0, "header_icon_url_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0g:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    return-void

    :sswitch_7e
    const-string v0, "cta_buttons"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0D:LX/02fa;

    if-ne v1, v0, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_b
    :goto_8
    invoke-virtual {p0}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A09:LX/02fa;

    if-eq v1, v0, :cond_15

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_b

    sget-object v0, LX/07Ku;->A00:LX/07Ku;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v2, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :sswitch_7f
    const-string v0, "max_title_num_of_lines"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    iput v0, p1, LX/04IY;->A08:I

    return-void

    :sswitch_80
    const-string v0, "original_image_width"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0y:Ljava/lang/Integer;

    return-void

    :sswitch_81
    const-string v0, "default_cta_type"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1N:Ljava/lang/String;

    return-void

    :sswitch_82
    const/16 v0, 0xc5

    invoke-static {v0}, LX/0000;->A00(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    invoke-static {p0}, LX/02fm;->A00(LX/07BG;)Lcom/instagram/common/typedurl/SimpleImageUrl;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0Q:Lcom/instagram/common/typedurl/ImageUrl;

    return-void

    :sswitch_83
    const-string v0, "list_items_id"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Z()J

    move-result-wide v0

    iput-wide v0, p1, LX/04IY;->A0G:J

    return-void

    :sswitch_84
    const-string/jumbo v0, "unified_response"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0E:LX/02fa;

    if-ne v1, v0, :cond_0

    sget-object v0, LX/0Jwx;->A00:LX/0Jwx;

    invoke-static {p0, v0}, LX/0Jwx;->A01(LX/07BG;LX/0Jwx;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {}, LX/06d2;->A00()Z

    move-result v0

    if-eqz v0, :cond_c

    new-instance v1, LX/07L9;

    invoke-direct {v1, v2}, LX/07L9;-><init>(Lorg/json/JSONObject;)V

    new-instance v0, LX/0j6A;

    invoke-direct {v0, v1}, LX/0j6A;-><init>(Lcom/facebook/graphql/modelutil/GraphQLData;)V

    :goto_9
    iput-object v0, p1, LX/04IY;->A0O:LX/0MuM;

    return-void

    :cond_c
    new-instance v0, LX/0FR7;

    invoke-direct {v0, v2}, LX/0FR7;-><init>(Lorg/json/JSONObject;)V

    goto :goto_9

    :sswitch_85
    const-string/jumbo v0, "should_refresh"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    iput-boolean v0, p1, LX/04IY;->A2K:Z

    return-void

    :pswitch_f
    sparse-switch v1, :sswitch_data_e

    return-void

    :sswitch_86
    const-string v0, "color_hex"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1K:Ljava/lang/String;

    return-void

    :sswitch_87
    const-string/jumbo v0, "should_mute_audio"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A0z()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0t:Ljava/lang/Boolean;

    return-void

    :sswitch_88
    const-string v0, "placeholder_detail_reason"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A11:Ljava/lang/Integer;

    return-void

    :sswitch_89
    const-string v0, "accessory_playable_url_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0d:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    return-void

    :sswitch_8a
    const-string v0, "original_image_height"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1Y()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p1, LX/04IY;->A0x:Ljava/lang/Integer;

    return-void

    :sswitch_8b
    const-string v0, "preview_url_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, LX/02fk;->A00:LX/02fk;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0k:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    return-void

    :sswitch_8c
    const-string/jumbo v0, "stack_creator_id"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, LX/02fh;->A07(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A1u:Ljava/lang/String;

    return-void

    :sswitch_8d
    const-string v0, "playable_url_info"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0H:LX/02fa;

    if-eq v1, v0, :cond_0

    sget-object v0, Lcom/instagram/model/mediasize/GifUrlImpl__JsonHelper;->A00:Lcom/instagram/model/mediasize/GifUrlImpl__JsonHelper;

    invoke-virtual {v0, p0}, LX/07Ld;->parseFromJsonParser(LX/07BG;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/instagram/model/mediasize/GifUrlImpl;

    if-eqz v0, :cond_0

    iput-object v0, p1, LX/04IY;->A0m:Lcom/instagram/model/mediasize/GifUrlImpl;

    return-void

    :cond_d
    iput-object v2, p1, LX/04IY;->A2F:Ljava/util/List;

    return-void

    :cond_e
    sget-object v1, LX/04Ih;->A03:LX/04Ih;

    :cond_f
    iput-object v1, p1, LX/04IY;->A0U:LX/04Ih;

    return-void

    :cond_10
    iput-object v2, p1, LX/04IY;->A2E:Ljava/util/List;

    return-void

    :cond_11
    iput-object v2, p1, LX/04IY;->A27:Ljava/util/List;

    return-void

    :cond_12
    iput-object v2, p1, LX/04IY;->A23:Ljava/util/List;

    return-void

    :cond_13
    iput-object v2, p1, LX/04IY;->A29:Ljava/util/List;

    return-void

    :cond_14
    iput-object v2, p1, LX/04IY;->A2A:Ljava/util/List;

    return-void

    :cond_15
    iput-object v2, p1, LX/04IY;->A28:Ljava/util/List;

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        -0x75439c3a -> :sswitch_5
        -0x18a7b821 -> :sswitch_4
        0x328b7e7 -> :sswitch_3
        0x3c77be6 -> :sswitch_2
        0x6903bce -> :sswitch_1
        0x36bd9fff -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x5ffb6073 -> :sswitch_c
        -0x5b5b8473 -> :sswitch_b
        0x4cc3db9c -> :sswitch_a
        0x684cdba6 -> :sswitch_9
        0x787c9f9b -> :sswitch_8
        0x787c9f9c -> :sswitch_7
        0x787c9f9d -> :sswitch_6
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        -0x375e98a4 -> :sswitch_15
        -0x80a3888 -> :sswitch_14
        -0x33ecc84 -> :sswitch_13
        0x1c10ef42 -> :sswitch_12
        0x224f2341 -> :sswitch_11
        0x2831eb49 -> :sswitch_10
        0x3cfb8743 -> :sswitch_f
        0x429e577a -> :sswitch_e
        0x7a924f4c -> :sswitch_d
    .end sparse-switch

    :sswitch_data_3
    .sparse-switch
        -0x7ae418ed -> :sswitch_1e
        -0x6fd6bced -> :sswitch_1d
        -0x662c08c4 -> :sswitch_1c
        -0x5dced0d8 -> :sswitch_1b
        -0x582650eb -> :sswitch_1a
        -0x3b04ecf6 -> :sswitch_19
        -0x24acd8fd -> :sswitch_18
        0x5adc3729 -> :sswitch_17
        0x5ebc1733 -> :sswitch_16
    .end sparse-switch

    :sswitch_data_4
    .sparse-switch
        -0x763c4d1c -> :sswitch_2b
        -0x5dc56903 -> :sswitch_2a
        -0x5b74610b -> :sswitch_29
        -0x3b03c511 -> :sswitch_28
        -0x36b79925 -> :sswitch_27
        -0x13bd812f -> :sswitch_26
        0x15074eeb -> :sswitch_25
        0x3c7fe6f0 -> :sswitch_24
        0x4e0e3ac2 -> :sswitch_23
        0x5b9cbafb -> :sswitch_22
        0x5b9cbafc -> :sswitch_21
        0x5b9cbafd -> :sswitch_20
        0x5f7eeeeb -> :sswitch_1f
    .end sparse-switch

    :sswitch_data_5
    .sparse-switch
        -0x69b36d4c -> :sswitch_31
        -0x443dd173 -> :sswitch_30
        -0x3ee37d6d -> :sswitch_2f
        -0x7b6d70 -> :sswitch_2e
        0x23e23eb6 -> :sswitch_2d
        0x686d6691 -> :sswitch_2c
    .end sparse-switch

    :sswitch_data_6
    .sparse-switch
        -0x70a249d5 -> :sswitch_3b
        -0x3fb001e7 -> :sswitch_3a
        -0x2b43b1e8 -> :sswitch_39
        -0x1cdec1e3 -> :sswitch_38
        -0x1cd265cf -> :sswitch_37
        0x3032fe16 -> :sswitch_36
        0x3032fe17 -> :sswitch_35
        0x3032fe18 -> :sswitch_34
        0x5b38761e -> :sswitch_33
        0x7a53560b -> :sswitch_32
    .end sparse-switch

    :sswitch_data_7
    .sparse-switch
        -0x51b3f23a -> :sswitch_44
        -0x4d2a421e -> :sswitch_43
        -0x13dfc607 -> :sswitch_42
        -0xc771a15 -> :sswitch_41
        -0x9c59606 -> :sswitch_40
        0x2eaded -> :sswitch_3f
        0x1d0635c1 -> :sswitch_3e
        0x62ea5dff -> :sswitch_3d
        0x64218dde -> :sswitch_3c
    .end sparse-switch

    :sswitch_data_8
    .sparse-switch
        -0x7fc8b25e -> :sswitch_51
        -0x59d09e49 -> :sswitch_50
        -0x40f78a4f -> :sswitch_4f
        -0x40f78a4e -> :sswitch_4e
        -0x40f78a4d -> :sswitch_4d
        -0x32dd1a6e -> :sswitch_4c
        0x10544da9 -> :sswitch_4b
        0x25da41b4 -> :sswitch_4a
        0x2c07dda8 -> :sswitch_49
        0x40eb3187 -> :sswitch_48
        0x6134b9a9 -> :sswitch_47
        0x6e6645bb -> :sswitch_46
        0x72d549b6 -> :sswitch_45
    .end sparse-switch

    :sswitch_data_9
    .sparse-switch
        -0x54e546c0 -> :sswitch_5d
        -0x13b81a89 -> :sswitch_5c
        -0x11fce2a2 -> :sswitch_5b
        0x23c1194d -> :sswitch_5a
        0x2b01b16c -> :sswitch_59
        0x31596d58 -> :sswitch_58
        0x31596d59 -> :sswitch_57
        0x31596d5a -> :sswitch_56
        0x4ab80d70 -> :sswitch_55
        0x4d44054e -> :sswitch_54
        0x7b3bed4d -> :sswitch_53
        0x7fbd5161 -> :sswitch_52
    .end sparse-switch

    :sswitch_data_a
    .sparse-switch
        -0x79413ec8 -> :sswitch_69
        -0x79413ec7 -> :sswitch_68
        -0x79413ec6 -> :sswitch_67
        -0x74ad42eb -> :sswitch_66
        -0x1db33adb -> :sswitch_65
        -0x1db33ada -> :sswitch_64
        -0x1db33ad9 -> :sswitch_63
        -0x1d94eef1 -> :sswitch_62
        -0x1103becb -> :sswitch_61
        0x19e00514 -> :sswitch_60
        0x78fc8d38 -> :sswitch_5f
        0x7966cd12 -> :sswitch_5e
    .end sparse-switch

    :sswitch_data_b
    .sparse-switch
        -0x790e8304 -> :sswitch_73
        -0x70985f0b -> :sswitch_72
        -0x6deb5f1a -> :sswitch_71
        -0x528e2b14 -> :sswitch_70
        -0x4b6f7703 -> :sswitch_6f
        -0x3f705f22 -> :sswitch_6e
        -0x29a29334 -> :sswitch_6d
        0x3ee580f4 -> :sswitch_6c
        0x413558fc -> :sswitch_6b
        0x4fdaa0f8 -> :sswitch_6a
    .end sparse-switch

    :sswitch_data_c
    .sparse-switch
        -0x46ac7f63 -> :sswitch_78
        -0x3ca77756 -> :sswitch_77
        -0x3ca77755 -> :sswitch_76
        -0x3ca77754 -> :sswitch_75
        -0x3164eb43 -> :sswitch_74
    .end sparse-switch

    :sswitch_data_d
    .sparse-switch
        -0x7a9e13b1 -> :sswitch_85
        -0x5bfdd7b2 -> :sswitch_84
        -0x59363b85 -> :sswitch_83
        -0x4cf14b88 -> :sswitch_82
        -0x36b99bb9 -> :sswitch_81
        -0x2024bf8c -> :sswitch_80
        0x2aef472 -> :sswitch_7f
        0xe98d852 -> :sswitch_7e
        0x2ede0c52 -> :sswitch_7d
        0x44e2f859 -> :sswitch_7c
        0x48bf8c60 -> :sswitch_7b
        0x4c6e744b -> :sswitch_7a
        0x5c122445 -> :sswitch_79
    .end sparse-switch

    :sswitch_data_e
    .sparse-switch
        -0x6f854ff1 -> :sswitch_8d
        -0x5802dfdb -> :sswitch_8c
        0x337415 -> :sswitch_8b
        0x1bdd439 -> :sswitch_8a
        0x10f20822 -> :sswitch_89
        0x1339fc26 -> :sswitch_88
        0x50ae5c3c -> :sswitch_87
        0x7617883f -> :sswitch_86
    .end sparse-switch
.end method


# virtual methods
.method public final bridge synthetic unsafeParseFromJson(LX/07BG;)Ljava/lang/Object;
    .locals 12

    const/4 v0, 0x0

    invoke-static {p1, v0}, LX/01KH;->A0c(Ljava/lang/Object;I)V

    new-instance v2, LX/04IY;

    invoke-direct {v2}, LX/04IY;-><init>()V

    invoke-virtual {p1}, LX/07BG;->A1a()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0E:LX/02fa;

    if-eq v1, v0, :cond_0

    invoke-virtual {p1}, LX/07BG;->A1c()V

    const/4 v0, 0x0

    return-object v0

    :cond_0
    :goto_0
    invoke-virtual {p1}, LX/07BG;->A1K()LX/02fa;

    move-result-object v1

    sget-object v0, LX/02fa;->A0A:LX/02fa;

    if-eq v1, v0, :cond_1

    invoke-static {p1}, LX/02fh;->A08(LX/07BG;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v2, v0}, LX/04IN;->A01(LX/07BG;LX/04IY;Ljava/lang/String;)V

    invoke-virtual {p1}, LX/07BG;->A1c()V

    goto :goto_0

    :cond_1
    iget v1, v2, LX/04IY;->A0A:I

    const/16 v0, 0x17

    if-ne v1, v0, :cond_2

    iget-object v1, v2, LX/04IY;->A0k:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_2

    iget-object v0, v1, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A0B:Ljava/lang/String;

    invoke-static {v0}, LX/04IY;->A00(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v0, v1, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A0B:Ljava/lang/String;

    invoke-static {v8, v0}, LX/01KH;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v7, v1, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A05:Ljava/lang/Long;

    iget-object v4, v1, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A01:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    iget-object v5, v1, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A04:Ljava/lang/Integer;

    iget-object v6, v1, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A03:Ljava/lang/Integer;

    iget-object v9, v1, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A08:Ljava/lang/String;

    iget-object v11, v1, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A0A:Ljava/util/List;

    iget-object v10, v1, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A06:Ljava/lang/String;

    new-instance v3, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    invoke-direct/range {v3 .. v11}, Lcom/instagram/model/mediasize/ExtendedImageUrl;-><init>(Lcom/instagram/model/mediasize/ExtendedImageUrl;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    iput-object v3, v2, LX/04IY;->A0k:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    :cond_2
    iget-wide v5, v2, LX/04IY;->A0N:J

    const-wide/16 v3, 0x0

    cmp-long v0, v5, v3

    if-lez v0, :cond_3

    iget-object v1, v2, LX/04IY;->A0k:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v1, :cond_3

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A06(Ljava/lang/String;)V

    :cond_3
    iget-object v0, v2, LX/04IY;->A0k:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    if-eqz v0, :cond_5

    iget-object v0, v2, LX/04IY;->A0n:Lcom/instagram/model/mediasize/ImageInfoImpl;

    if-eqz v0, :cond_5

    iget-object v0, v0, Lcom/instagram/model/mediasize/ImageInfoImpl;->A06:Ljava/util/List;

    new-instance v5, Ljava/util/ArrayList;

    if-eqz v0, :cond_b

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_1
    invoke-virtual {v5}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/instagram/model/mediasize/ExtendedImageUrl;

    iget-wide v0, v2, LX/04IY;->A0N:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A06(Ljava/lang/String;)V

    iget-object v1, v3, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A0B:Ljava/lang/String;

    iget-object v0, v2, LX/04IY;->A0k:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    invoke-static {v0}, LX/01KH;->A0a(Ljava/lang/Object;)V

    iget-object v0, v0, Lcom/instagram/model/mediasize/ExtendedImageUrl;->A0B:Ljava/lang/String;

    invoke-static {v1, v0}, LX/01KH;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_5
    :goto_2
    iget-object v6, v2, LX/04IY;->A1z:Ljava/lang/String;

    const/16 v7, 0x20

    const/4 v8, 0x1

    if-eqz v6, :cond_d

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v8

    const/4 v4, 0x0

    const/4 v3, 0x0

    :goto_3
    if-gt v4, v5, :cond_c

    move v0, v5

    if-nez v3, :cond_6

    move v0, v4

    :cond_6
    invoke-virtual {v6, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/4 v0, 0x0

    if-gt v1, v7, :cond_7

    const/4 v0, 0x1

    :cond_7
    if-nez v3, :cond_9

    if-nez v0, :cond_8

    const/4 v3, 0x1

    goto :goto_3

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_9
    if-eqz v0, :cond_c

    add-int/lit8 v5, v5, -0x1

    goto :goto_3

    :cond_a
    iget-object v0, v2, LX/04IY;->A0k:Lcom/instagram/model/mediasize/ExtendedImageUrl;

    invoke-static {v0}, LX/01KH;->A0a(Ljava/lang/Object;)V

    invoke-virtual {v5, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    iget-object v1, v2, LX/04IY;->A0n:Lcom/instagram/model/mediasize/ImageInfoImpl;

    invoke-static {v1}, LX/01KH;->A0a(Ljava/lang/Object;)V

    new-instance v0, LX/05Ax;

    invoke-direct {v0, v1}, LX/07sg;-><init>(Lcom/instagram/model/mediasize/ImageInfo;)V

    iput-object v5, v0, LX/07sg;->A06:Ljava/util/List;

    invoke-virtual {v0}, LX/07sg;->A00()Lcom/instagram/model/mediasize/ImageInfoImpl;

    move-result-object v0

    iput-object v0, v2, LX/04IY;->A0n:Lcom/instagram/model/mediasize/ImageInfoImpl;

    goto :goto_2

    :cond_b
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    goto :goto_1

    :cond_c
    add-int/lit8 v0, v5, 0x1

    invoke-virtual {v6, v4, v0}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, LX/04IY;->A1z:Ljava/lang/String;

    :cond_d
    iget-object v6, v2, LX/04IY;->A1J:Ljava/lang/String;

    if-eqz v6, :cond_13

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v8

    const/4 v4, 0x0

    const/4 v3, 0x0

    :goto_4
    if-gt v4, v5, :cond_12

    move v0, v5

    if-nez v3, :cond_e

    move v0, v4

    :cond_e
    invoke-virtual {v6, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/4 v0, 0x0

    if-gt v1, v7, :cond_f

    const/4 v0, 0x1

    :cond_f
    if-nez v3, :cond_11

    if-nez v0, :cond_10

    const/4 v3, 0x1

    goto :goto_4

    :cond_10
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_11
    if-eqz v0, :cond_12

    add-int/lit8 v5, v5, -0x1

    goto :goto_4

    :cond_12
    add-int/lit8 v0, v5, 0x1

    invoke-virtual {v6, v4, v0}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, LX/04IY;->A1J:Ljava/lang/String;

    :cond_13
    iget-object v6, v2, LX/04IY;->A1w:Ljava/lang/String;

    if-eqz v6, :cond_19

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v8

    const/4 v4, 0x0

    const/4 v3, 0x0

    :goto_5
    if-gt v4, v5, :cond_18

    move v0, v5

    if-nez v3, :cond_14

    move v0, v4

    :cond_14
    invoke-virtual {v6, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/4 v0, 0x0

    if-gt v1, v7, :cond_15

    const/4 v0, 0x1

    :cond_15
    if-nez v3, :cond_17

    if-nez v0, :cond_16

    const/4 v3, 0x1

    goto :goto_5

    :cond_16
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_17
    if-eqz v0, :cond_18

    add-int/lit8 v5, v5, -0x1

    goto :goto_5

    :cond_18
    add-int/lit8 v0, v5, 0x1

    invoke-virtual {v6, v4, v0}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, LX/04IY;->A1w:Ljava/lang/String;

    :cond_19
    return-object v2
.end method
