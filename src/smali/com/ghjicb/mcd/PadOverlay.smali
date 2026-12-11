.class final Lcom/ghjicb/mcd/PadOverlay;
.super Landroid/view/View;
.source "PadOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ghjicb/mcd/PadOverlay$Callbacks;,
        Lcom/ghjicb/mcd/PadOverlay$Ctl;
    }
.end annotation


# static fields
.field static final BTN_A:J = 0x1L

.field static final BTN_B:J = 0x2L

.field private static final BTN_DOWN:J = 0x8000L

.field private static final BTN_L:J = 0x40L

.field private static final BTN_LEFT:J = 0x1000L

.field private static final BTN_LS:J = 0x10L

.field private static final BTN_MINUS:J = 0x800L

.field private static final BTN_PLUS:J = 0x400L

.field private static final BTN_R:J = 0x80L

.field private static final BTN_RIGHT:J = 0x4000L

.field private static final BTN_RS:J = 0x20L

.field private static final BTN_UP:J = 0x2000L

.field static final BTN_X:J = 0x4L

.field static final BTN_Y:J = 0x8L

.field private static final BTN_ZL:J = 0x100L

.field private static final BTN_ZR:J = 0x200L

.field private static final CTLS:[[Ljava/lang/Object;

.field static final GAME_CONTROLS:[Ljava/lang/String;

.field static final KIND_BUTTON:I = 0x0

.field static final KIND_DPAD:I = 0x2

.field static final KIND_STICK:I = 0x1

.field private static final STICK_MAX:I = 0x7fff

.field private static final TAG:Ljava/lang/String; = "McdPad"

.field private static final TAP_HOLD_MS:J = 0x96L


# instance fields
.field private bootCover:Z

.field private final boxPaint:Landroid/graphics/Paint;

.field private callbacks:Lcom/ghjicb/mcd/PadOverlay$Callbacks;

.field private final controllerDx:[F

.field private final controllerDy:[F

.field private controllerHat:J

.field private controllerHeld:J

.field private final controls:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ghjicb/mcd/PadOverlay$Ctl;",
            ">;"
        }
    .end annotation
.end field

.field private dragPtr:I

.field private final editBox:Landroid/graphics/RectF;

.field private editMode:Z

.field private grabDx:F

.field private grabDy:F

.field private h:I

.field private held:J

.field private final hidden:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private knob:Landroid/graphics/Bitmap;

.field private layout:Lcom/ghjicb/mcd/PadLayout;

.field private final namePaint:Landroid/graphics/Paint;

.field private onSettings:Ljava/lang/Runnable;

.field private padAlpha:I

.field private final paint:Landroid/graphics/Paint;

.field private final ringPaint:Landroid/graphics/Paint;

.field private selected:Ljava/lang/String;

.field private sfX:F

.field private sfY:F

.field private skinDir:Ljava/lang/String;

.field private final stickDx:[F

.field private final stickDy:[F

.field private stickFloat:Z

.field private final stickPtr:[I

.field private final touches:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field private traceLog:Z

.field private w:I


# direct methods
.method static constructor <clinit>()V
    .registers 28

    const/16 v0, 0xd

    .line 53
    new-array v0, v0, [[Ljava/lang/Object;

    const-wide/16 v1, 0x400

    .line 54
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    const-string v3, "settings"

    const-string v8, "btn_settings.png"

    move-object v6, v5

    move-object v7, v10

    move-object v9, v12

    filled-new-array/range {v3 .. v9}, [Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v0, v1

    const/high16 v2, 0x3f000000    # 0.5f

    .line 55
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const-string v8, "btn_plus.png"

    const-string v3, "plus"

    move-object v5, v2

    filled-new-array/range {v3 .. v9}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const-wide/16 v4, 0x2000

    .line 56
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const v2, 0x3e3020c5    # 0.172f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const v2, 0x3e1fbe77    # 0.156f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const-string v11, "btn_up.png"

    const-string v6, "up"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v0, v4

    const-wide/32 v5, 0x8000

    .line 57
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const v2, 0x3f378d50    # 0.717f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const-string v11, "btn_down.png"

    const-string v6, "down"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v5, 0x3

    aput-object v2, v0, v5

    const-wide/16 v6, 0x0

    .line 58
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    const v2, 0x3e343958    # 0.176f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    const v2, 0x3ecfdf3b    # 0.406f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v19

    const-string v13, "stick_l"

    const-string v18, "stick_ring.png"

    filled-new-array/range {v13 .. v19}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v13, 0x4

    aput-object v2, v0, v13

    const-wide/16 v6, 0x200

    .line 59
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const v2, 0x3f391687    # 0.723f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const v2, 0x3e666666    # 0.225f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const-string v11, "btn_ZR.png"

    const-string v6, "zr"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v14, 0x5

    aput-object v2, v0, v14

    const-wide/16 v6, 0x2

    .line 60
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const v2, 0x3f1a1cac    # 0.602f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const v2, 0x3e395810    # 0.181f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const-string v11, "btn_B.png"

    const-string v6, "b"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v15, 0x6

    aput-object v2, v0, v15

    const-wide/16 v6, 0x8

    .line 61
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const v2, 0x3f0c0831    # 0.547f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const v2, 0x3ea3d70a    # 0.32f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const-string v11, "btn_Y.png"

    const-string v6, "y"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v17, v8

    move-object/from16 v16, v12

    const/16 v18, 0x7

    aput-object v2, v0, v18

    const-wide/16 v6, 0x1

    .line 62
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const v2, 0x3f251eb8    # 0.645f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const v2, 0x3ee5e354    # 0.449f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    const-string v6, "a"

    const-string v11, "btn_A.png"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Object;

    move-result-object v2

    const/16 v19, 0x8

    aput-object v2, v0, v19

    const-wide/16 v6, 0x4

    .line 63
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const v2, 0x3f09374c    # 0.536f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const-string v11, "btn_X.png"

    const-string v6, "x"

    move-object/from16 v12, v16

    move-object/from16 v8, v17

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Object;

    move-result-object v2

    const/16 v16, 0x9

    aput-object v2, v0, v16

    const-wide/16 v6, 0x80

    .line 64
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const v2, 0x3f410625    # 0.754f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const-string v11, "btn_R.png"

    const-string v6, "r"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Object;

    move-result-object v2

    const/16 v6, 0xa

    aput-object v2, v0, v6

    const-wide/16 v7, 0x40

    .line 65
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const v2, 0x3f29fbe7    # 0.664f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const v2, 0x3f3c28f6    # 0.735f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const-string v11, "btn_L.png"

    move v2, v6

    const-string v6, "l"

    filled-new-array/range {v6 .. v12}, [Ljava/lang/Object;

    move-result-object v6

    const/16 v7, 0xb

    aput-object v6, v0, v7

    .line 66
    const-wide/16 v8, 0x1000

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    move-object/16 v21, v8

    const v8, 0x3f5eb852    # 0.87f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v22

    const v8, 0x3f1eb852    # 0.62f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v23

    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const v8, 0x3f800000    # 1.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v26

    const-string v20, "left"

    const-string v25, "btn_left.png"

    filled-new-array/range {v20 .. v26}, [Ljava/lang/Object;

    move-result-object v8

    const/16 v9, 0xc

    aput-object v8, v0, v9

    sput-object v0, Lcom/ghjicb/mcd/PadOverlay;->CTLS:[[Ljava/lang/Object;

    .line 72
    new-array v0, v2, [Ljava/lang/String;

    const-string v2, "up"

    aput-object v2, v0, v1

    const-string v1, "down"

    aput-object v1, v0, v3

    const-string v1, "stick_l"

    aput-object v1, v0, v4

    const-string v1, "zr"

    aput-object v1, v0, v5

    const-string v1, "b"

    aput-object v1, v0, v13

    const-string v1, "y"

    aput-object v1, v0, v14

    const-string v1, "a"

    aput-object v1, v0, v15

    const-string v1, "x"

    aput-object v1, v0, v18

    const-string v1, "r"

    aput-object v1, v0, v19

    const-string v1, "l"

    aput-object v1, v0, v16

    sput-object v0, Lcom/ghjicb/mcd/PadOverlay;->GAME_CONTROLS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 22

    move-object/from16 v1, p0

    .line 328
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->controls:Ljava/util/List;

    .line 115
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->paint:Landroid/graphics/Paint;

    .line 116
    new-instance v0, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->ringPaint:Landroid/graphics/Paint;

    .line 117
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->namePaint:Landroid/graphics/Paint;

    const/16 v0, 0x99

    .line 121
    iput v0, v1, Lcom/ghjicb/mcd/PadOverlay;->padAlpha:I

    const/4 v0, -0x1

    .line 138
    filled-new-array {v0, v0}, [I

    move-result-object v4

    iput-object v4, v1, Lcom/ghjicb/mcd/PadOverlay;->stickPtr:[I

    const/4 v4, 0x2

    .line 139
    new-array v5, v4, [F

    fill-array-data v5, :array_18c

    iput-object v5, v1, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    new-array v5, v4, [F

    fill-array-data v5, :array_194

    iput-object v5, v1, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    new-array v5, v4, [F

    fill-array-data v5, :array_18c

    iput-object v5, v1, Lcom/ghjicb/mcd/PadOverlay;->controllerDx:[F

    new-array v5, v4, [F

    fill-array-data v5, :array_194

    iput-object v5, v1, Lcom/ghjicb/mcd/PadOverlay;->controllerDy:[F

    .line 140
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, v1, Lcom/ghjicb/mcd/PadOverlay;->touches:Ljava/util/List;

    .line 143
    invoke-static {}, Lcom/ghjicb/mcd/PadLayout;->empty()Lcom/ghjicb/mcd/PadLayout;

    move-result-object v5

    iput-object v5, v1, Lcom/ghjicb/mcd/PadOverlay;->layout:Lcom/ghjicb/mcd/PadLayout;

    .line 150
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    iput-object v5, v1, Lcom/ghjicb/mcd/PadOverlay;->hidden:Ljava/util/Set;

    .line 153
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, v1, Lcom/ghjicb/mcd/PadOverlay;->editBox:Landroid/graphics/RectF;

    .line 154
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, v1, Lcom/ghjicb/mcd/PadOverlay;->boxPaint:Landroid/graphics/Paint;

    .line 156
    iput v0, v1, Lcom/ghjicb/mcd/PadOverlay;->dragPtr:I

    .line 433
    const-string v0, "skin"

    iput-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->skinDir:Ljava/lang/String;

    .line 683
    iput-boolean v3, v1, Lcom/ghjicb/mcd/PadOverlay;->traceLog:Z

    .line 329
    sget-object v5, Lcom/ghjicb/mcd/PadOverlay;->CTLS:[[Ljava/lang/Object;

    array-length v6, v5

    const/4 v7, 0x0

    move v8, v7

    :goto_7a
    if-ge v8, v6, :cond_120

    aget-object v9, v5, v8

    const/4 v0, 0x5

    .line 330
    aget-object v0, v9, v0

    move-object v10, v0

    check-cast v10, Ljava/lang/String;

    const/4 v11, 0x0

    .line 332
    :try_start_85
    invoke-virtual {v1}, Lcom/ghjicb/mcd/PadOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "skin/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v12
    :try_end_a4
    .catchall {:try_start_85 .. :try_end_a4} :catchall_bb

    .line 333
    :try_start_a4
    invoke-static {v12}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v11
    :try_end_a8
    .catchall {:try_start_a4 .. :try_end_a8} :catchall_ae

    if-eqz v12, :cond_de

    .line 334
    :try_start_aa
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_ad
    .catchall {:try_start_aa .. :try_end_ad} :catchall_bb

    goto :goto_de

    :catchall_ae
    move-exception v0

    move-object v13, v0

    if-eqz v12, :cond_ba

    .line 332
    :try_start_b2
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_b5
    .catchall {:try_start_b2 .. :try_end_b5} :catchall_b6

    goto :goto_ba

    :catchall_b6
    move-exception v0

    :try_start_b7
    invoke-virtual {v13, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_ba
    :goto_ba
    throw v13
    :try_end_bb
    .catchall {:try_start_b7 .. :try_end_bb} :catchall_bb

    :catchall_bb
    move-exception v0

    .line 335
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "no skin/"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ": "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v12, "McdPad"

    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_de
    :goto_de
    move-object/from16 v17, v11

    .line 337
    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->controls:Ljava/util/List;

    move-object/from16 v19, v10

    new-instance v10, Lcom/ghjicb/mcd/PadOverlay$Ctl;

    aget-object v11, v9, v7

    check-cast v11, Ljava/lang/String;

    aget-object v12, v9, v3

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    aget-object v14, v9, v4

    check-cast v14, Ljava/lang/Number;

    .line 338
    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v14

    aget-object v15, v9, v2

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->floatValue()F

    move-result v15

    const/16 v16, 0x4

    aget-object v16, v9, v16

    check-cast v16, Ljava/lang/Number;

    .line 339
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v16

    const/16 v18, 0x6

    aget-object v9, v9, v18

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v18

    invoke-direct/range {v10 .. v19}, Lcom/ghjicb/mcd/PadOverlay$Ctl;-><init>(Ljava/lang/String;JFFILandroid/graphics/Bitmap;FLjava/lang/String;)V

    .line 337
    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_7a

    .line 341
    :cond_120
    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->ringPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 342
    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/PadOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 343
    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->ringPaint:Landroid/graphics/Paint;

    const v2, -0x90308d

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 344
    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->namePaint:Landroid/graphics/Paint;

    const v2, -0x191916

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 345
    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->namePaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/PadOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v2, v5

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 346
    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->namePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 347
    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->namePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, -0x1000000

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v2, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 348
    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->boxPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 349
    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->boxPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/PadOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 350
    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay;->boxPaint:Landroid/graphics/Paint;

    const v1, -0x6690308d

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    :array_18c
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_194
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method private applyLayout()V
    .registers 7

    .line 180
    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;

    .line 181
    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->layout:Lcom/ghjicb/mcd/PadLayout;

    iget-object v3, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/ghjicb/mcd/PadLayout;->get(Ljava/lang/String;)[F

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_24

    const/4 v4, 0x0

    .line 182
    aget v4, v2, v4

    cmpg-float v5, v4, v3

    if-gez v5, :cond_26

    :cond_24
    iget v4, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->defFx:F

    :cond_26
    iput v4, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->fx:F

    if-eqz v2, :cond_31

    const/4 v4, 0x1

    .line 183
    aget v2, v2, v4

    cmpg-float v4, v2, v3

    if-gez v4, :cond_33

    :cond_31
    iget v2, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->defFy:F

    :cond_33
    iput v2, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->fy:F

    .line 184
    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->layout:Lcom/ghjicb/mcd/PadLayout;

    iget-object v4, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lcom/ghjicb/mcd/PadLayout;->scale(Ljava/lang/String;)F

    move-result v2

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_43

    .line 185
    iget v2, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->defScale:F

    :cond_43
    iput v2, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->scale:F

    .line 186
    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->layout:Lcom/ghjicb/mcd/PadLayout;

    iget-object v3, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/ghjicb/mcd/PadLayout;->skinScale(Ljava/lang/String;)F

    move-result v2

    iput v2, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->skinScale:F

    goto :goto_6

    .line 188
    :cond_50
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    return-void
.end method

.method private baseWidth(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F
    .registers 3

    .line 371
    iget p1, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    .line 372
    iget p0, p0, Lcom/ghjicb/mcd/PadOverlay;->w:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_d

    const p1, 0x3e4ccccd    # 0.2f

    :goto_a
    int-to-float p0, p0

    mul-float/2addr p0, p1

    return p0

    :cond_d
    const p1, 0x3d3851ec    # 0.045f

    goto :goto_a
.end method

.method private static clampAxis(F)F
    .registers 2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_9

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_9
    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_11

    const/high16 p0, -0x40800000    # -1.0f

    :cond_11
    return p0
.end method

.method private ctlWidth(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F
    .registers 2

    .line 376
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PadOverlay;->baseWidth(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result p0

    iget p1, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->scale:F

    mul-float/2addr p0, p1

    return p0
.end method

.method private cx(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F
    .registers 2

    .line 380
    iget p1, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->fx:F

    iget p0, p0, Lcom/ghjicb/mcd/PadOverlay;->w:I

    int-to-float p0, p0

    mul-float/2addr p1, p0

    return p1
.end method

.method private cy(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F
    .registers 2

    .line 384
    iget p1, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->fy:F

    iget p0, p0, Lcom/ghjicb/mcd/PadOverlay;->h:I

    int-to-float p0, p0

    mul-float/2addr p1, p0

    return p1
.end method

.method private draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V
    .registers 10

    if-nez p2, :cond_3

    return-void

    .line 458
    :cond_3
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p5, v0

    .line 459
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p5

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p5

    .line 460
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 461
    invoke-virtual {p1, p6, p3, p4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 462
    new-instance p5, Landroid/graphics/Rect;

    const/high16 p6, 0x40000000    # 2.0f

    div-float/2addr v0, p6

    sub-float v2, p3, v0

    float-to-int v2, v2

    div-float/2addr v1, p6

    sub-float p6, p4, v1

    float-to-int p6, p6

    add-float/2addr p3, v0

    float-to-int p3, p3

    add-float/2addr p4, v1

    float-to-int p4, p4

    invoke-direct {p5, v2, p6, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p0, p0, Lcom/ghjicb/mcd/PadOverlay;->paint:Landroid/graphics/Paint;

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3, p5, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 464
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private editTouch(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 484
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 485
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 486
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    const/4 v3, 0x1

    if-eqz v0, :cond_81

    const/4 v4, 0x5

    if-eq v0, v4, :cond_81

    const/4 v1, 0x2

    const/4 v2, -0x1

    if-ne v0, v1, :cond_75

    const/4 v0, 0x0

    .line 502
    :goto_17
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    if-ge v0, v1, :cond_29

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iget v4, p0, Lcom/ghjicb/mcd/PadOverlay;->dragPtr:I

    if-ne v1, v4, :cond_26

    move v2, v0

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_29
    if-ltz v2, :cond_74

    .line 504
    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->selected:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/PadOverlay;->find(Ljava/lang/String;)Lcom/ghjicb/mcd/PadOverlay$Ctl;

    move-result-object v0

    if-eqz v0, :cond_74

    .line 505
    iget v1, p0, Lcom/ghjicb/mcd/PadOverlay;->w:I

    if-lez v1, :cond_74

    iget v1, p0, Lcom/ghjicb/mcd/PadOverlay;->h:I

    if-lez v1, :cond_74

    .line 506
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iget v4, p0, Lcom/ghjicb/mcd/PadOverlay;->grabDx:F

    sub-float/2addr v1, v4

    iget v4, p0, Lcom/ghjicb/mcd/PadOverlay;->w:I

    int-to-float v4, v4

    div-float/2addr v1, v4

    const v4, 0x3f70a3d7    # 0.94f

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v5, 0x3d75c28f    # 0.06f

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 507
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iget v2, p0, Lcom/ghjicb/mcd/PadOverlay;->grabDy:F

    sub-float/2addr p1, v2

    iget v2, p0, Lcom/ghjicb/mcd/PadOverlay;->h:I

    int-to-float v2, v2

    div-float/2addr p1, v2

    invoke-static {v4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 508
    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->layout:Lcom/ghjicb/mcd/PadLayout;

    iget-object v0, v0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    invoke-virtual {v2, v0, v1, p1}, Lcom/ghjicb/mcd/PadLayout;->put(Ljava/lang/String;FF)V

    .line 509
    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->applyLayout()V

    .line 510
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    :cond_74
    return v3

    :cond_75
    if-eq v0, v3, :cond_7e

    const/4 p1, 0x6

    if-eq v0, p1, :cond_7e

    const/4 p1, 0x3

    if-eq v0, p1, :cond_7e

    return v3

    .line 517
    :cond_7e
    iput v2, p0, Lcom/ghjicb/mcd/PadOverlay;->dragPtr:I

    return v3

    .line 488
    :cond_81
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    .line 489
    invoke-direct {p0, v0, p1}, Lcom/ghjicb/mcd/PadOverlay;->hitIndex(FF)I

    move-result v1

    if-gez v1, :cond_90

    return v3

    .line 491
    :cond_90
    iget-object v4, p0, Lcom/ghjicb/mcd/PadOverlay;->controls:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;

    .line 492
    iget-object v4, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    iput-object v4, p0, Lcom/ghjicb/mcd/PadOverlay;->selected:Ljava/lang/String;

    .line 493
    iput v2, p0, Lcom/ghjicb/mcd/PadOverlay;->dragPtr:I

    .line 494
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PadOverlay;->cx(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v2

    sub-float/2addr v0, v2

    iput v0, p0, Lcom/ghjicb/mcd/PadOverlay;->grabDx:F

    .line 495
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PadOverlay;->cy(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v0

    sub-float/2addr p1, v0

    iput p1, p0, Lcom/ghjicb/mcd/PadOverlay;->grabDy:F

    .line 496
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->callbacks:Lcom/ghjicb/mcd/PadOverlay$Callbacks;

    if-eqz p1, :cond_b7

    iget-object v0, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    iget v1, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    invoke-interface {p1, v0, v1}, Lcom/ghjicb/mcd/PadOverlay$Callbacks;->onSelect(Ljava/lang/String;I)V

    .line 497
    :cond_b7
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    return v3
.end method

.method private find(Ljava/lang/String;)Lcom/ghjicb/mcd/PadOverlay$Ctl;
    .registers 4

    .line 361
    iget-object p0, p0, Lcom/ghjicb/mcd/PadOverlay;->controls:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ghjicb/mcd/PadOverlay$Ctl;

    iget-object v1, v0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-object v0

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method private hiddenNow(Lcom/ghjicb/mcd/PadOverlay$Ctl;)Z
    .registers 5

    .line 240
    iget-boolean v0, p0, Lcom/ghjicb/mcd/PadOverlay;->bootCover:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lcom/ghjicb/mcd/PadOverlay;->editMode:Z

    if-nez v0, :cond_14

    const-string v0, "settings"

    iget-object v2, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    return v1

    .line 241
    :cond_14
    iget-object p0, p0, Lcom/ghjicb/mcd/PadOverlay;->hidden:Ljava/util/Set;

    iget-object p1, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    return v1

    :cond_1f
    const/4 p0, 0x0

    return p0
.end method

.method private hitIndex(FF)I
    .registers 7

    const/4 v0, 0x0

    .line 468
    :goto_1
    iget-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->controls:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_37

    .line 469
    iget-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->controls:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;

    .line 470
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PadOverlay;->hiddenNow(Lcom/ghjicb/mcd/PadOverlay$Ctl;)Z

    move-result v2

    if-nez v2, :cond_34

    .line 471
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PadOverlay;->ctlWidth(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v2

    const v3, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v3

    .line 472
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PadOverlay;->cx(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v3

    sub-float v3, p1, v3

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PadOverlay;->cy(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v1

    sub-float v1, p2, v1

    mul-float/2addr v3, v3

    mul-float/2addr v1, v1

    add-float/2addr v3, v1

    mul-float/2addr v2, v2

    cmpg-float v1, v3, v2

    if-gtz v1, :cond_34

    return v0

    :cond_34
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_37
    const/4 p0, -0x1

    return p0
.end method

.method private inStickZone(FF)Z
    .registers 5

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_1e

    .line 299
    iget v0, p0, Lcom/ghjicb/mcd/PadOverlay;->w:I

    int-to-float v0, v0

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr v0, v1

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_1e

    iget p0, p0, Lcom/ghjicb/mcd/PadOverlay;->h:I

    int-to-float p1, p0

    div-float/2addr p1, v1

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_1e

    int-to-float p0, p0

    cmpg-float p0, p2, p0

    if-gtz p0, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method private isVisualPressed(J)Z
    .registers 9

    iget-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    iget-wide v2, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerHeld:J

    or-long/2addr v0, v2

    iget-wide v2, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerHat:J

    or-long/2addr v0, v2

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_11

    const/4 v0, 0x1

    return v0

    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method static keep(Ljava/lang/String;)Z
    .registers 2

    .line 76
    const-string v0, "settings"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private loadKnob()Landroid/graphics/Bitmap;
    .registers 9

    .line 436
    const-string v0, "/stick_knob.png"

    .line 0
    const-string v1, "skin/"

    const-string v2, "skins/"

    .line 436
    iget-object v3, p0, Lcom/ghjicb/mcd/PadOverlay;->knob:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_b

    return-object v3

    .line 437
    :cond_b
    iget-object v3, p0, Lcom/ghjicb/mcd/PadOverlay;->skinDir:Ljava/lang/String;

    if-eqz v3, :cond_18

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_18

    iget-object v3, p0, Lcom/ghjicb/mcd/PadOverlay;->skinDir:Ljava/lang/String;

    goto :goto_1a

    :cond_18
    const-string v3, "skin"

    .line 438
    :goto_1a
    :try_start_1a
    new-instance v4, Ljava/io/FileInputStream;

    new-instance v5, Ljava/io/File;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_3d
    .catchall {:try_start_1a .. :try_end_3d} :catchall_51

    .line 439
    :try_start_3d
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->knob:Landroid/graphics/Bitmap;
    :try_end_43
    .catchall {:try_start_3d .. :try_end_43} :catchall_47

    .line 440
    :try_start_43
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_51

    goto :goto_51

    :catchall_47
    move-exception v2

    .line 438
    :try_start_48
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    goto :goto_50

    :catchall_4c
    move-exception v4

    :try_start_4d
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_50
    throw v2
    :try_end_51
    .catchall {:try_start_4d .. :try_end_51} :catchall_51

    .line 441
    :catchall_51
    :goto_51
    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->knob:Landroid/graphics/Bitmap;

    if-nez v2, :cond_8a

    .line 442
    :try_start_55
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_72
    .catchall {:try_start_55 .. :try_end_72} :catchall_8a

    .line 443
    :try_start_72
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->knob:Landroid/graphics/Bitmap;
    :try_end_78
    .catchall {:try_start_72 .. :try_end_78} :catchall_7e

    if-eqz v0, :cond_8a

    .line 444
    :try_start_7a
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7d
    .catchall {:try_start_7a .. :try_end_7d} :catchall_8a

    goto :goto_8a

    :catchall_7e
    move-exception v1

    if-eqz v0, :cond_89

    .line 442
    :try_start_81
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_85

    goto :goto_89

    :catchall_85
    move-exception v0

    :try_start_86
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_89
    :goto_89
    throw v1
    :try_end_8a
    .catchall {:try_start_86 .. :try_end_8a} :catchall_8a

    .line 446
    :catchall_8a
    :cond_8a
    :goto_8a
    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->knob:Landroid/graphics/Bitmap;

    if-nez v0, :cond_cd

    .line 447
    :try_start_8e
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "skin/stick_knob.png"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_9c
    .catchall {:try_start_8e .. :try_end_9c} :catchall_b4

    .line 448
    :try_start_9c
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->knob:Landroid/graphics/Bitmap;
    :try_end_a2
    .catchall {:try_start_9c .. :try_end_a2} :catchall_a8

    if-eqz v0, :cond_cd

    .line 449
    :try_start_a4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_a7
    .catchall {:try_start_a4 .. :try_end_a7} :catchall_b4

    goto :goto_cd

    :catchall_a8
    move-exception v1

    if-eqz v0, :cond_b3

    .line 447
    :try_start_ab
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_ae
    .catchall {:try_start_ab .. :try_end_ae} :catchall_af

    goto :goto_b3

    :catchall_af
    move-exception v0

    :try_start_b0
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b3
    :goto_b3
    throw v1
    :try_end_b4
    .catchall {:try_start_b0 .. :try_end_b4} :catchall_b4

    :catchall_b4
    move-exception v0

    .line 450
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "no stick_knob: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "McdPad"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    :cond_cd
    :goto_cd
    iget-object p0, p0, Lcom/ghjicb/mcd/PadOverlay;->knob:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method private push()V
    .registers 13

    .line 662
    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->touches:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 663
    new-array v7, v0, [I

    .line 664
    new-array v8, v0, [F

    .line 665
    new-array v9, v0, [F

    const/4 v1, 0x0

    move v2, v1

    :goto_e
    const/4 v3, 0x1

    if-ge v2, v0, :cond_2d

    .line 667
    iget-object v4, p0, Lcom/ghjicb/mcd/PadOverlay;->touches:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 668
    aget v5, v4, v1

    and-int/lit8 v5, v5, 0xf

    aput v5, v7, v2

    .line 669
    aget v3, v4, v3

    int-to-float v3, v3

    aput v3, v8, v2

    const/4 v3, 0x2

    .line 670
    aget v3, v4, v3

    int-to-float v3, v3

    aput v3, v9, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 672
    :cond_2d
    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerDx:[F

    aget v3, v0, v1

    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    aget v2, v0, v1

    add-float/2addr v3, v2

    invoke-static {v3}, Lcom/ghjicb/mcd/PadOverlay;->clampAxis(F)F

    move-result v3

    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerDy:[F

    aget v4, v0, v1

    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aget v2, v0, v1

    add-float/2addr v4, v2

    invoke-static {v4}, Lcom/ghjicb/mcd/PadOverlay;->clampAxis(F)F

    move-result v4

    neg-float v4, v4

    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerDx:[F

    const/4 v2, 0x1

    aget v5, v0, v2

    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    aget v0, v0, v2

    add-float/2addr v5, v0

    invoke-static {v5}, Lcom/ghjicb/mcd/PadOverlay;->clampAxis(F)F

    move-result v5

    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerDy:[F

    aget v6, v0, v2

    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aget v0, v0, v2

    add-float/2addr v6, v0

    invoke-static {v6}, Lcom/ghjicb/mcd/PadOverlay;->clampAxis(F)F

    move-result v6

    neg-float v6, v6

    const v0, 0x46fffe00    # 32767.0f

    mul-float/2addr v3, v0

    float-to-int v3, v3

    mul-float/2addr v4, v0

    float-to-int v4, v4

    mul-float/2addr v5, v0

    float-to-int v5, v5

    mul-float/2addr v6, v0

    float-to-int v6, v6

    iget-wide v10, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    iget-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerHeld:J

    or-long/2addr v10, v0

    iget-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerHat:J

    or-long/2addr v10, v0

    move-wide v1, v10

    :try_start_78
    invoke-static/range {v1 .. v9}, Lcom/nx/android/game/Native;->padInput(JIIII[I[F[F)V
    :try_end_7b
    .catchall {:try_start_78 .. :try_end_7b} :catchall_7c

    return-void

    :catchall_7c
    move-exception v0

    move-object p0, v0

    .line 677
    const-string v0, "McdPad"

    const-string v1, "padInput threw"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private releaseHidden()V
    .registers 10

    .line 248
    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controls:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move v4, v3

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/ghjicb/mcd/PadOverlay$Ctl;

    .line 249
    invoke-direct {p0, v5}, Lcom/ghjicb/mcd/PadOverlay;->hiddenNow(Lcom/ghjicb/mcd/PadOverlay$Ctl;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 250
    iget v7, v5, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    if-ne v7, v6, :cond_23

    move v4, v6

    goto :goto_a

    .line 251
    :cond_23
    iget v6, v5, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_2c

    const-wide/32 v5, 0xf000

    goto :goto_2e

    .line 252
    :cond_2c
    iget-wide v5, v5, Lcom/ghjicb/mcd/PadOverlay$Ctl;->bit:J

    :goto_2e
    or-long/2addr v1, v5

    goto :goto_a

    :cond_30
    const/4 v0, 0x0

    if-eqz v4, :cond_51

    .line 254
    iget-object v5, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    aget v7, v5, v3

    cmpl-float v7, v7, v0

    if-nez v7, :cond_4f

    iget-object v7, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aget v8, v7, v3

    cmpl-float v8, v8, v0

    if-nez v8, :cond_4f

    aget v5, v5, v6

    cmpl-float v5, v5, v0

    if-nez v5, :cond_4f

    aget v5, v7, v6

    cmpl-float v5, v5, v0

    if-eqz v5, :cond_51

    :cond_4f
    move v5, v6

    goto :goto_52

    :cond_51
    move v5, v3

    :goto_52
    if-eqz v4, :cond_69

    .line 256
    iput-boolean v3, p0, Lcom/ghjicb/mcd/PadOverlay;->stickFloat:Z

    .line 257
    iget-object v4, p0, Lcom/ghjicb/mcd/PadOverlay;->stickPtr:[I

    const/4 v7, -0x1

    aput v7, v4, v6

    aput v7, v4, v3

    .line 258
    iget-object v4, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    iget-object v7, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aput v0, v7, v6

    aput v0, v4, v6

    aput v0, v7, v3

    aput v0, v4, v3

    .line 260
    :cond_69
    iget-wide v3, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    not-long v0, v1

    and-long/2addr v0, v3

    .line 261
    iput-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    cmp-long v0, v0, v3

    if-nez v0, :cond_76

    if-nez v5, :cond_76

    return-void

    .line 262
    :cond_76
    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    return-void
.end method

.method private stickFloatStart(FFI)V
    .registers 5

    const/4 v0, 0x1

    .line 304
    iput-boolean v0, p0, Lcom/ghjicb/mcd/PadOverlay;->stickFloat:Z

    .line 305
    iput p1, p0, Lcom/ghjicb/mcd/PadOverlay;->sfX:F

    .line 306
    iput p2, p0, Lcom/ghjicb/mcd/PadOverlay;->sfY:F

    .line 307
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickPtr:[I

    const/4 p2, 0x0

    aput p3, p1, p2

    .line 308
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    const/4 p3, 0x0

    aput p3, p1, p2

    .line 309
    iget-object p0, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aput p3, p0, p2

    return-void
.end method

.method private stickIndex(Lcom/ghjicb/mcd/PadOverlay$Ctl;)I
    .registers 2

    .line 366
    iget-object p0, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    const-string p1, "stick_r"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private tapPress(J)V
    .registers 5

    .line 651
    iget-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    or-long/2addr v0, p1

    iput-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    .line 652
    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    .line 653
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    .line 654
    new-instance v0, Lcom/ghjicb/mcd/PadOverlay$0;

    invoke-direct {v0, p0, p1, p2}, Lcom/ghjicb/mcd/PadOverlay$0;-><init>(Lcom/ghjicb/mcd/PadOverlay;J)V

    const-wide/16 p1, 0x96

    invoke-virtual {p0, v0, p1, p2}, Lcom/ghjicb/mcd/PadOverlay;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method cancelAll()V
    .registers 7

    const-wide/16 v0, 0x0

    .line 316
    iput-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerHeld:J

    iput-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerHat:J

    .line 317
    iput-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    const/4 v0, 0x0

    .line 318
    iput-boolean v0, p0, Lcom/ghjicb/mcd/PadOverlay;->stickFloat:Z

    .line 319
    iget-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickPtr:[I

    const/4 v2, 0x1

    const/4 v3, -0x1

    aput v3, v1, v2

    aput v3, v1, v0

    .line 320
    iget-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    iget-object v4, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    const/4 v5, 0x0

    aput v5, v4, v2

    aput v5, v1, v2

    aput v5, v4, v0

    aput v5, v1, v0

    iget-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerDx:[F

    aput v5, v1, v0

    aput v5, v1, v2

    iget-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerDy:[F

    aput v5, v1, v0

    aput v5, v1, v2

    .line 321
    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->touches:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 322
    iput v3, p0, Lcom/ghjicb/mcd/PadOverlay;->dragPtr:I

    .line 323
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    .line 324
    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    return-void
.end method

.method clearSelection()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->selected:Ljava/lang/String;

    return-void
.end method

.method currentLayout()Lcom/ghjicb/mcd/PadLayout;
    .registers 1

    .line 175
    iget-object p0, p0, Lcom/ghjicb/mcd/PadOverlay;->layout:Lcom/ghjicb/mcd/PadLayout;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadLayout;->copy()Lcom/ghjicb/mcd/PadLayout;

    move-result-object p0

    return-object p0
.end method

.method editMode()Z
    .registers 1

    .line 201
    iget-boolean p0, p0, Lcom/ghjicb/mcd/PadOverlay;->editMode:Z

    return p0
.end method

.method synthetic lambda$tapPress$0$com-ghjicb-mcd-PadOverlay(J)V
    .registers 5

    .line 655
    iget-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    not-long p1, p1

    and-long/2addr v0, p1

    iput-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    .line 656
    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    .line 657
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 389
    iget v2, v0, Lcom/ghjicb/mcd/PadOverlay;->w:I

    if-eqz v2, :cond_128

    .line 390
    iget-object v2, v0, Lcom/ghjicb/mcd/PadOverlay;->paint:Landroid/graphics/Paint;

    iget v3, v0, Lcom/ghjicb/mcd/PadOverlay;->padAlpha:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 391
    iget-object v2, v0, Lcom/ghjicb/mcd/PadOverlay;->controls:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_15
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v2, :cond_e8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/ghjicb/mcd/PadOverlay$Ctl;

    .line 392
    invoke-direct {v0, v8}, Lcom/ghjicb/mcd/PadOverlay;->hiddenNow(Lcom/ghjicb/mcd/PadOverlay$Ctl;)Z

    move-result v2

    if-eqz v2, :cond_2b

    goto :goto_15

    .line 400
    :cond_2b
    invoke-direct {v0, v8}, Lcom/ghjicb/mcd/PadOverlay;->ctlWidth(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v2

    .line 401
    iget v3, v8, Lcom/ghjicb/mcd/PadOverlay$Ctl;->skinScale:F

    mul-float v5, v2, v3

    .line 402
    invoke-direct {v0, v8}, Lcom/ghjicb/mcd/PadOverlay;->cx(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v9

    invoke-direct {v0, v8}, Lcom/ghjicb/mcd/PadOverlay;->cy(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v10

    .line 403
    iget v2, v8, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    const/4 v11, 0x2

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-ne v2, v11, :cond_8e

    iget-wide v2, v8, Lcom/ghjicb/mcd/PadOverlay$Ctl;->bit:J

    invoke-direct {v0, v2, v3}, Lcom/ghjicb/mcd/PadOverlay;->isVisualPressed(J)Z

    move-result v2

    if-eqz v2, :cond_4e

    const v2, 0x3f6147ae    # 0.88f

    mul-float/2addr v5, v2

    :cond_4e
    move v14, v13

    :goto_4f
    const/4 v2, 0x4

    if-ge v14, v2, :cond_8a

    const/4 v2, -0x1

    const/4 v3, 0x3

    if-ne v14, v11, :cond_58

    move v4, v2

    goto :goto_5d

    :cond_58
    if-ne v14, v3, :cond_5c

    move v4, v12

    goto :goto_5d

    :cond_5c
    move v4, v13

    :goto_5d
    int-to-float v4, v4

    mul-float/2addr v4, v5

    const v6, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v6

    if-eqz v14, :cond_6a

    if-ne v14, v12, :cond_69

    move v2, v12

    goto :goto_6a

    :cond_69
    move v2, v13

    :cond_6a
    :goto_6a
    int-to-float v2, v2

    mul-float/2addr v2, v5

    mul-float/2addr v2, v6

    move v6, v2

    .line 407
    iget-object v2, v8, Lcom/ghjicb/mcd/PadOverlay$Ctl;->pic:Landroid/graphics/Bitmap;

    add-float/2addr v4, v9

    add-float/2addr v6, v10

    if-ne v14, v11, :cond_7b

    const/high16 v3, 0x43870000    # 270.0f

    :goto_76
    move v15, v6

    move v6, v3

    move v3, v4

    move v4, v15

    goto :goto_82

    :cond_7b
    if-ne v14, v3, :cond_80

    const/high16 v3, 0x42b40000    # 90.0f

    goto :goto_76

    :cond_80
    const/4 v3, 0x0

    goto :goto_76

    :goto_82
    invoke-direct/range {v0 .. v6}, Lcom/ghjicb/mcd/PadOverlay;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    goto :goto_4f

    :cond_8a
    :goto_8a
    move-object/from16 v1, p1

    goto/16 :goto_15

    .line 409
    :cond_8e
    iget v1, v8, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    if-ne v1, v12, :cond_ce

    .line 411
    iget-boolean v1, v0, Lcom/ghjicb/mcd/PadOverlay;->stickFloat:Z

    if-eqz v1, :cond_a0

    iget-object v1, v0, Lcom/ghjicb/mcd/PadOverlay;->stickPtr:[I

    aget v1, v1, v13

    if-ltz v1, :cond_a0

    iget v9, v0, Lcom/ghjicb/mcd/PadOverlay;->sfX:F

    iget v10, v0, Lcom/ghjicb/mcd/PadOverlay;->sfY:F

    :cond_a0
    move v3, v9

    move v4, v10

    .line 412
    iget-object v2, v8, Lcom/ghjicb/mcd/PadOverlay$Ctl;->pic:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ghjicb/mcd/PadOverlay;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    .line 413
    invoke-direct {v0}, Lcom/ghjicb/mcd/PadOverlay;->loadKnob()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_cb

    .line 415
    iget-object v1, v0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    aget v1, v1, v13

    mul-float/2addr v1, v5

    const v6, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v6

    add-float/2addr v3, v1

    iget-object v1, v0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aget v1, v1, v13

    mul-float/2addr v1, v5

    mul-float/2addr v1, v6

    add-float/2addr v4, v1

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v1

    const/4 v6, 0x0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ghjicb/mcd/PadOverlay;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    :cond_cb
    move-object/from16 v0, p0

    goto :goto_8a

    .line 418
    :cond_ce
    iget-wide v2, v8, Lcom/ghjicb/mcd/PadOverlay$Ctl;->bit:J

    invoke-direct {v0, v2, v3}, Lcom/ghjicb/mcd/PadOverlay;->isVisualPressed(J)Z

    move-result v2

    if-eqz v2, :cond_da

    const v2, 0x3f6147ae    # 0.88f

    mul-float/2addr v5, v2

    :cond_da
    iget-object v2, v8, Lcom/ghjicb/mcd/PadOverlay$Ctl;->pic:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v9

    move v4, v10

    invoke-direct/range {v0 .. v6}, Lcom/ghjicb/mcd/PadOverlay;->draw(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    goto/16 :goto_15

    .line 421
    :cond_e8
    iget-boolean v2, v0, Lcom/ghjicb/mcd/PadOverlay;->editMode:Z

    if-eqz v2, :cond_128

    iget-object v2, v0, Lcom/ghjicb/mcd/PadOverlay;->selected:Ljava/lang/String;

    if-eqz v2, :cond_128

    .line 422
    invoke-direct {v0, v2}, Lcom/ghjicb/mcd/PadOverlay;->find(Ljava/lang/String;)Lcom/ghjicb/mcd/PadOverlay$Ctl;

    move-result-object v2

    if-eqz v2, :cond_128

    .line 424
    invoke-direct {v0, v2}, Lcom/ghjicb/mcd/PadOverlay;->ctlWidth(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v4

    const v5, 0x3f28f5c3    # 0.66f

    mul-float/2addr v4, v5

    .line 425
    invoke-direct {v0, v2}, Lcom/ghjicb/mcd/PadOverlay;->cx(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v5

    invoke-direct {v0, v2}, Lcom/ghjicb/mcd/PadOverlay;->cy(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v6

    iget-object v7, v0, Lcom/ghjicb/mcd/PadOverlay;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v4, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 426
    iget-object v5, v2, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    invoke-direct {v0, v2}, Lcom/ghjicb/mcd/PadOverlay;->cx(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v6

    iget-object v7, v0, Lcom/ghjicb/mcd/PadOverlay;->namePaint:Landroid/graphics/Paint;

    iget-object v8, v2, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    div-float/2addr v7, v3

    sub-float/2addr v6, v7

    invoke-direct {v0, v2}, Lcom/ghjicb/mcd/PadOverlay;->cy(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v2

    sub-float/2addr v2, v4

    const/high16 v3, 0x40c00000    # 6.0f

    sub-float/2addr v2, v3

    iget-object v0, v0, Lcom/ghjicb/mcd/PadOverlay;->namePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v2, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_128
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 355
    iput p1, p0, Lcom/ghjicb/mcd/PadOverlay;->w:I

    .line 356
    iput p2, p0, Lcom/ghjicb/mcd/PadOverlay;->h:I

    if-nez p3, :cond_9

    if-nez p4, :cond_9

    return-void

    .line 357
    :cond_9
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->cancelAll()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 16

    .line 525
    iget-boolean v0, p0, Lcom/ghjicb/mcd/PadOverlay;->editMode:Z

    if-eqz v0, :cond_9

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PadOverlay;->editTouch(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    .line 529
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_40

    .line 530
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v0, v2

    .line 531
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/ghjicb/mcd/PadOverlay;->hitIndex(FF)I

    move-result v2

    if-gez v2, :cond_40

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    cmpg-float v2, v2, v0

    if-ltz v2, :cond_3f

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lcom/ghjicb/mcd/PadOverlay;->w:I

    int-to-float v3, v3

    sub-float/2addr v3, v0

    cmpl-float v0, v2, v3

    if-lez v0, :cond_40

    :cond_3f
    return v1

    .line 536
    :cond_40
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 537
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    .line 538
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    .line 540
    const-string v4, "stick_l"

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v0, :cond_1ad

    const/4 v8, 0x5

    if-eq v0, v8, :cond_1ad

    if-ne v0, v5, :cond_ec

    move v0, v1

    .line 575
    :goto_59
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    if-ge v0, v2, :cond_e5

    .line 576
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    .line 577
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    move v8, v1

    :goto_6c
    if-ge v8, v5, :cond_c4

    .line 579
    iget-object v9, p0, Lcom/ghjicb/mcd/PadOverlay;->stickPtr:[I

    aget v9, v9, v8

    if-ne v9, v2, :cond_c1

    if-nez v8, :cond_78

    move-object v9, v4

    goto :goto_7a

    .line 580
    :cond_78
    const-string v9, "stick_r"

    :goto_7a
    invoke-direct {p0, v9}, Lcom/ghjicb/mcd/PadOverlay;->find(Ljava/lang/String;)Lcom/ghjicb/mcd/PadOverlay$Ctl;

    move-result-object v9

    if-eqz v9, :cond_c1

    if-nez v8, :cond_88

    .line 582
    iget-boolean v10, p0, Lcom/ghjicb/mcd/PadOverlay;->stickFloat:Z

    if-eqz v10, :cond_88

    move v10, v7

    goto :goto_89

    :cond_88
    move v10, v1

    :goto_89
    if-eqz v10, :cond_90

    .line 583
    iget v10, p0, Lcom/ghjicb/mcd/PadOverlay;->sfX:F

    iget v11, p0, Lcom/ghjicb/mcd/PadOverlay;->sfY:F

    goto :goto_98

    :cond_90
    invoke-direct {p0, v9}, Lcom/ghjicb/mcd/PadOverlay;->cx(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v10

    invoke-direct {p0, v9}, Lcom/ghjicb/mcd/PadOverlay;->cy(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v11

    .line 584
    :goto_98
    invoke-direct {p0, v9}, Lcom/ghjicb/mcd/PadOverlay;->ctlWidth(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v9

    const v12, 0x3e99999a    # 0.3f

    mul-float/2addr v9, v12

    sub-float v10, v3, v10

    div-float/2addr v10, v9

    sub-float v11, v6, v11

    div-float/2addr v11, v9

    mul-float v9, v10, v10

    mul-float v12, v11, v11

    add-float/2addr v9, v12

    float-to-double v12, v9

    .line 586
    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v9, v12

    const/high16 v12, 0x3f800000    # 1.0f

    cmpl-float v12, v9, v12

    if-lez v12, :cond_b9

    div-float/2addr v10, v9

    div-float/2addr v11, v9

    .line 588
    :cond_b9
    iget-object v9, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    aput v10, v9, v8

    .line 589
    iget-object v9, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aput v11, v9, v8

    :cond_c1
    add-int/lit8 v8, v8, 0x1

    goto :goto_6c

    .line 593
    :cond_c4
    iget-object v8, p0, Lcom/ghjicb/mcd/PadOverlay;->touches:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_ca
    :goto_ca
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_e1

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    aget v10, v9, v1

    if-ne v10, v2, :cond_ca

    float-to-int v10, v3

    aput v10, v9, v7

    float-to-int v10, v6

    aput v10, v9, v5

    goto :goto_ca

    :cond_e1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_59

    .line 595
    :cond_e5
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    .line 596
    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    return v7

    :cond_ec
    const/4 v4, 0x3

    const-wide/16 v8, 0x0

    const/4 v10, -0x1

    if-ne v0, v4, :cond_114

    .line 601
    iput-wide v8, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    .line 602
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aput v6, v0, v7

    aput v6, p1, v7

    aput v6, v0, v1

    aput v6, p1, v1

    .line 603
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickPtr:[I

    aput v10, p1, v7

    aput v10, p1, v1

    .line 604
    iput-boolean v1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickFloat:Z

    .line 605
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->touches:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 606
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    .line 607
    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    return v7

    :cond_114
    if-eq v0, v7, :cond_11a

    const/4 v4, 0x6

    if-eq v0, v4, :cond_11a

    return v7

    .line 612
    :cond_11a
    iget-boolean v4, p0, Lcom/ghjicb/mcd/PadOverlay;->stickFloat:Z

    if-eqz v4, :cond_130

    iget-object v4, p0, Lcom/ghjicb/mcd/PadOverlay;->stickPtr:[I

    aget v11, v4, v1

    if-ne v11, v3, :cond_130

    .line 613
    aput v10, v4, v1

    .line 614
    iput-boolean v1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickFloat:Z

    .line 615
    iget-object v4, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    aput v6, v4, v1

    .line 616
    iget-object v4, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aput v6, v4, v1

    .line 618
    :cond_130
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-direct {p0, v4, p1}, Lcom/ghjicb/mcd/PadOverlay;->hitIndex(FF)I

    move-result p1

    if-ltz p1, :cond_172

    .line 620
    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->controls:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;

    .line 621
    iget v2, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    if-ne v2, v7, :cond_15f

    .line 622
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PadOverlay;->stickIndex(Lcom/ghjicb/mcd/PadOverlay$Ctl;)I

    move-result p1

    .line 623
    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->stickPtr:[I

    aget v4, v2, p1

    if-ne v4, v3, :cond_172

    aput v10, v2, p1

    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    aput v6, v2, p1

    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aput v6, v2, p1

    goto :goto_172

    .line 624
    :cond_15f
    iget v2, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    .line 627
    iget-wide v10, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    if-ne v2, v5, :cond_16c

    const-wide/32 v4, -0xf001

    and-long/2addr v10, v4

    .line 625
    iput-wide v10, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    goto :goto_172

    .line 627
    :cond_16c
    iget-wide v4, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->bit:J

    not-long v4, v4

    and-long/2addr v10, v4

    iput-wide v10, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    .line 630
    :cond_172
    :goto_172
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->touches:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v7

    :goto_179
    if-ltz p1, :cond_18f

    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->touches:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    aget v2, v2, v1

    if-ne v2, v3, :cond_18c

    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->touches:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_18c
    add-int/lit8 p1, p1, -0x1

    goto :goto_179

    :cond_18f
    if-ne v0, v7, :cond_1a6

    .line 632
    iput-wide v8, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    .line 633
    iput-boolean v1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickFloat:Z

    .line 634
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aput v6, v0, v7

    aput v6, p1, v7

    aput v6, v0, v1

    aput v6, p1, v1

    .line 635
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->touches:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 637
    :cond_1a6
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    .line 638
    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    return v7

    .line 541
    :cond_1ad
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    .line 542
    invoke-direct {p0, v0, p1}, Lcom/ghjicb/mcd/PadOverlay;->hitIndex(FF)I

    move-result v2

    if-ltz v2, :cond_238

    .line 544
    iget-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->controls:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;

    .line 545
    iget-object v2, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    const-string v4, "settings"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d5

    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->onSettings:Ljava/lang/Runnable;

    if-eqz v2, :cond_1d5

    .line 546
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    return v7

    .line 549
    :cond_1d5
    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->callbacks:Lcom/ghjicb/mcd/PadOverlay$Callbacks;

    if-eqz v2, :cond_1e0

    iget-object v4, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    iget v8, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    invoke-interface {v2, v4, v8}, Lcom/ghjicb/mcd/PadOverlay$Callbacks;->onControlDown(Ljava/lang/String;I)V

    .line 550
    :cond_1e0
    iget v2, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    if-ne v2, v7, :cond_1fc

    .line 551
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PadOverlay;->stickIndex(Lcom/ghjicb/mcd/PadOverlay$Ctl;)I

    move-result v1

    if-nez v1, :cond_1ef

    .line 552
    invoke-direct {p0, v0, p1, v3}, Lcom/ghjicb/mcd/PadOverlay;->stickFloatStart(FFI)V

    goto/16 :goto_25b

    .line 553
    :cond_1ef
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickPtr:[I

    aput v3, p1, v1

    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDx:[F

    aput v6, p1, v1

    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->stickDy:[F

    aput v6, p1, v1

    goto :goto_25b

    .line 554
    :cond_1fc
    iget v2, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->kind:I

    if-ne v2, v5, :cond_230

    .line 555
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PadOverlay;->cx(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v2

    sub-float/2addr v0, v2

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PadOverlay;->cy(Lcom/ghjicb/mcd/PadOverlay$Ctl;)F

    move-result v1

    sub-float/2addr p1, v1

    .line 556
    iget-wide v1, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_222

    cmpl-float p1, v0, v6

    if-lez p1, :cond_21f

    const-wide/16 v3, 0x4000

    goto :goto_22c

    :cond_21f
    const-wide/16 v3, 0x1000

    goto :goto_22c

    :cond_222
    cmpl-float p1, p1, v6

    if-lez p1, :cond_22a

    const-wide/32 v3, 0x8000

    goto :goto_22c

    :cond_22a
    const-wide/16 v3, 0x2000

    :goto_22c
    or-long/2addr v1, v3

    .line 558
    iput-wide v1, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    goto :goto_25b

    .line 560
    :cond_230
    iget-wide v2, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    iget-wide v0, v1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->bit:J

    or-long/2addr v2, v0

    iput-wide v2, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    goto :goto_25b

    .line 562
    :cond_238
    iget-object v2, p0, Lcom/ghjicb/mcd/PadOverlay;->stickPtr:[I

    aget v1, v2, v1

    if-gez v1, :cond_250

    iget-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->hidden:Ljava/util/Set;

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_250

    invoke-direct {p0, v0, p1}, Lcom/ghjicb/mcd/PadOverlay;->inStickZone(FF)Z

    move-result v1

    if-eqz v1, :cond_250

    .line 565
    invoke-direct {p0, v0, p1, v3}, Lcom/ghjicb/mcd/PadOverlay;->stickFloatStart(FFI)V

    goto :goto_25b

    .line 567
    :cond_250
    iget-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->touches:Ljava/util/List;

    float-to-int v0, v0

    float-to-int p1, p1

    filled-new-array {v3, v0, p1}, [I

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 569
    :goto_25b
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    .line 570
    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    return v7
.end method

.method padAlpha()I
    .registers 1

    .line 128
    iget p0, p0, Lcom/ghjicb/mcd/PadOverlay;->padAlpha:I

    return p0
.end method

.method padButtonDown(J)V
    .registers 9

    iget-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    or-long v2, v0, p1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_57

    iput-wide v2, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    const-string v0, "McdPad"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DIAG controller down before push 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    const-string v0, "McdPad"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DIAG controller down 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/ghjicb/mcd/PadOverlay;->traceLog:Z

    if-eqz v0, :cond_56

    const-string v0, "McdPad"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "controller down 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_56
    return-void

    :cond_57
    return-void
.end method

.method padButtonUp(J)V
    .registers 8

    const-string v0, "McdPad"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DIAG controller up enter 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " held=0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_66

    not-long v2, p1

    and-long/2addr v0, v2

    iput-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    const-string v0, "McdPad"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DIAG controller up 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/ghjicb/mcd/PadOverlay;->traceLog:Z

    if-eqz v0, :cond_66

    const-string v0, "McdPad"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "controller up 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_66
    return-void
.end method

.method releaseControllerInputs()V
    .registers 5

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerHeld:J

    iput-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerHat:J

    iput-wide v0, p0, Lcom/ghjicb/mcd/PadOverlay;->held:J

    const/4 v0, 0x0

    const/4 v2, 0x0

    iget-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerDx:[F

    aput v2, v1, v0

    const/4 v3, 0x1

    aput v2, v1, v3

    iget-object v1, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerDy:[F

    aput v2, v1, v0

    aput v2, v1, v3

    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    return-void
.end method

.method scaleOf(Ljava/lang/String;)F
    .registers 2

    .line 287
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PadOverlay;->find(Ljava/lang/String;)Lcom/ghjicb/mcd/PadOverlay$Ctl;

    move-result-object p0

    if-nez p0, :cond_9

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    .line 288
    :cond_9
    iget p0, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->scale:F

    return p0
.end method

.method setBootCover(Z)V
    .registers 3

    .line 237
    iget-boolean v0, p0, Lcom/ghjicb/mcd/PadOverlay;->bootCover:Z

    if-eq v0, p1, :cond_9

    iput-boolean p1, p0, Lcom/ghjicb/mcd/PadOverlay;->bootCover:Z

    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    :cond_9
    return-void
.end method

.method setCallbacks(Lcom/ghjicb/mcd/PadOverlay$Callbacks;)V
    .registers 2

    .line 164
    iput-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->callbacks:Lcom/ghjicb/mcd/PadOverlay$Callbacks;

    return-void
.end method

.method setControllerHat(J)V
    .registers 5

    iput-wide p1, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerHat:J

    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    return-void
.end method

.method setEditMode(Z)V
    .registers 3

    .line 193
    iput-boolean p1, p0, Lcom/ghjicb/mcd/PadOverlay;->editMode:Z

    const/4 v0, 0x0

    .line 194
    iput-object v0, p0, Lcom/ghjicb/mcd/PadOverlay;->selected:Ljava/lang/String;

    const/4 v0, -0x1

    .line 195
    iput v0, p0, Lcom/ghjicb/mcd/PadOverlay;->dragPtr:I

    if-eqz p1, :cond_d

    .line 196
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->cancelAll()V

    .line 197
    :cond_d
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    return-void
.end method

.method setHiddenControls(Ljava/util/Collection;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 219
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-eqz p1, :cond_29

    .line 221
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b
    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_b

    .line 222
    invoke-static {v1}, Lcom/ghjicb/mcd/PadOverlay;->keep(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 223
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/PadOverlay;->find(Ljava/lang/String;)Lcom/ghjicb/mcd/PadOverlay$Ctl;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 226
    :cond_29
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->hidden:Ljava/util/Set;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    return-void

    .line 227
    :cond_32
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->hidden:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 228
    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->hidden:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 229
    iget-boolean p1, p0, Lcom/ghjicb/mcd/PadOverlay;->traceLog:Z

    if-eqz p1, :cond_67

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_49

    const-string p1, "(nothing)"

    goto :goto_4d

    :cond_49
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_4d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[scene] pad hides "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (the gear and + stay)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "McdPad"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :cond_67
    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->releaseHidden()V

    .line 231
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    return-void
.end method

.method setLayout(Lcom/ghjicb/mcd/PadLayout;)V
    .registers 2

    if-nez p1, :cond_7

    .line 169
    invoke-static {}, Lcom/ghjicb/mcd/PadLayout;->empty()Lcom/ghjicb/mcd/PadLayout;

    move-result-object p1

    goto :goto_b

    :cond_7
    invoke-virtual {p1}, Lcom/ghjicb/mcd/PadLayout;->copy()Lcom/ghjicb/mcd/PadLayout;

    move-result-object p1

    :goto_b
    iput-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->layout:Lcom/ghjicb/mcd/PadLayout;

    .line 170
    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->applyLayout()V

    return-void
.end method

.method setOnSettings(Ljava/lang/Runnable;)V
    .registers 2

    .line 160
    iput-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->onSettings:Ljava/lang/Runnable;

    return-void
.end method

.method setPadAlpha(I)V
    .registers 3

    const/16 v0, 0xff

    .line 123
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 124
    iget v0, p0, Lcom/ghjicb/mcd/PadOverlay;->padAlpha:I

    if-ne p1, v0, :cond_10

    return-void

    .line 125
    :cond_10
    iput p1, p0, Lcom/ghjicb/mcd/PadOverlay;->padAlpha:I

    .line 126
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    return-void
.end method

.method setSelectedScale(Ljava/lang/String;F)V
    .registers 5

    if-eqz p1, :cond_8

    .line 278
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PadOverlay;->find(Ljava/lang/String;)Lcom/ghjicb/mcd/PadOverlay$Ctl;

    move-result-object p1

    if-nez p1, :cond_9

    :cond_8
    return-void

    :cond_9
    const/high16 v0, 0x3f000000    # 0.5f

    const/high16 v1, 0x40400000    # 3.0f

    .line 280
    invoke-static {p2, v0, v1}, Lcom/ghjicb/mcd/PadLayout;->clamp(FFF)F

    move-result p2

    iput p2, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->scale:F

    .line 281
    iget-object p2, p0, Lcom/ghjicb/mcd/PadOverlay;->layout:Lcom/ghjicb/mcd/PadLayout;

    iget-object v0, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    iget p1, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->scale:F

    invoke-virtual {p2, v0, p1}, Lcom/ghjicb/mcd/PadLayout;->putScale(Ljava/lang/String;F)V

    .line 282
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    return-void
.end method

.method setSelectedSkinScale(Ljava/lang/String;F)V
    .registers 5

    if-eqz p1, :cond_8

    .line 268
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PadOverlay;->find(Ljava/lang/String;)Lcom/ghjicb/mcd/PadOverlay$Ctl;

    move-result-object p1

    if-nez p1, :cond_9

    :cond_8
    return-void

    :cond_9
    const v0, 0x3dcccccd    # 0.1f

    const/high16 v1, 0x40400000    # 3.0f

    .line 270
    invoke-static {p2, v0, v1}, Lcom/ghjicb/mcd/PadLayout;->clamp(FFF)F

    move-result p2

    iput p2, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->skinScale:F

    .line 271
    iget-object p2, p0, Lcom/ghjicb/mcd/PadOverlay;->layout:Lcom/ghjicb/mcd/PadLayout;

    iget-object v0, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->name:Ljava/lang/String;

    iget p1, p1, Lcom/ghjicb/mcd/PadOverlay$Ctl;->skinScale:F

    invoke-virtual {p2, v0, p1}, Lcom/ghjicb/mcd/PadLayout;->putSkin(Ljava/lang/String;F)V

    .line 272
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PadOverlay;->invalidate()V

    return-void
.end method

.method setStick(FFI)V
    .registers 6

    invoke-static {p1}, Lcom/ghjicb/mcd/PadOverlay;->clampAxis(F)F

    move-result v0

    invoke-static {p2}, Lcom/ghjicb/mcd/PadOverlay;->clampAxis(F)F

    move-result v1

    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerDx:[F

    aput v0, p1, p3

    iget-object p1, p0, Lcom/ghjicb/mcd/PadOverlay;->controllerDy:[F

    aput v1, p1, p3

    invoke-direct {p0}, Lcom/ghjicb/mcd/PadOverlay;->push()V

    return-void
.end method

.method setTraceLog(Z)V
    .registers 2

    .line 206
    iput-boolean p1, p0, Lcom/ghjicb/mcd/PadOverlay;->traceLog:Z

    return-void
.end method

.method skinScaleOf(Ljava/lang/String;)F
    .registers 2

    .line 293
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PadOverlay;->find(Ljava/lang/String;)Lcom/ghjicb/mcd/PadOverlay$Ctl;

    move-result-object p0

    if-nez p0, :cond_9

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    .line 294
    :cond_9
    iget p0, p0, Lcom/ghjicb/mcd/PadOverlay$Ctl;->skinScale:F

    return p0
.end method

.method tapGameButton(J)V
    .registers 3

    .line 647
    invoke-direct {p0, p1, p2}, Lcom/ghjicb/mcd/PadOverlay;->tapPress(J)V

    return-void
.end method

.method traceLog()Z
    .registers 1

    .line 210
    iget-boolean p0, p0, Lcom/ghjicb/mcd/PadOverlay;->traceLog:Z

    return p0
.end method
