.class final Lcom/ghjicb/mcd/ShellSettings;
.super Ljava/lang/Object;
.source "ShellSettings.java"


# static fields
.field private static final BLOCK_BEGIN:Ljava/lang/String; = "# ---- mcd shell settings (written by the app for its in-game panel; this block is rewritten) ----"

.field private static final BLOCK_END:Ljava/lang/String; = "# ---- end mcd shell settings ----"

.field static final FPS_LABELS:[Ljava/lang/String;

.field static final FPS_STEPS:[I

.field private static final K_CONTROLLER_INPUT:Ljava/lang/String; = "controller_input"

.field private static final K_FPS:Ljava/lang/String; = "fps_pin"

.field private static final K_FPS_OVERLAY:Ljava/lang/String; = "fps_overlay"

.field private static final K_OPMODE:Ljava/lang/String; = "opmode"

.field private static final K_PAD_ALPHA:Ljava/lang/String; = "pad_alpha"

.field private static final K_PAD_LAYOUT:Ljava/lang/String; = "pad_layout"

.field private static final K_PAD_SHOWN:Ljava/lang/String; = "pad_shown"

.field private static final K_PLAYER_NAME:Ljava/lang/String; = "player_name"

.field private static final K_RUMBLE:Ljava/lang/String; = "rumble"

.field private static final K_TOUCH_TRACE:Ljava/lang/String; = "touch_trace"

.field private static final PREFS:Ljava/lang/String; = "mcd_shell"

.field private static final TAG:Ljava/lang/String; = "McdSettings"


# instance fields
.field private controllerInput:Z

.field private fpsEffective:I

.field private fpsOverlay:Z

.field private fpsPin:I

.field private opMode:I

.field private padAlpha:I

.field private padLayout:Lcom/ghjicb/mcd/PadLayout;

.field private padShown:Z

.field private playerName:Ljava/lang/String;

.field private final prefs:Landroid/content/SharedPreferences;

.field private rumble:Z

.field private touchTrace:Z

.field private vkDriver:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x3c

    const/16 v1, 0x1e

    const/4 v2, 0x0

    const/16 v3, 0x78

    .line 47
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/ghjicb/mcd/ShellSettings;->FPS_STEPS:[I

    const/4 v0, 0x4

    .line 48
    new-array v0, v0, [Ljava/lang/String;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_17

    const-string v1, "\u81ea\u52a8"

    goto :goto_19

    :cond_17
    const-string v1, "Auto"

    :goto_19
    aput-object v1, v0, v2

    const/4 v1, 0x1

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_23

    const-string v2, "120 \u5b9e\u9a8c"

    goto :goto_25

    :cond_23
    const-string v2, "120 experimental"

    :goto_25
    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "60"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "30"

    aput-object v2, v0, v1

    sput-object v0, Lcom/ghjicb/mcd/ShellSettings;->FPS_LABELS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 59
    iput v0, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsEffective:I

    .line 73
    const-string v0, "mcd_shell"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    .line 74
    const-string v2, "fps_pin"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Lcom/ghjicb/mcd/ShellSettings;->normalizePin(I)I

    move-result v2

    iput v2, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsPin:I

    .line 75
    const-string v2, "opmode"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_26

    move v2, v3

    goto :goto_27

    :cond_26
    move v2, v1

    :goto_27
    iput v2, p0, Lcom/ghjicb/mcd/ShellSettings;->opMode:I

    .line 76
    const-string v2, "fps_overlay"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsOverlay:Z

    .line 77
    const-string v2, "rumble"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/ghjicb/mcd/ShellSettings;->rumble:Z

    .line 80
    const-string v2, "pad_layout"

    const/4 v4, 0x0

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_46

    .line 81
    invoke-static {p1}, Lcom/ghjicb/mcd/ShellSettings;->readBuiltinLayout(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    :cond_46
    invoke-static {v2}, Lcom/ghjicb/mcd/PadLayout;->parse(Ljava/lang/String;)Lcom/ghjicb/mcd/PadLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/ghjicb/mcd/ShellSettings;->padLayout:Lcom/ghjicb/mcd/PadLayout;

    .line 82
    const-string p1, "pad_alpha"

    const/16 v2, 0x99

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/16 v2, 0xff

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/ghjicb/mcd/ShellSettings;->padAlpha:I

    .line 83
    const-string p1, "pad_shown"

    invoke-interface {v0, p1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/ghjicb/mcd/ShellSettings;->padShown:Z

    .line 84
    const-string p1, "controller_input"

    invoke-interface {v0, p1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/ghjicb/mcd/ShellSettings;->controllerInput:Z

    .line 84
    const-string p1, "touch_trace"

    invoke-interface {v0, p1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/ghjicb/mcd/ShellSettings;->touchTrace:Z

    .line 86
    const-string p1, "player_name"

    const-string v2, "player"

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ghjicb/mcd/ShellSettings;->playerName:Ljava/lang/String;

    return-void
.end method

.method private appendPlayerName(Ljava/util/List;)V
    .registers 4

    iget-object v0, p0, Lcom/ghjicb/mcd/ShellSettings;->playerName:Ljava/lang/String;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    :cond_a
    return-void

    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string p0, "DM_NICK="

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private blockRows()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 268
    iget v0, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsPin:I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ghjicb/mcd/HostEnv;->rows(ILjava/lang/String;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/ghjicb/mcd/ShellSettings;->vkDriver:Ljava/lang/String;

    if-eqz v1, :cond_23

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_23

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DM_VK_DRIVER="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_23
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DM_LANG="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/ghjicb/mcd/GameLang;->code()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/ShellSettings;->appendPlayerName(Ljava/util/List;)V

    return-object v0
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 272
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_5
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_2a

    const/high16 p1, 0x10000

    .line 273
    :try_start_c
    new-array p1, p1, [B

    .line 275
    :goto_e
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_19

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_20

    goto :goto_e

    .line 276
    :cond_19
    :try_start_19
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_2a

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_20
    move-exception p1

    .line 272
    :try_start_21
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_25

    goto :goto_29

    :catchall_25
    move-exception p0

    :try_start_26
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_29
    throw p1
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_2a

    :catchall_2a
    move-exception p0

    :try_start_2b
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_2f

    goto :goto_33

    :catchall_2f
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_33
    throw p0
.end method

.method static normalizePin(I)I
    .registers 1

    .line 195
    invoke-static {p0}, Lcom/ghjicb/mcd/HostEnv;->normalizePin(I)I

    move-result p0

    return p0
.end method

.method private static readBuiltinLayout(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 282
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v1, "pad_layout.txt"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_4a

    .line 283
    :try_start_e
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x1000

    .line 284
    new-array v2, v2, [B

    .line 286
    :goto_17
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_22

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_17

    .line 287
    :cond_22
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 288
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_35
    .catchall {:try_start_e .. :try_end_35} :catchall_3e

    if-eqz v2, :cond_38

    move-object v1, v0

    :cond_38
    if-eqz p0, :cond_3d

    .line 289
    :try_start_3a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_4a

    :cond_3d
    return-object v1

    :catchall_3e
    move-exception v1

    if-eqz p0, :cond_49

    .line 282
    :try_start_41
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_45

    goto :goto_49

    :catchall_45
    move-exception p0

    :try_start_46
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_49
    :goto_49
    throw v1
    :try_end_4a
    .catchall {:try_start_46 .. :try_end_4a} :catchall_4a

    :catchall_4a
    move-exception p0

    .line 290
    const-string v1, "McdSettings"

    const-string v2, "no baked-in pad_layout.txt: using the built-in table"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method


# virtual methods
.method controllerInput()Z
    .registers 1

    iget-boolean p0, p0, Lcom/ghjicb/mcd/ShellSettings;->controllerInput:Z

    return p0
.end method

.method describe()Ljava/lang/String;
    .registers 6

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 298
    invoke-virtual {p0}, Lcom/ghjicb/mcd/ShellSettings;->envRows()[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_20

    aget-object v3, p0, v2

    .line 299
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_1a

    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 300
    :cond_1a
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 302
    :cond_20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_30

    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_2d

    const-string p0, "\uff08\u5168\u90e8\u9ed8\u8ba4\uff09"

    goto :goto_2f

    :cond_2d
    const-string p0, " (all default)"

    :goto_2f
    return-object p0

    :cond_30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method envRows()[Ljava/lang/String;
    .registers 3

    .line 204
    iget v0, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsPin:I

    iget-object v1, p0, Lcom/ghjicb/mcd/ShellSettings;->vkDriver:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ghjicb/mcd/HostEnv;->rows(ILjava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/ShellSettings;->appendPlayerName(Ljava/util/List;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method fpsEffective()I
    .registers 1

    .line 160
    iget p0, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsEffective:I

    return p0
.end method

.method fpsEffectiveLabel()Ljava/lang/String;
    .registers 2

    .line 168
    iget p0, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsEffective:I

    if-gez p0, :cond_e

    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_b

    const-string p0, "\u672a\u77e5"

    goto :goto_d

    :cond_b
    const-string p0, "Unknown"

    :goto_d
    return-object p0

    :cond_e
    if-nez p0, :cond_1a

    .line 169
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_17

    const-string p0, "\u81ea\u9002\u5e94\uff0860 \u6863\u5730\u677f\uff09"

    goto :goto_19

    :cond_17
    const-string p0, "Auto (60 tier floor)"

    :goto_19
    return-object p0

    .line 170
    :cond_1a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " fps"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method fpsIndex()I
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 189
    :goto_2
    sget-object v2, Lcom/ghjicb/mcd/ShellSettings;->FPS_STEPS:[I

    array-length v3, v2

    if-ge v1, v3, :cond_11

    aget v2, v2, v1

    iget v3, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsPin:I

    if-ne v2, v3, :cond_e

    return v1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_11
    return v0
.end method

.method fpsOverlay()Z
    .registers 1

    .line 90
    iget-boolean p0, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsOverlay:Z

    return p0
.end method

.method fpsPin()I
    .registers 1

    .line 152
    iget p0, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsPin:I

    return p0
.end method

.method hasFpsChoice()Z
    .registers 2

    .line 174
    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "fps_pin"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method layoutLabel()Ljava/lang/String;
    .registers 3

    .line 145
    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->padLayout:Lcom/ghjicb/mcd/PadLayout;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadLayout;->size()I

    move-result p0

    if-nez p0, :cond_12

    .line 146
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_f

    const-string p0, "\u9ed8\u8ba4\u5e03\u5c40"

    goto :goto_11

    :cond_f
    const-string p0, "Default layout"

    :goto_11
    return-object p0

    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_1b

    const-string v1, "\u5df2\u81ea\u5b9a\u4e49 "

    goto :goto_1d

    :cond_1b
    const-string v1, "Customized "

    :goto_1d
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_2b

    const-string v0, " \u4e2a\u6309\u952e"

    goto :goto_2d

    :cond_2b
    const-string v0, " keys"

    :goto_2d
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method opMode()I
    .registers 1

    .line 156
    iget p0, p0, Lcom/ghjicb/mcd/ShellSettings;->opMode:I

    return p0
.end method

.method padAlpha()I
    .registers 1

    .line 128
    iget p0, p0, Lcom/ghjicb/mcd/ShellSettings;->padAlpha:I

    return p0
.end method

.method padLayout()Lcom/ghjicb/mcd/PadLayout;
    .registers 1

    .line 117
    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->padLayout:Lcom/ghjicb/mcd/PadLayout;

    return-object p0
.end method

.method padShown()Z
    .registers 1

    .line 120
    iget-boolean p0, p0, Lcom/ghjicb/mcd/ShellSettings;->padShown:Z

    return p0
.end method

.method playerName()Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->playerName:Ljava/lang/String;

    return-object p0
.end method

.method rumble()Z
    .registers 1

    .line 99
    iget-boolean p0, p0, Lcom/ghjicb/mcd/ShellSettings;->rumble:Z

    return p0
.end method

.method setControllerInput(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/ghjicb/mcd/ShellSettings;->controllerInput:Z

    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "controller_input"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method setFpsEffective(I)V
    .registers 2

    if-gez p1, :cond_3

    const/4 p1, -0x1

    .line 164
    :cond_3
    iput p1, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsEffective:I

    return-void
.end method

.method setFpsOverlay(Z)V
    .registers 3

    .line 94
    iput-boolean p1, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsOverlay:Z

    .line 95
    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "fps_overlay"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method setFpsPin(I)V
    .registers 3

    .line 178
    invoke-static {p1}, Lcom/ghjicb/mcd/ShellSettings;->normalizePin(I)I

    move-result p1

    iput p1, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsPin:I

    .line 179
    iget-object p1, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "fps_pin"

    iget p0, p0, Lcom/ghjicb/mcd/ShellSettings;->fpsPin:I

    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method setOpMode(I)V
    .registers 3

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    .line 183
    :goto_5
    iput p1, p0, Lcom/ghjicb/mcd/ShellSettings;->opMode:I

    .line 184
    iget-object p1, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "opmode"

    iget p0, p0, Lcom/ghjicb/mcd/ShellSettings;->opMode:I

    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method setPadAlpha(I)V
    .registers 3

    const/16 v0, 0xff

    .line 132
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 133
    iget v0, p0, Lcom/ghjicb/mcd/ShellSettings;->padAlpha:I

    if-ne p1, v0, :cond_10

    return-void

    .line 134
    :cond_10
    iput p1, p0, Lcom/ghjicb/mcd/ShellSettings;->padAlpha:I

    .line 135
    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pad_alpha"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method setPadLayout(Lcom/ghjicb/mcd/PadLayout;)V
    .registers 3

    if-nez p1, :cond_7

    .line 139
    invoke-static {}, Lcom/ghjicb/mcd/PadLayout;->empty()Lcom/ghjicb/mcd/PadLayout;

    move-result-object p1

    goto :goto_b

    :cond_7
    invoke-virtual {p1}, Lcom/ghjicb/mcd/PadLayout;->copy()Lcom/ghjicb/mcd/PadLayout;

    move-result-object p1

    :goto_b
    iput-object p1, p0, Lcom/ghjicb/mcd/ShellSettings;->padLayout:Lcom/ghjicb/mcd/PadLayout;

    .line 140
    iget-object p1, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->padLayout:Lcom/ghjicb/mcd/PadLayout;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadLayout;->encode()Ljava/lang/String;

    move-result-object p0

    const-string v0, "pad_layout"

    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method setPadShown(Z)V
    .registers 3

    .line 123
    iput-boolean p1, p0, Lcom/ghjicb/mcd/ShellSettings;->padShown:Z

    .line 124
    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pad_shown"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method setPlayerName(Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_5

    const-string p1, ""

    goto :goto_28

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\n"

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\r"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-le v0, v1, :cond_28

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_28
    :goto_28
    iput-object p1, p0, Lcom/ghjicb/mcd/ShellSettings;->playerName:Ljava/lang/String;

    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "player_name"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method setRumble(Z)V
    .registers 3

    .line 103
    iput-boolean p1, p0, Lcom/ghjicb/mcd/ShellSettings;->rumble:Z

    .line 104
    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "rumble"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method setTouchTrace(Z)V
    .registers 3

    .line 112
    iput-boolean p1, p0, Lcom/ghjicb/mcd/ShellSettings;->touchTrace:Z

    .line 113
    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "touch_trace"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method setVkDriverPath(Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_8

    .line 209
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_8
    const/4 p1, 0x0

    :cond_9
    iput-object p1, p0, Lcom/ghjicb/mcd/ShellSettings;->vkDriver:Ljava/lang/String;

    return-void
.end method

.method touchTrace()Z
    .registers 1

    .line 108
    iget-boolean p0, p0, Lcom/ghjicb/mcd/ShellSettings;->touchTrace:Z

    return p0
.end method

.method vkDriverPath()Ljava/lang/String;
    .registers 1

    .line 213
    iget-object p0, p0, Lcom/ghjicb/mcd/ShellSettings;->vkDriver:Ljava/lang/String;

    return-object p0
.end method

.method writeEnvFile(Ljava/io/File;)V
    .registers 10

    .line 223
    const-string v0, "McdSettings"

    .line 0
    const-string v1, "env.txt is larger than 1 MiB, leaving it alone: "

    if-eqz p1, :cond_102

    .line 223
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_102

    .line 224
    new-instance v2, Ljava/io/File;

    const-string v3, "env.txt"

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 227
    :try_start_13
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x100000

    cmp-long v3, v3, v5

    if-lez v3, :cond_33

    .line 228
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 231
    :cond_33
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_6c

    .line 232
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v1, v3

    new-array v3, v1, [B

    .line 233
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_49} :catch_eb

    const/4 v5, 0x0

    move v6, v5

    :goto_4b
    if-ge v6, v1, :cond_57

    sub-int v7, v1, v6

    .line 235
    :try_start_4f
    invoke-virtual {v4, v3, v6, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    if-lez v7, :cond_57

    add-int/2addr v6, v7

    goto :goto_4b

    .line 236
    :cond_57
    new-instance v1, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v3, v5, v6, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_5e
    .catchall {:try_start_4f .. :try_end_5e} :catchall_62

    .line 237
    :try_start_5e
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_5e .. :try_end_61} :catch_eb

    goto :goto_6e

    :catchall_62
    move-exception p0

    .line 233
    :try_start_63
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_67

    goto :goto_6b

    :catchall_67
    move-exception p1

    :try_start_68
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6b
    throw p0
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_6c} :catch_eb

    .line 231
    :cond_6c
    const-string v1, ""

    .line 244
    :goto_6e
    invoke-direct {p0}, Lcom/ghjicb/mcd/ShellSettings;->blockRows()Ljava/util/List;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/ghjicb/mcd/EnvFile;->merge(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    .line 247
    :try_start_76
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_8c

    .line 248
    new-instance v1, Ljava/io/File;

    const-string v3, "env.txt.shellbak"

    invoke-direct {v1, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 249
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_8c

    invoke-static {v2, v1}, Lcom/ghjicb/mcd/ShellSettings;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 251
    :cond_8c
    new-instance v1, Ljava/io/File;

    const-string v3, "env.txt.new"

    invoke-direct {v1, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 252
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_98} :catch_d3

    .line 253
    :try_start_98
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/OutputStream;->write([B)V
    :try_end_a1
    .catchall {:try_start_98 .. :try_end_a1} :catchall_c9

    .line 254
    :try_start_a1
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 255
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_102

    .line 256
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_af
    .catch Ljava/io/IOException; {:try_start_a1 .. :try_end_af} :catch_d3

    .line 257
    :try_start_af
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_b8
    .catchall {:try_start_af .. :try_end_b8} :catchall_bf

    .line 258
    :try_start_b8
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 259
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_be
    .catch Ljava/io/IOException; {:try_start_b8 .. :try_end_be} :catch_d3

    return-void

    :catchall_bf
    move-exception p0

    .line 256
    :try_start_c0
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_c3
    .catchall {:try_start_c0 .. :try_end_c3} :catchall_c4

    goto :goto_c8

    :catchall_c4
    move-exception p1

    :try_start_c5
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c8
    throw p0
    :try_end_c9
    .catch Ljava/io/IOException; {:try_start_c5 .. :try_end_c9} :catch_d3

    :catchall_c9
    move-exception p0

    .line 252
    :try_start_ca
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_cd
    .catchall {:try_start_ca .. :try_end_cd} :catchall_ce

    goto :goto_d2

    :catchall_ce
    move-exception p1

    :try_start_cf
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d2
    throw p0
    :try_end_d3
    .catch Ljava/io/IOException; {:try_start_cf .. :try_end_d3} :catch_d3

    :catch_d3
    move-exception p0

    .line 262
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cannot write "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catch_eb
    move-exception p0

    .line 240
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cannot read "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_102
    return-void
.end method
