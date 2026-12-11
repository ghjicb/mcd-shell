.class final Lcom/ghjicb/mcd/SettingsPanel;
.super Landroid/view/View;
.source "SettingsPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ghjicb/mcd/SettingsPanel$Listener;,
        Lcom/ghjicb/mcd/SettingsPanel$Row;,
        Lcom/ghjicb/mcd/SettingsPanel$Chip;
    }
.end annotation


# static fields
.field private static final KIND_CONTROLLER_INPUT:I = 0x11

.field private static final KIND_FPS:I = 0x3

.field private static final KIND_FPS_DISPLAY:I = 0x4

.field private static final KIND_LAYOUT:I = 0x6

.field private static final KIND_OPMODE:I = 0x1

.field private static final KIND_PAD_ALPHA:I = 0x7

.field private static final KIND_PAD_SHOWN:I = 0xd

.field private static final KIND_PLAYER_NAME:I = 0x12

.field private static final KIND_RUMBLE:I = 0x5

.field private static final KIND_SAVE_EXPORT:I = 0xf

.field private static final KIND_SAVE_IMPORT:I = 0x10

.field private static final KIND_TOUCH_TRACE:I = 0xc

.field private static final MAX_ROWS:I = 0x6

.field static final SECTION_CONTROLS:I = 0x1

.field private static final SECTION_LABELS:[Ljava/lang/String;

.field static final SECTION_OTHER:I = 0x2

.field static final SECTION_SCREEN:I = 0x0

.field private static final TAG:Ljava/lang/String; = "McdSettingsPanel"


# instance fields
.field private alphaDragging:Z

.field private final alphaTrack:Landroid/graphics/RectF;

.field private alphaValue:I

.field private final bgPaint:Landroid/graphics/Paint;

.field private final borderPaint:Landroid/graphics/Paint;

.field private final card:Landroid/graphics/RectF;

.field private cardPad:F

.field private final cardPaint:Landroid/graphics/Paint;

.field private final chipPaint:Landroid/graphics/Paint;

.field private final chipText:Landroid/graphics/Paint;

.field private final chipTextOff:Landroid/graphics/Paint;

.field private final chipTextOn:Landroid/graphics/Paint;

.field private final chips:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ghjicb/mcd/SettingsPanel$Chip;",
            ">;"
        }
    .end annotation
.end field

.field private final closeRect:Landroid/graphics/RectF;

.field private dragStartScroll:F

.field private dragStartY:F

.field private footerH:F

.field private final footerRect:Landroid/graphics/RectF;

.field private h:I

.field private final headPaint:Landroid/graphics/Paint;

.field private headerH:F

.field private final listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

.field private maxScroll:F

.field private final notePaint:Landroid/graphics/Paint;

.field private playerNameInput:Landroid/widget/EditText;

.field private rowHeight:F

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ghjicb/mcd/SettingsPanel$Row;",
            ">;"
        }
    .end annotation
.end field

.field private scrollY:F

.field private scrolling:Z

.field private section:I

.field private final settings:Lcom/ghjicb/mcd/ShellSettings;

.field private status:Ljava/lang/String;

.field private final tabRect:[Landroid/graphics/RectF;

.field private tabsH:F

.field private final titlePaint:Landroid/graphics/Paint;

.field private w:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x3

    .line 77
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_b

    const-string v2, "\u753b\u9762"

    goto :goto_d

    :cond_b
    const-string v2, "Display"

    :goto_d
    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_17

    const-string v2, "\u64cd\u63a7"

    goto :goto_19

    :cond_17
    const-string v2, "Controls"

    :goto_19
    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_23

    const-string v2, "\u5176\u4ed6"

    goto :goto_25

    :cond_23
    const-string v2, "Other"

    :goto_25
    aput-object v2, v0, v1

    sput-object v0, Lcom/ghjicb/mcd/SettingsPanel;->SECTION_LABELS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/ghjicb/mcd/ShellSettings;Lcom/ghjicb/mcd/SettingsPanel$Listener;)V
    .registers 8

    .line 142
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 107
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->bgPaint:Landroid/graphics/Paint;

    .line 108
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->cardPaint:Landroid/graphics/Paint;

    .line 109
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->borderPaint:Landroid/graphics/Paint;

    .line 110
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->titlePaint:Landroid/graphics/Paint;

    .line 111
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->headPaint:Landroid/graphics/Paint;

    .line 112
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->notePaint:Landroid/graphics/Paint;

    .line 113
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    .line 114
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    .line 115
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipTextOn:Landroid/graphics/Paint;

    .line 116
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipTextOff:Landroid/graphics/Paint;

    .line 118
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    .line 119
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chips:Ljava/util/List;

    .line 121
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    .line 122
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->closeRect:Landroid/graphics/RectF;

    .line 123
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->footerRect:Landroid/graphics/RectF;

    const/high16 p1, 0x41b00000    # 22.0f

    .line 129
    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    const/high16 p1, 0x42500000    # 52.0f

    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    const/high16 p1, 0x42380000    # 46.0f

    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->footerH:F

    const/high16 p1, 0x42980000    # 76.0f

    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    const/high16 p1, 0x42200000    # 40.0f

    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->tabsH:F

    .line 131
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    const/16 p1, 0x99

    .line 132
    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaValue:I

    const/4 p1, 0x3

    .line 134
    new-array p1, p1, [Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    const/4 v2, 0x0

    aput-object v1, p1, v2

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    aput-object v1, p1, v0

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    const/4 v3, 0x2

    aput-object v1, p1, v3

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->tabRect:[Landroid/graphics/RectF;

    .line 136
    iput v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->section:I

    .line 143
    iput-object p2, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    .line 144
    iput-object p3, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    .line 145
    invoke-virtual {p2}, Lcom/ghjicb/mcd/ShellSettings;->padAlpha()I

    move-result p1

    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaValue:I

    .line 146
    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/SettingsPanel;->setClickable(Z)V

    .line 147
    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/SettingsPanel;->setFocusable(Z)V

    .line 148
    invoke-virtual {p0, v2}, Lcom/ghjicb/mcd/SettingsPanel;->setBackgroundColor(I)V

    .line 149
    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->paintSetup()V

    .line 150
    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->rebuild()V

    return-void
.end method

.method private dp(F)F
    .registers 2

    .line 154
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private drawAlphaSlider(Landroid/graphics/Canvas;F)V
    .registers 10

    .line 432
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 433
    :cond_9
    iget v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaValue:I

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 434
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 435
    iget-object v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    const v3, -0xdcdcd8

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 436
    iget-object v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v4

    invoke-direct {p0, v3}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v5

    iget-object v6, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 437
    new-instance v2, Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v2, v4, v5, v1, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 438
    iget-object v4, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    const v5, -0x90308d

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 439
    invoke-direct {p0, v3}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v4

    invoke-direct {p0, v3}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v3

    iget-object v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 440
    iget-object v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    const v3, -0x121213

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41300000    # 11.0f

    .line 441
    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, p2, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    .line 442
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 443
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    .line 444
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v2

    add-float/2addr v1, v2

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v2

    add-float/2addr p2, v2

    iget-object p0, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, p2, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawWrapped(Landroid/graphics/Canvas;Ljava/lang/String;FFFLandroid/graphics/Paint;FI)V
    .registers 16

    .line 448
    invoke-virtual {p6, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p0

    cmpg-float p0, p0, p5

    if-gtz p0, :cond_c

    .line 449
    invoke-virtual {p1, p2, p3, p4, p6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_c
    const/4 p0, 0x0

    move v2, p0

    .line 453
    :goto_e
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v2, v0, :cond_3d

    if-ge p0, p8, :cond_3d

    move v0, v2

    .line 455
    :goto_17
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_29

    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p6, p2, v2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v3

    cmpg-float v3, v3, p5

    if-gtz v3, :cond_29

    move v0, v1

    goto :goto_17

    :cond_29
    if-ne v0, v2, :cond_2d

    add-int/lit8 v0, v2, 0x1

    :cond_2d
    move v3, v0

    int-to-float v0, p0

    mul-float/2addr v0, p7

    add-float v5, p4, v0

    move-object v0, p1

    move-object v1, p2

    move v4, p3

    move-object v6, p6

    .line 457
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    add-int/lit8 p0, p0, 0x1

    move v2, v3

    goto :goto_e

    :cond_3d
    return-void
.end method

.method private layoutCard()V
    .registers 18

    move-object/from16 v0, p0

    .line 293
    iget-object v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->chips:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 294
    iget v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->w:I

    if-eqz v1, :cond_280

    const/high16 v1, 0x41b00000    # 22.0f

    .line 295
    invoke-direct {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v1

    iput v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    const/high16 v1, 0x42500000    # 52.0f

    .line 296
    invoke-direct {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v1

    iput v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    const/high16 v1, 0x42180000    # 38.0f

    .line 297
    invoke-direct {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v1

    iput v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->tabsH:F

    const/high16 v1, 0x42380000    # 46.0f

    .line 298
    invoke-direct {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v1

    iput v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->footerH:F

    const/high16 v1, 0x42980000    # 76.0f

    .line 299
    invoke-direct {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v1

    iput v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    const/high16 v1, 0x41000000    # 8.0f

    .line 300
    invoke-direct {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v2

    const/high16 v3, 0x41700000    # 15.0f

    invoke-direct {v0, v3}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v3

    .line 301
    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    move v6, v5

    :goto_47
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    if-eqz v7, :cond_7f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/ghjicb/mcd/SettingsPanel$Row;

    .line 302
    iget-object v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->titlePaint:Landroid/graphics/Paint;

    iget-object v11, v7, Lcom/ghjicb/mcd/SettingsPanel$Row;->title:Ljava/lang/String;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v10

    const/high16 v11, 0x41600000    # 14.0f

    invoke-direct {v0, v11}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v11

    add-float/2addr v10, v11

    .line 303
    iget-object v7, v7, Lcom/ghjicb/mcd/SettingsPanel$Row;->opts:[Ljava/lang/String;

    array-length v11, v7

    :goto_68
    if-ge v8, v11, :cond_7a

    aget-object v12, v7, v8

    iget-object v13, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    invoke-virtual {v13, v12}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v12

    mul-float v13, v3, v9

    add-float/2addr v12, v13

    add-float/2addr v12, v2

    add-float/2addr v10, v12

    add-int/lit8 v8, v8, 0x1

    goto :goto_68

    .line 304
    :cond_7a
    invoke-static {v6, v10}, Ljava/lang/Math;->max(FF)F

    move-result v6

    goto :goto_47

    .line 307
    :cond_7f
    sget-object v4, Lcom/ghjicb/mcd/SettingsPanel;->SECTION_LABELS:[Ljava/lang/String;

    array-length v7, v4

    move v11, v5

    move v10, v8

    :goto_84
    const/high16 v12, 0x42a80000    # 84.0f

    if-ge v10, v7, :cond_a0

    aget-object v13, v4, v10

    iget-object v14, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    invoke-virtual {v14, v13}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v13

    mul-float v14, v3, v9

    add-float/2addr v13, v14

    invoke-direct {v0, v12}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v12

    invoke-static {v13, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    add-float/2addr v12, v2

    add-float/2addr v11, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_84

    .line 308
    :cond_a0
    invoke-static {v6, v11}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 309
    iget v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->w:I

    int-to-float v7, v6

    const v10, 0x3f70a3d7    # 0.94f

    mul-float/2addr v7, v10

    int-to-float v6, v6

    const v10, 0x3f3d70a4    # 0.74f

    mul-float/2addr v6, v10

    iget v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    mul-float/2addr v10, v9

    add-float/2addr v4, v10

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v7, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 312
    iget v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->h:I

    int-to-float v6, v6

    const v7, 0x3f666666    # 0.9f

    mul-float/2addr v6, v7

    iget v7, v0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    iget v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->tabsH:F

    add-float/2addr v7, v10

    iget v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    const/high16 v11, 0x40a00000    # 5.0f

    mul-float/2addr v10, v11

    add-float/2addr v7, v10

    iget v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->footerH:F

    add-float/2addr v7, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 313
    iget-object v7, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    add-float/2addr v7, v10

    iget v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->tabsH:F

    add-float/2addr v7, v10

    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v0, v10}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v11

    add-float/2addr v7, v11

    .line 314
    iget-object v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    add-float/2addr v11, v6

    iget v13, v0, Lcom/ghjicb/mcd/SettingsPanel;->footerH:F

    sub-float/2addr v11, v13

    .line 315
    iget v13, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    iget-object v14, v0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v13, v14

    sub-float/2addr v11, v7

    invoke-static {v5, v11}, Ljava/lang/Math;->max(FF)F

    move-result v7

    sub-float/2addr v13, v7

    invoke-static {v5, v13}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->section:I

    const/4 v10, 0x2

    if-ne v11, v10, :cond_10e

    const/high16 v11, 0x41e00000    # 28.0f

    invoke-direct {v0, v11}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v11

    add-float/2addr v5, v11

    :cond_10e
    iput v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->maxScroll:F

    .line 316
    iget v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->w:I

    int-to-float v5, v5

    sub-float/2addr v5, v4

    div-float/2addr v5, v9

    .line 317
    iget v7, v0, Lcom/ghjicb/mcd/SettingsPanel;->h:I

    int-to-float v7, v7

    sub-float/2addr v7, v6

    div-float/2addr v7, v9

    .line 318
    iget-object v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    add-float/2addr v4, v5

    add-float/2addr v6, v7

    invoke-virtual {v11, v5, v7, v4, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 319
    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->closeRect:Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    iget v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    sub-float/2addr v5, v6

    const/high16 v6, 0x42680000    # 58.0f

    invoke-direct {v0, v6}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v6

    sub-float/2addr v5, v6

    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    iget v7, v0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    const v11, 0x3e6147ae    # 0.22f

    mul-float/2addr v7, v11

    add-float/2addr v6, v7

    iget-object v7, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    iget v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    sub-float/2addr v7, v11

    iget-object v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    iget v13, v0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    const v14, 0x3f47ae14    # 0.78f

    mul-float/2addr v13, v14

    add-float/2addr v11, v13

    invoke-virtual {v4, v5, v6, v7, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 321
    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->footerRect:Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    add-float/2addr v5, v6

    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    iget v7, v0, Lcom/ghjicb/mcd/SettingsPanel;->footerH:F

    sub-float/2addr v6, v7

    iget-object v7, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    iget v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    sub-float/2addr v7, v11

    iget-object v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v10}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v13

    sub-float/2addr v11, v13

    invoke-virtual {v4, v5, v6, v7, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 323
    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    add-float/2addr v4, v5

    .line 324
    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    add-float/2addr v5, v6

    invoke-direct {v0, v9}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    move v6, v8

    .line 325
    :goto_188
    sget-object v7, Lcom/ghjicb/mcd/SettingsPanel;->SECTION_LABELS:[Ljava/lang/String;

    array-length v11, v7

    if-ge v6, v11, :cond_1b5

    .line 326
    iget-object v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    aget-object v7, v7, v6

    invoke-virtual {v11, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    mul-float v11, v3, v9

    add-float/2addr v7, v11

    invoke-direct {v0, v12}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v11

    invoke-static {v7, v11}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 327
    iget-object v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->tabRect:[Landroid/graphics/RectF;

    aget-object v11, v11, v6

    add-float v13, v4, v7

    const/high16 v14, 0x41e00000    # 28.0f

    invoke-direct {v0, v14}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v14

    add-float/2addr v14, v5

    invoke-virtual {v11, v4, v5, v13, v14}, Landroid/graphics/RectF;->set(FFFF)V

    add-float/2addr v7, v2

    add-float/2addr v4, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_188

    .line 331
    :cond_1b5
    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    add-float/2addr v4, v5

    iget v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->tabsH:F

    add-float/2addr v4, v5

    invoke-direct {v0, v10}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    move v5, v8

    .line 333
    :goto_1c5
    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v8, v6, :cond_279

    .line 334
    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ghjicb/mcd/SettingsPanel$Row;

    .line 335
    iget v7, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    const v10, 0x3ecccccd    # 0.4f

    mul-float/2addr v7, v10

    add-float/2addr v7, v4

    .line 336
    iget v10, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->kind:I

    const/4 v11, 0x7

    const/4 v12, 0x1

    if-ne v10, v11, :cond_224

    .line 337
    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->titlePaint:Landroid/graphics/Paint;

    iget-object v6, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->title:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    const/high16 v6, 0x41900000    # 18.0f

    invoke-direct {v0, v6}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    const/high16 v6, 0x41300000    # 11.0f

    .line 338
    invoke-direct {v0, v6}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v6

    .line 339
    iget-object v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget-object v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->left:F

    iget v13, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    add-float/2addr v11, v13

    add-float/2addr v11, v5

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v0, v5}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v13

    sub-float v13, v7, v13

    iget-object v14, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->right:F

    iget v15, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    sub-float/2addr v14, v15

    mul-float/2addr v6, v9

    sub-float/2addr v14, v6

    .line 340
    invoke-direct {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v6

    sub-float/2addr v14, v6

    invoke-direct {v0, v5}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v5

    add-float/2addr v7, v5

    .line 339
    invoke-virtual {v10, v11, v13, v14, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 342
    iget v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    add-float/2addr v4, v5

    move v5, v12

    goto :goto_271

    .line 345
    :cond_224
    iget-object v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->right:F

    iget v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    sub-float/2addr v10, v11

    .line 346
    iget-object v11, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->opts:[Ljava/lang/String;

    array-length v11, v11

    sub-int/2addr v11, v12

    :goto_22f
    if-ltz v11, :cond_26e

    .line 347
    iget-object v12, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    iget-object v13, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->opts:[Ljava/lang/String;

    aget-object v13, v13, v11

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v12

    mul-float v13, v3, v9

    add-float/2addr v12, v13

    .line 348
    new-instance v13, Lcom/ghjicb/mcd/SettingsPanel$Chip;

    const/4 v14, 0x0

    invoke-direct {v13, v14}, Lcom/ghjicb/mcd/SettingsPanel$Chip;-><init>(Lcom/ghjicb/mcd/SettingsPanel-IA;)V

    .line 349
    iput v8, v13, Lcom/ghjicb/mcd/SettingsPanel$Chip;->row:I

    .line 350
    iput v11, v13, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    .line 351
    iget-object v14, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->enabled:[Z

    aget-boolean v14, v14, v11

    iput-boolean v14, v13, Lcom/ghjicb/mcd/SettingsPanel$Chip;->enabled:Z

    .line 352
    iget-object v14, v13, Lcom/ghjicb/mcd/SettingsPanel$Chip;->rect:Landroid/graphics/RectF;

    sub-float v15, v10, v12

    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v16

    sub-float v9, v7, v16

    invoke-direct {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v1

    add-float/2addr v1, v7

    invoke-virtual {v14, v15, v9, v10, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 353
    iget-object v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->chips:Ljava/util/List;

    invoke-interface {v1, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-float/2addr v12, v2

    sub-float/2addr v10, v12

    add-int/lit8 v11, v11, -0x1

    const/high16 v9, 0x40000000    # 2.0f

    goto :goto_22f

    .line 356
    :cond_26e
    iget v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    add-float/2addr v4, v1

    :goto_271
    add-int/lit8 v8, v8, 0x1

    const/high16 v1, 0x41000000    # 8.0f

    const/high16 v9, 0x40000000    # 2.0f

    goto/16 :goto_1c5

    :cond_279
    if-nez v5, :cond_280

    .line 358
    iget-object v0, v0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    :cond_280
    return-void
.end method

.method private paintSetup()V
    .registers 5

    .line 158
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 159
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->bgPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x4c000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 160
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->cardPaint:Landroid/graphics/Paint;

    const v2, -0xfe5e5e2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 161
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->borderPaint:Landroid/graphics/Paint;

    const v2, -0xc3c3ba

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 162
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->borderPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 163
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->borderPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 165
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->headPaint:Landroid/graphics/Paint;

    const v2, -0xd0d0b

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 166
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->headPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x41b00000    # 22.0f

    mul-float/2addr v3, v0

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 167
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->headPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 169
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->titlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 170
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->titlePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 172
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->notePaint:Landroid/graphics/Paint;

    const v2, -0x65655c

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 173
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->notePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 174
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->notePaint:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 176
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 177
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    const v2, -0x191916

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 178
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipTextOn:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 179
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipTextOn:Landroid/graphics/Paint;

    const v2, -0xefdbf1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 180
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipTextOn:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 181
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipTextOff:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 182
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipTextOff:Landroid/graphics/Paint;

    const v1, -0xa1a19a

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 183
    iget-object p0, p0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private rebuild()V
    .registers 3

    .line 187
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 188
    iget v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->section:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->rebuildControls()V

    goto :goto_18

    :cond_e
    const/4 v1, 0x2

    if-ne v0, v1, :cond_15

    .line 189
    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->rebuildOther()V

    goto :goto_18

    .line 190
    :cond_15
    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->rebuildScreen()V

    :goto_18
    const/4 v0, 0x0

    .line 191
    iput-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->status:Ljava/lang/String;

    .line 192
    iget v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->w:I

    if-lez v0, :cond_23

    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->layoutCard()V

    return-void

    .line 193
    :cond_23
    iget-object p0, p0, Lcom/ghjicb/mcd/SettingsPanel;->chips:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private rebuildControls()V
    .registers 14

    .line 212
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    const/4 v8, 0x2

    new-array v4, v8, [Ljava/lang/String;

    const/4 v9, 0x0

    sget-boolean v10, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v10, :cond_f

    const-string v10, "\u5173"

    goto :goto_11

    :cond_f
    const-string v10, "Off"

    :goto_11
    aput-object v10, v4, v9

    const/4 v11, 0x1

    sget-boolean v12, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v12, :cond_1b

    const-string v12, "\u5f00"

    goto :goto_1d

    :cond_1b
    const-string v12, "On"

    :goto_1d
    aput-object v12, v4, v11

    new-array v5, v8, [Z

    fill-array-data v5, :array_13c

    .line 215
    iget-object v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v2}, Lcom/ghjicb/mcd/ShellSettings;->fpsOverlay()Z

    move-result v6

    sget-boolean v7, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v7, :cond_31

    const-string v7, "\u53f3\u4e0a\u89d2\u53e0\u52a0\u5e27\u7387\uff1b\u6570\u636e\u6765\u81ea perfSample\uff0c\u6bcf 0.5 \u79d2\u5237\u65b0\uff0c\u4e0d\u6321\u6309\u952e"

    goto :goto_33

    :cond_31
    const-string v7, "FPS overlay at the top-right; data from perfSample, refreshed every 0.5 s, does not block keys"

    :goto_33
    const/4 v2, 0x4

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_3b

    const-string v3, "\u663e\u793a FPS"

    goto :goto_3d

    :cond_3b
    const-string v3, "Show FPS"

    :goto_3d
    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    .line 212
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    new-array v4, v11, [Ljava/lang/String;

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_50

    const-string v2, "\u8c03\u6574\u2026"

    goto :goto_52

    :cond_50
    const-string v2, "Adjust\u2026"

    :goto_52
    aput-object v2, v4, v9

    new-array v5, v11, [Z

    aput-boolean v11, v5, v9

    iget-object v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    .line 221
    invoke-virtual {v2}, Lcom/ghjicb/mcd/ShellSettings;->layoutLabel()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    sget-boolean v6, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v6, :cond_67

    const-string v6, "\u8fdb\u5165\u7f16\u8f91\uff1a\u62d6\u52a8\u6309\u952e\u6539\u4f4d\u7f6e\uff0c\u62d6\u7a97\u53e3\u53ef\u79fb\u5f00\uff1b"

    goto :goto_69

    :cond_67
    const-string v6, "Edit mode: drag a key to move it, drag the window to move it aside;"

    :goto_69
    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v2, 0x6

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_7c

    const-string v3, "\u6309\u952e\u5e03\u5c40"

    goto :goto_7e

    :cond_7c
    const-string v3, "Key layout"

    :goto_7e
    const/4 v6, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    .line 217
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 222
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    new-array v4, v8, [Ljava/lang/String;

    aput-object v10, v4, v9

    aput-object v12, v4, v11

    new-array v5, v8, [Z

    fill-array-data v5, :array_142

    .line 225
    iget-object v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v2}, Lcom/ghjicb/mcd/ShellSettings;->rumble()Z

    move-result v6

    sget-boolean v7, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v7, :cond_a1

    const-string v7, "\u6309\u4e0b\u6309\u952e\u77ed\u9707 15 ms\uff1b\u5de6\u6447\u6746\u4e0d\u89e6\u53d1"

    goto :goto_a3

    :cond_a1
    const-string v7, "Short 15 ms vibration on key press; the left stick does not trigger"

    :goto_a3
    const/4 v2, 0x5

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_ab

    const-string v3, "\u6309\u952e\u9707\u52a8"

    goto :goto_ad

    :cond_ab
    const-string v3, "Key vibration"

    :goto_ad
    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    .line 222
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    new-array v4, v8, [Ljava/lang/String;

    aput-object v10, v4, v9

    aput-object v12, v4, v11

    new-array v5, v8, [Z

    fill-array-data v5, :array_148

    .line 230
    iget-object v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v2}, Lcom/ghjicb/mcd/ShellSettings;->padShown()Z

    move-result v2

    move v6, v2

    sget-boolean v7, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v7, :cond_d0

    const-string v7, "\u5173\u95ed\u540e\u5c4f\u5e55\u865a\u62df\u6309\u952e\u548c + \u4e00\u8d77\u9690\u85cf\uff1b\u8fde\u63a5\u5b9e\u4f53\u624b\u67c4\u65f6\u53ef\u6309 ZR \u6253\u5f00\u8bbe\u7f6e"

    goto :goto_d2

    :cond_d0
    const-string v7, "When off, on-screen touch keys and + are hidden together; with a physical controller connected, press ZR to open settings"

    :goto_d2
    const/16 v2, 0xd

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_db

    const-string v3, "\u865a\u62df\u89e6\u5c4f\u6309\u952e"

    goto :goto_dd

    :cond_db
    const-string v3, "On-screen touch keys"

    :goto_dd
    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    .line 227
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    new-array v4, v8, [Ljava/lang/String;

    aput-object v10, v4, v9

    aput-object v12, v4, v11

    new-array v5, v8, [Z

    fill-array-data v5, :array_14e

    iget-object v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v2}, Lcom/ghjicb/mcd/ShellSettings;->controllerInput()Z

    move-result v6

    sget-boolean v7, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v7, :cond_ff

    const-string v7, "\u5173\u95ed\u540e\u62e6\u622a\u5b9e\u4f53\u624b\u67c4\u6309\u952e\u4e0e\u6447\u6746\uff1b\u865a\u62df\u89e6\u5c4f\u6309\u952e\u3001\u8fd4\u56de\u952e\u548c\u97f3\u91cf\u952e\u4e0d\u53d7\u5f71\u54cd"

    goto :goto_101

    :cond_ff
    const-string v7, "When off, physical controller buttons and sticks are blocked; on-screen touch keys, Back and volume keys are unaffected"

    :goto_101
    const/16 v2, 0x11

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_10a

    const-string v3, "\u5b9e\u4f53\u624b\u67c4"

    goto :goto_10c

    :cond_10a
    const-string v3, "Physical controller"

    :goto_10c
    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 232
    iget-object p0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v0, Lcom/ghjicb/mcd/SettingsPanel$Row;

    new-array v3, v11, [Ljava/lang/String;

    const-string v1, ""

    aput-object v1, v3, v9

    new-array v4, v11, [Z

    aput-boolean v11, v4, v9

    const/4 v5, 0x0

    sget-boolean v6, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v6, :cond_128

    const-string v6, "\u62d6\u52a8\u6ed1\u5757\u8c03\u8282\u5168\u5c40\u6309\u952e\u900f\u660e\u5ea6\uff1b0% \u5b8c\u5168\u770b\u4e0d\u89c1\uff0c\u4f46\u6309\u4f4d\u7f6e\u4ecd\u6709\u6548"

    goto :goto_12a

    :cond_128
    const-string v6, "Drag the slider to set global key opacity; at 0% they are invisible but still work by position"

    :goto_12a
    const/4 v1, 0x7

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_132

    const-string v2, "\u6309\u952e\u4e0d\u900f\u660e\u5ea6"

    goto :goto_134

    :cond_132
    const-string v2, "Key opacity"

    :goto_134
    invoke-direct/range {v0 .. v6}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    nop

    :array_13c
    .array-data 1
        0x1t
        0x1t
    .end array-data

    nop

    :array_142
    .array-data 1
        0x1t
        0x1t
    .end array-data

    nop

    :array_148
    .array-data 1
        0x1t
        0x1t
    .end array-data

    nop

    :array_14e
    .array-data 1
        0x1t
        0x1t
    .end array-data
.end method

.method private rebuildOther()V
    .registers 11

    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    const/4 v8, 0x1

    new-array v4, v8, [Ljava/lang/String;

    const/4 v9, 0x0

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_f

    const-string v2, "\u9009\u62e9\u2026"

    goto :goto_11

    :cond_f
    const-string v2, "Select\u2026"

    :goto_11
    aput-object v2, v4, v9

    new-array v5, v8, [Z

    aput-boolean v8, v5, v9

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_1e

    const-string v3, "\u81ea\u5b9a\u4e49\u9a71\u52a8"

    goto :goto_20

    :cond_1e
    const-string v3, "Custom driver"

    :goto_20
    sget-boolean v7, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v7, :cond_27

    const-string v7, "\u9009\u62e9\u7cfb\u7edf / \u5185\u7f6e / \u7528\u6237\u5bfc\u5165\u7684 Vulkan \u9a71\u52a8\uff1b\u6362\u9a71\u52a8\u9700\u91cd\u5f00\u6e38\u620f\u751f\u6548"

    goto :goto_29

    :cond_27
    const-string v7, "Choose the system / built-in / user-imported Vulkan driver; switching takes effect after a restart"

    :goto_29
    const/16 v2, 0x13

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    const/4 v8, 0x1

    new-array v4, v8, [Ljava/lang/String;

    const/4 v9, 0x0

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_3f

    const-string v2, "\u5bfc\u51fa"

    goto :goto_41

    :cond_3f
    const-string v2, "Export"

    :goto_41
    aput-object v2, v4, v9

    new-array v5, v8, [Z

    aput-boolean v8, v5, v9

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_4e

    const-string v3, "\u4e00\u952e\u5bfc\u51fa\u65e5\u5fd7"

    goto :goto_50

    :cond_4e
    const-string v3, "Export logs"

    :goto_50
    sget-boolean v7, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v7, :cond_57

    const-string v7, "\u628a shell.log / log.txt / env.txt \u5bfc\u51fa\u5230 Download"

    goto :goto_59

    :cond_57
    const-string v7, "Export shell.log / log.txt / env.txt into Download"

    :goto_59
    const/16 v2, 0x14

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v0}, Lcom/ghjicb/mcd/ShellSettings;->playerName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_79

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_77

    const-string v2, "\u672a\u8bbe\u7f6e"

    goto :goto_79

    :cond_77
    const-string v2, "Not set"

    :cond_79
    :goto_79
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    const/4 v8, 0x1

    new-array v4, v8, [Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v2, v4, v9

    new-array v5, v8, [Z

    aput-boolean v8, v5, v9

    const/4 v6, 0x0

    sget-boolean v7, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v7, :cond_8f

    const-string v7, "\u4fdd\u5b58\u5230 env.txt \u7684 DM_NICK\uff0c\u91cd\u65b0\u5f00\u59cb\u6e38\u620f\u540e\u5237\u65b0"

    goto :goto_91

    :cond_8f
    const-string v7, "Saved to DM_NICK in env.txt, refreshed after restarting the game"

    :goto_91
    const/16 v2, 0x12

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_9a

    const-string v3, "\u73a9\u5bb6\u540d\u79f0"

    goto :goto_9c

    :cond_9a
    const-string v3, "Player name"

    :goto_9c
    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    const/4 v8, 0x1

    new-array v4, v8, [Ljava/lang/String;

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_b0

    const-string v2, "\u5bfc\u51fa"

    goto :goto_b2

    :cond_b0
    const-string v2, "Export"

    :goto_b2
    const/4 v9, 0x0

    aput-object v2, v4, v9

    new-array v5, v8, [Z

    aput-boolean v8, v5, v9

    const/4 v6, 0x0

    sget-boolean v7, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v7, :cond_c1

    const-string v7, "\u628a files/save \u538b\u6210\u4e00\u4e2a zip \u653e\u8fdb\u300c\u4e0b\u8f7d\u300d\uff1b\u6587\u4ef6\u540d\u5e26\u65f6\u95f4\u6233"

    goto :goto_c3

    :cond_c1
    const-string v7, "Compresses files/save into a zip in \"Downloads\"; the file name carries a timestamp"

    :goto_c3
    const/16 v2, 0xf

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_cc

    const-string v3, "\u5bfc\u51fa\u5b58\u6863"

    goto :goto_ce

    :cond_cc
    const-string v3, "Export save"

    :goto_ce
    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    new-array v4, v8, [Ljava/lang/String;

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_e1

    const-string v2, "\u5bfc\u5165"

    goto :goto_e3

    :cond_e1
    const-string v2, "Import"

    :goto_e3
    aput-object v2, v4, v9

    new-array v5, v8, [Z

    aput-boolean v8, v5, v9

    sget-boolean v7, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v7, :cond_f0

    const-string v7, "\u4ece\u300c\u4e0b\u8f7d\u300d\u91cc\u53d6\u6700\u65b0\u7684 MCD-\u5b58\u6863-*.zip \u89e3\u56de files/save\uff1b\u540c\u540d\u6587\u4ef6\u4f1a\u88ab\u8986\u76d6"

    goto :goto_f2

    :cond_f0
    const-string v7, "Takes the latest MCD-\u5b58\u6863-*.zip from \"Downloads\" and extracts it back to files/save; files with the same name are overwritten"

    :goto_f2
    const/16 v2, 0x10

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_fb

    const-string v3, "\u5bfc\u5165\u5b58\u6863"

    goto :goto_fd

    :cond_fb
    const-string v3, "Import save"

    :goto_fd
    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 251
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    const/4 v2, 0x2

    new-array v4, v2, [Ljava/lang/String;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_111

    const-string v3, "\u5173"

    goto :goto_113

    :cond_111
    const-string v3, "Off"

    :goto_113
    aput-object v3, v4, v9

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_11c

    const-string v3, "\u5f00"

    goto :goto_11e

    :cond_11c
    const-string v3, "On"

    :goto_11e
    aput-object v3, v4, v8

    new-array v5, v2, [Z

    fill-array-data v5, :array_146

    .line 254
    iget-object p0, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/ShellSettings;->touchTrace()Z

    move-result v6

    sget-boolean v7, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v7, :cond_132

    const-string v7, "\u5728 logcat \u6253 [scene]/[touch] \u73b0\u573a\u884c\uff08\u6ed1\u52a8\u65f6\u624d\u6709\uff09\uff1b\u6447\u6746\u6216\u6309\u952e\u53d1\u75af\u65f6\u6253\u5f00\u6765\u5b9a\u4f4d"

    goto :goto_134

    :cond_132
    const-string v7, "Prints [scene]/[touch] trace lines to logcat (only while swiping); turn on to debug a runaway stick or key"

    :goto_134
    const/16 v2, 0xc

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_13d

    const-string v3, "\u8bca\u65ad\u65e5\u5fd7"

    goto :goto_13f

    :cond_13d
    const-string v3, "Diagnostic log"

    :goto_13f
    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    .line 251
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :array_146
    .array-data 1
        0x1t
        0x1t
    .end array-data
.end method

.method private rebuildScreen()V
    .registers 9

    .line 198
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    const/4 v2, 0x2

    new-array v4, v2, [Ljava/lang/String;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_e

    const-string v3, "\u5e95\u5ea7 1080p"

    goto :goto_10

    :cond_e
    const-string v3, "Docked 1080p"

    :goto_10
    const/4 v5, 0x0

    aput-object v3, v4, v5

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_1a

    const-string v3, "\u638c\u673a 720p"

    goto :goto_1c

    :cond_1a
    const-string v3, "Handheld 720p"

    :goto_1c
    const/4 v6, 0x1

    aput-object v3, v4, v6

    new-array v2, v2, [Z

    fill-array-data v2, :array_94

    .line 201
    iget-object v3, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v3}, Lcom/ghjicb/mcd/ShellSettings;->opMode()I

    move-result v3

    if-ne v3, v6, :cond_2d

    move v6, v5

    :cond_2d
    sget-boolean v7, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v7, :cond_34

    const-string v7, "\u5e95\u5ea7 1080p / \u638c\u673a 720p\uff1b\u753b\u9762\u5c3a\u5bf8\u6ca1\u53d8\u5c31\u91cd\u5f00\u6e38\u620f"

    goto :goto_36

    :cond_34
    const-string v7, "Docked 1080p / handheld 720p; if the picture size does not change, restart the game"

    :goto_36
    move-object v5, v2

    const/4 v2, 0x1

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_3f

    const-string v3, "\u5206\u8fa8\u7387"

    goto :goto_41

    :cond_3f
    const-string v3, "Resolution"

    :goto_41
    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    .line 198
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 203
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    new-instance v1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    sget-object v4, Lcom/ghjicb/mcd/ShellSettings;->FPS_LABELS:[Ljava/lang/String;

    const/4 v2, 0x4

    new-array v5, v2, [Z

    fill-array-data v5, :array_9a

    iget-object v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    .line 206
    invoke-virtual {v2}, Lcom/ghjicb/mcd/ShellSettings;->fpsIndex()I

    move-result v6

    iget-object p0, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    .line 207
    invoke-virtual {p0}, Lcom/ghjicb/mcd/ShellSettings;->fpsEffectiveLabel()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_68

    const-string v3, "host \u751f\u6548\uff1a"

    goto :goto_6a

    :cond_68
    const-string v3, "host active: "

    :goto_6a
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_78

    const-string v2, "\uff1b120 \u5b9e\u9a8c\u6863\u9700\u91cd\u5f00\u6e38\u620f"

    goto :goto_7a

    :cond_78
    const-string v2, "; the 120 experimental tier needs a game restart"

    :goto_7a
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v2, 0x3

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_8a

    const-string v3, "\u5e27\u7387"

    goto :goto_8c

    :cond_8a
    const-string v3, "Frame rate"

    :goto_8c
    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/SettingsPanel$Row;-><init>(ILjava/lang/String;[Ljava/lang/String;[ZILjava/lang/String;)V

    .line 203
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    nop

    :array_94
    .array-data 1
        0x1t
        0x1t
    .end array-data

    nop

    :array_9a
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method private showPlayerNameDialog()V
    .registers 7

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_10

    const-string v1, "\u73a9\u5bb6\u540d\u79f0"

    goto :goto_12

    :cond_10
    const-string v1, "Player name"

    :goto_12
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v1, Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_29

    const-string v3, "\u672a\u8bbe\u7f6e"

    goto :goto_2b

    :cond_29
    const-string v3, "Not set"

    :goto_2b
    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/16 v4, 0x10

    invoke-direct {v3, v4}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    new-array v4, v2, [Landroid/text/InputFilter;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    iget-object v3, p0, Lcom/ghjicb/mcd/SettingsPanel;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v3}, Lcom/ghjicb/mcd/ShellSettings;->playerName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1}, Landroid/widget/EditText;->selectAll()V

    iput-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->playerNameInput:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_55

    const-string v3, "\u4fdd\u5b58"

    goto :goto_57

    :cond_55
    const-string v3, "Save"

    :goto_57
    invoke-virtual {v0, v3, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_61

    const-string v3, "\u53d6\u6d88"

    goto :goto_63

    :cond_61
    const-string v3, "Cancel"

    :goto_63
    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method close()V
    .registers 2

    const/16 v0, 0x8

    .line 275
    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/SettingsPanel;->setVisibility(I)V

    const/4 v0, 0x0

    .line 276
    iput-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->status:Ljava/lang/String;

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->playerNameInput:Landroid/widget/EditText;

    if-nez p1, :cond_5

    return-void

    :cond_5
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    invoke-interface {p2, p1}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onPlayerName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->rebuild()V

    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->status:Ljava/lang/String;

    iget p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->w:I

    if-lez p1, :cond_1f

    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->layoutCard()V

    :cond_1f
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 22

    move-object/from16 v0, p0

    .line 363
    iget v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->w:I

    if-nez v1, :cond_7

    return-void

    :cond_7
    int-to-float v4, v1

    .line 364
    iget v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->h:I

    int-to-float v5, v1

    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->bgPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 365
    iget v7, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    const/high16 v2, 0x41800000    # 16.0f

    .line 366
    invoke-direct {v0, v2}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v2

    .line 367
    iget-object v3, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 368
    iget-object v3, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 370
    sget-object v2, Lcom/ghjicb/mcd/SettingsPanel;->SECTION_LABELS:[Ljava/lang/String;

    iget v3, v0, Lcom/ghjicb/mcd/SettingsPanel;->section:I

    aget-object v2, v2, v3

    iget-object v3, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v7

    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    const v6, 0x3f2e147b    # 0.68f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->headPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/4 v2, 0x0

    .line 371
    :goto_46
    sget-object v3, Lcom/ghjicb/mcd/SettingsPanel;->SECTION_LABELS:[Ljava/lang/String;

    array-length v4, v3

    const v10, -0xd1d1ca

    const/high16 v12, 0x40a00000    # 5.0f

    const/high16 v13, 0x40000000    # 2.0f

    const/high16 v14, 0x41100000    # 9.0f

    if-ge v2, v4, :cond_a4

    .line 372
    iget v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->section:I

    if-ne v2, v4, :cond_5a

    const/4 v11, 0x1

    goto :goto_5b

    :cond_5a
    const/4 v11, 0x0

    .line 373
    :goto_5b
    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    if-eqz v11, :cond_63

    const v9, -0x90308d

    goto :goto_64

    :cond_63
    move v9, v10

    :goto_64
    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 374
    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->tabRect:[Landroid/graphics/RectF;

    aget-object v4, v4, v2

    invoke-direct {v0, v14}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v5

    invoke-direct {v0, v14}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v6

    iget-object v9, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v6, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz v11, :cond_7d

    .line 375
    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipTextOn:Landroid/graphics/Paint;

    goto :goto_7f

    :cond_7d
    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    .line 376
    :goto_7f
    aget-object v5, v3, v2

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    .line 377
    aget-object v3, v3, v2

    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->tabRect:[Landroid/graphics/RectF;

    aget-object v6, v6, v2

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    div-float/2addr v5, v13

    sub-float/2addr v6, v5

    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->tabRect:[Landroid/graphics/RectF;

    aget-object v5, v5, v2

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-direct {v0, v12}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v9

    add-float/2addr v5, v9

    invoke-virtual {v1, v3, v6, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_46

    .line 379
    :cond_a4
    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 380
    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->closeRect:Landroid/graphics/RectF;

    invoke-direct {v0, v14}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v3

    invoke-direct {v0, v14}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v4

    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 381
    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_c1

    const-string v3, "\u5173\u95ed"

    goto :goto_c3

    :cond_c1
    const-string v3, "Close"

    :goto_c3
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 382
    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->closeRect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    div-float/2addr v2, v13

    sub-float/2addr v4, v2

    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->closeRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-direct {v0, v12}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v5

    add-float/2addr v2, v5

    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 384
    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->borderPaint:Landroid/graphics/Paint;

    const v3, 0x33ffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 385
    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v7

    iget-object v3, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    add-float/2addr v3, v4

    const/high16 v15, 0x40800000    # 4.0f

    invoke-direct {v0, v15}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v7

    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    add-float/2addr v5, v6

    invoke-direct {v0, v15}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v6

    sub-float/2addr v5, v6

    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 386
    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->borderPaint:Landroid/graphics/Paint;

    const v3, -0xc3c3ba

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 388
    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->headerH:F

    add-float/2addr v2, v4

    iget v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->tabsH:F

    add-float/2addr v2, v4

    invoke-direct {v0, v15}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v4

    add-float/2addr v2, v4

    .line 389
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 390
    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    invoke-direct {v0, v15}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v15}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v15

    sub-float/2addr v6, v15

    iget-object v15, v0, Lcom/ghjicb/mcd/SettingsPanel;->footerRect:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->top:F

    invoke-virtual {v1, v5, v2, v6, v15}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 391
    iget v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->scrollY:F

    neg-float v5, v5

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v5}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v5, 0x0

    .line 393
    :goto_14c
    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_24f

    .line 394
    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ghjicb/mcd/SettingsPanel$Row;

    .line 395
    iget v15, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    const v16, 0x3ecccccd    # 0.4f

    mul-float v15, v15, v16

    add-float/2addr v15, v2

    .line 396
    iget-object v3, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->title:Ljava/lang/String;

    iget-object v8, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    add-float/2addr v8, v7

    invoke-direct {v0, v12}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v17

    add-float v9, v15, v17

    iget-object v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->titlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 398
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 399
    iget-object v3, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v7

    iget v8, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    const v9, 0x3f19999a    # 0.6f

    mul-float/2addr v8, v9

    add-float/2addr v8, v2

    iget-object v9, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    sub-float/2addr v9, v7

    iget v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    const v18, 0x3f7d70a4    # 0.99f

    mul-float v10, v10, v18

    add-float/2addr v10, v2

    invoke-virtual {v1, v3, v8, v9, v10}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 400
    iget-object v3, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->note:Ljava/lang/String;

    iget-object v8, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    add-float/2addr v8, v7

    iget v9, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    const v10, 0x3f5c28f6    # 0.86f

    mul-float/2addr v9, v10

    add-float/2addr v9, v2

    iget-object v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->notePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v9, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 401
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 403
    iget v3, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->kind:I

    const/4 v8, 0x7

    if-ne v3, v8, :cond_1ba

    .line 404
    invoke-direct {v0, v1, v15}, Lcom/ghjicb/mcd/SettingsPanel;->drawAlphaSlider(Landroid/graphics/Canvas;F)V

    .line 405
    iget v3, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    add-float/2addr v2, v3

    move/from16 v19, v13

    goto/16 :goto_249

    .line 408
    :cond_1ba
    iget-object v3, v0, Lcom/ghjicb/mcd/SettingsPanel;->chips:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1c0
    :goto_1c0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_244

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;

    .line 409
    iget v9, v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;->row:I

    if-ne v9, v5, :cond_1c0

    iget v9, v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    if-ltz v9, :cond_1c0

    iget v9, v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    iget-object v10, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->opts:[Ljava/lang/String;

    array-length v10, v10

    if-ge v9, v10, :cond_1c0

    .line 410
    iget v9, v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    iget v10, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->current:I

    if-ne v9, v10, :cond_1e3

    const/4 v9, 0x1

    goto :goto_1e4

    :cond_1e3
    const/4 v9, 0x0

    .line 411
    :goto_1e4
    iget-object v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    iget-boolean v15, v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;->enabled:Z

    if-nez v15, :cond_1ee

    const v15, -0xdcdcd8

    goto :goto_1f7

    :cond_1ee
    if-eqz v9, :cond_1f4

    const v15, -0x90308d

    goto :goto_1f7

    :cond_1f4
    const v15, -0xd1d1ca

    :goto_1f7
    invoke-virtual {v10, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 412
    iget-object v10, v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;->rect:Landroid/graphics/RectF;

    invoke-direct {v0, v14}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v15

    invoke-direct {v0, v14}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v11

    move/from16 v19, v13

    iget-object v13, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v15, v11, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 413
    iget-boolean v10, v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;->enabled:Z

    if-nez v10, :cond_212

    iget-object v9, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipTextOff:Landroid/graphics/Paint;

    goto :goto_219

    :cond_212
    if-eqz v9, :cond_217

    iget-object v9, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipTextOn:Landroid/graphics/Paint;

    goto :goto_219

    :cond_217
    iget-object v9, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    .line 414
    :goto_219
    iget-object v10, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->opts:[Ljava/lang/String;

    iget v11, v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    aget-object v10, v10, v11

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v10

    .line 415
    iget-object v11, v6, Lcom/ghjicb/mcd/SettingsPanel$Row;->opts:[Ljava/lang/String;

    iget v13, v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    aget-object v11, v11, v13

    iget-object v13, v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;->rect:Landroid/graphics/RectF;

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    div-float v10, v10, v19

    sub-float/2addr v13, v10

    iget-object v8, v8, Lcom/ghjicb/mcd/SettingsPanel$Chip;->rect:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    invoke-direct {v0, v12}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v10

    add-float/2addr v8, v10

    invoke-virtual {v1, v11, v13, v8, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move/from16 v13, v19

    goto/16 :goto_1c0

    :cond_244
    move/from16 v19, v13

    .line 417
    iget v3, v0, Lcom/ghjicb/mcd/SettingsPanel;->rowHeight:F

    add-float/2addr v2, v3

    :goto_249
    add-int/lit8 v5, v5, 0x1

    move/from16 v13, v19

    goto/16 :goto_14c

    :cond_24f
    move/from16 v19, v13

    iget v8, v0, Lcom/ghjicb/mcd/SettingsPanel;->section:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_272

    sget-boolean v8, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v8, :cond_25d

    const-string v8, "\u514d\u8d39\u8d44\u6e90,\u5012\u5356\u8005\u53f8\u51e4"

    goto :goto_25f

    :cond_25d
    const-string v8, "Free resources, reseller\'s mother is dead"

    :goto_25f
    iget-object v9, v0, Lcom/ghjicb/mcd/SettingsPanel;->notePaint:Landroid/graphics/Paint;

    iget-object v10, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    iget v11, v0, Lcom/ghjicb/mcd/SettingsPanel;->cardPad:F

    add-float/2addr v10, v11

    const/high16 v11, 0x41900000    # 18.0f

    invoke-direct {v0, v11}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v11

    add-float/2addr v11, v2

    invoke-virtual {v1, v8, v10, v11, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 420
    :cond_272
    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 421
    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->borderPaint:Landroid/graphics/Paint;

    const v3, 0x26ffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 422
    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v7

    iget-object v3, v0, Lcom/ghjicb/mcd/SettingsPanel;->footerRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v7

    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->footerRect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel;->borderPaint:Landroid/graphics/Paint;

    const v8, -0xc3c3ba

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 423
    iget-object v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 424
    iget-object v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->status:Ljava/lang/String;

    if-eqz v1, :cond_2a3

    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->chipText:Landroid/graphics/Paint;

    goto :goto_2a5

    :cond_2a3
    iget-object v2, v0, Lcom/ghjicb/mcd/SettingsPanel;->notePaint:Landroid/graphics/Paint;

    :goto_2a5
    move-object v6, v2

    if-nez v1, :cond_2b1

    .line 426
    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_2af

    const-string v1, "\u6539\u52a8\u5df2\u4fdd\u5b58\uff1b\u6807 120 \u5b9e\u9a8c / \u5206\u8fa8\u7387 \u7684\u9879\u76ee\u53ef\u80fd\u8981\u91cd\u5f00\u6e38\u620f\u3002"

    goto :goto_2b1

    :cond_2af
    const-string v1, "Changes saved; items marked 120 experimental / resolution may need a game restart."

    :cond_2b1
    :goto_2b1
    move-object v2, v1

    .line 427
    iget-object v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    add-float v3, v1, v7

    iget-object v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->footerRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {v0, v4}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v4

    add-float/2addr v4, v1

    iget-object v1, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget-object v5, v0, Lcom/ghjicb/mcd/SettingsPanel;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v5

    mul-float v7, v7, v19

    sub-float v5, v1, v7

    const/high16 v1, 0x41700000    # 15.0f

    .line 428
    invoke-direct {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v7

    const/4 v8, 0x2

    move-object/from16 v1, p1

    .line 427
    invoke-direct/range {v0 .. v8}, Lcom/ghjicb/mcd/SettingsPanel;->drawWrapped(Landroid/graphics/Canvas;Ljava/lang/String;FFFLandroid/graphics/Paint;FI)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 287
    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->w:I

    .line 288
    iput p2, p0, Lcom/ghjicb/mcd/SettingsPanel;->h:I

    .line 289
    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->layoutCard()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 12

    .line 465
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 466
    iget v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->w:I

    const/4 v2, 0x1

    if-nez v1, :cond_a

    return v2

    .line 467
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v3, 0x0

    if-nez v0, :cond_1d

    .line 469
    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->dragStartY:F

    .line 470
    iget v4, p0, Lcom/ghjicb/mcd/SettingsPanel;->scrollY:F

    iput v4, p0, Lcom/ghjicb/mcd/SettingsPanel;->dragStartScroll:F

    .line 471
    iput-boolean v3, p0, Lcom/ghjicb/mcd/SettingsPanel;->scrolling:Z

    .line 473
    :cond_1d
    iget v4, p0, Lcom/ghjicb/mcd/SettingsPanel;->scrollY:F

    add-float/2addr v4, p1

    .line 474
    iget-object v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6a

    iget-boolean v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaDragging:Z

    if-nez v5, :cond_6a

    if-nez v0, :cond_6a

    iget-object v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x41d00000    # 26.0f

    .line 476
    invoke-direct {p0, v6}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v7

    sub-float/2addr v5, v7

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_6a

    iget-object v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v6}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    cmpg-float v5, v4, v5

    if-gtz v5, :cond_6a

    iget-object v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    const/high16 v6, 0x41b00000    # 22.0f

    .line 477
    invoke-direct {p0, v6}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v6

    sub-float/2addr v5, v6

    cmpl-float v5, v1, v5

    if-ltz v5, :cond_6a

    iget-object v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    const/high16 v6, 0x42500000    # 52.0f

    invoke-direct {p0, v6}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v6

    add-float/2addr v5, v6

    cmpg-float v5, v1, v5

    if-gtz v5, :cond_6a

    .line 478
    iput-boolean v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaDragging:Z

    .line 480
    :cond_6a
    iget-boolean v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaDragging:Z

    const/4 v6, 0x2

    const/4 v7, 0x3

    const/4 v8, 0x0

    if-eqz v5, :cond_b9

    if-eq v0, v6, :cond_86

    if-eqz v0, :cond_86

    if-eq v0, v2, :cond_79

    if-ne v0, v7, :cond_b9

    .line 492
    :cond_79
    iput-boolean v3, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaDragging:Z

    .line 493
    iget-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    iget v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaValue:I

    invoke-interface {p1, v0}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onPadAlpha(I)Ljava/lang/String;

    .line 494
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->invalidate()V

    return v2

    .line 482
    :cond_86
    iget-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, p1

    iget-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaTrack:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    div-float/2addr v1, p1

    .line 483
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v8, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 484
    iget v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaValue:I

    if-eq p1, v0, :cond_b8

    .line 485
    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->alphaValue:I

    .line 486
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    invoke-interface {v0, p1}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onPadAlpha(I)Ljava/lang/String;

    .line 487
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->invalidate()V

    :cond_b8
    return v2

    :cond_b9
    if-ne v0, v6, :cond_f2

    if-nez v5, :cond_f2

    .line 498
    iget v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->maxScroll:F

    cmpl-float v5, v5, v8

    if-lez v5, :cond_f2

    .line 499
    iget v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->dragStartY:F

    sub-float v5, p1, v5

    .line 500
    iget-boolean v6, p0, Lcom/ghjicb/mcd/SettingsPanel;->scrolling:Z

    if-nez v6, :cond_db

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {p0, v9}, Lcom/ghjicb/mcd/SettingsPanel;->dp(F)F

    move-result v9

    cmpl-float v6, v6, v9

    if-lez v6, :cond_db

    iput-boolean v2, p0, Lcom/ghjicb/mcd/SettingsPanel;->scrolling:Z

    .line 501
    :cond_db
    iget-boolean v6, p0, Lcom/ghjicb/mcd/SettingsPanel;->scrolling:Z

    if-eqz v6, :cond_f2

    .line 502
    iget p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->maxScroll:F

    iget v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->dragStartScroll:F

    sub-float/2addr v0, v5

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v8, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->scrollY:F

    .line 503
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->invalidate()V

    return v2

    :cond_f2
    if-eq v0, v2, :cond_f6

    if-ne v0, v7, :cond_f8

    .line 508
    :cond_f6
    iput-boolean v3, p0, Lcom/ghjicb/mcd/SettingsPanel;->scrolling:Z

    :cond_f8
    if-eqz v0, :cond_fb

    return v2

    .line 511
    :cond_fb
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->closeRect:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_109

    .line 512
    iget-object p0, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    invoke-interface {p0}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onClose()V

    return v2

    :cond_109
    move v0, v3

    .line 515
    :goto_10a
    iget-object v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->tabRect:[Landroid/graphics/RectF;

    array-length v6, v5

    if-ge v0, v6, :cond_12c

    .line 516
    aget-object v5, v5, v0

    invoke-virtual {v5, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-eqz v5, :cond_129

    .line 517
    iget p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->section:I

    if-eq p1, v0, :cond_128

    .line 518
    iput v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->section:I

    .line 519
    iput v8, p0, Lcom/ghjicb/mcd/SettingsPanel;->scrollY:F

    .line 520
    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->rebuild()V

    .line 521
    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->layoutCard()V

    .line 522
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->invalidate()V

    :cond_128
    return v2

    :cond_129
    add-int/lit8 v0, v0, 0x1

    goto :goto_10a

    .line 528
    :cond_12c
    iget-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->chips:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_132
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_14c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;

    .line 529
    iget-boolean v6, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->enabled:Z

    if-eqz v6, :cond_132

    iget-object v6, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->rect:Landroid/graphics/RectF;

    invoke-virtual {v6, v1, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v6

    if-eqz v6, :cond_132

    goto :goto_14d

    :cond_14c
    move-object v0, v5

    :goto_14d
    if-nez v0, :cond_150

    return v2

    .line 535
    :cond_150
    iget p1, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->row:I

    if-ltz p1, :cond_260

    iget p1, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->row:I

    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_260

    .line 536
    iget-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->rows:Ljava/util/List;

    iget v1, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->row:I

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ghjicb/mcd/SettingsPanel$Row;

    .line 537
    iget v1, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    if-ltz v1, :cond_260

    iget v1, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    iget-object v4, p1, Lcom/ghjicb/mcd/SettingsPanel$Row;->opts:[Ljava/lang/String;

    array-length v4, v4

    if-ge v1, v4, :cond_260

    .line 540
    :try_start_173
    iget v1, p1, Lcom/ghjicb/mcd/SettingsPanel$Row;->kind:I

    const/16 v4, 0x13

    if-eq v1, v4, :cond_1b6

    const/16 v4, 0x14

    if-eq v1, v4, :cond_1be

    if-eq v1, v2, :cond_213

    if-eq v1, v7, :cond_206

    const/4 v4, 0x4

    if-eq v1, v4, :cond_1fa

    const/4 v4, 0x5

    if-eq v1, v4, :cond_1ee

    const/4 v4, 0x6

    if-eq v1, v4, :cond_1e8

    const/16 v4, 0xc

    if-eq v1, v4, :cond_1dc

    const/16 v4, 0xd

    if-eq v1, v4, :cond_1d1

    const/16 v4, 0x12

    if-eq v1, v4, :cond_1b2

    const/16 v4, 0x11

    if-eq v1, v4, :cond_1c6

    const/16 v0, 0xf

    if-eq v1, v0, :cond_1aa

    const/16 v0, 0x10

    if-ne v1, v0, :cond_256

    .line 563
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    invoke-interface {v0}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onSaveImport()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_256

    .line 560
    :cond_1aa
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    invoke-interface {v0}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onSaveExport()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_256

    :cond_1b2
    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->showPlayerNameDialog()V

    return v2

    :cond_1b6
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ghjicb/mcd/DriverPicker;->showDialog(Landroid/content/Context;)V

    return v2

    :cond_1be
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ghjicb/mcd/LogExporter;->export(Landroid/content/Context;)V

    return v2

    :cond_1c6
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    iget v0, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    move v3, v0

    invoke-interface {v1, v3}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onControllerInput(Z)Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_256

    .line 557
    :cond_1d1
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    iget v0, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    move v3, v0

    invoke-interface {v1, v3}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onPadShown(Z)Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_256

    .line 554
    :cond_1dc
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    iget v0, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    if-ne v0, v2, :cond_1e3

    move v3, v2

    :cond_1e3
    invoke-interface {v1, v3}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onTouchTrace(Z)Ljava/lang/String;

    move-result-object v5

    goto :goto_256

    .line 566
    :cond_1e8
    iget-object v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    invoke-interface {v0}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onEditLayout()V

    return v2

    .line 551
    :cond_1ee
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    iget v0, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    if-ne v0, v2, :cond_1f5

    move v3, v2

    :cond_1f5
    invoke-interface {v1, v3}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onRumble(Z)Ljava/lang/String;

    move-result-object v5

    goto :goto_256

    .line 548
    :cond_1fa
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    iget v0, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    if-ne v0, v2, :cond_201

    move v3, v2

    :cond_201
    invoke-interface {v1, v3}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onFpsDisplay(Z)Ljava/lang/String;

    move-result-object v5

    goto :goto_256

    .line 545
    :cond_206
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    sget-object v3, Lcom/ghjicb/mcd/ShellSettings;->FPS_STEPS:[I

    iget v0, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    aget v0, v3, v0

    invoke-interface {v1, v0}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onFpsPin(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_256

    .line 542
    :cond_213
    iget-object v1, p0, Lcom/ghjicb/mcd/SettingsPanel;->listener:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    iget v0, v0, Lcom/ghjicb/mcd/SettingsPanel$Chip;->index:I

    if-eq v0, v2, :cond_21a

    move v3, v2

    :cond_21a
    invoke-interface {v1, v3}, Lcom/ghjicb/mcd/SettingsPanel$Listener;->onOpMode(I)Ljava/lang/String;

    move-result-object v5
    :try_end_21e
    .catchall {:try_start_173 .. :try_end_21e} :catchall_21f

    goto :goto_256

    :catchall_21f
    move-exception v0

    .line 572
    iget p1, p1, Lcom/ghjicb/mcd/SettingsPanel$Row;->kind:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "row "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " threw"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "McdSettingsPanel"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 573
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_249

    const-string v1, "\u64cd\u4f5c\u5931\u8d25\uff1a"

    goto :goto_24b

    :cond_249
    const-string v1, "Operation failed: "

    :goto_24b
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 575
    :cond_256
    :goto_256
    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->rebuild()V

    if-eqz v5, :cond_25d

    .line 576
    iput-object v5, p0, Lcom/ghjicb/mcd/SettingsPanel;->status:Ljava/lang/String;

    .line 577
    :cond_25d
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->invalidate()V

    :cond_260
    return v2
.end method

.method open()V
    .registers 2

    const/4 v0, 0x0

    .line 266
    iput v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->scrollY:F

    .line 267
    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->rebuild()V

    .line 268
    invoke-direct {p0}, Lcom/ghjicb/mcd/SettingsPanel;->layoutCard()V

    const/4 v0, 0x0

    .line 269
    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/SettingsPanel;->setVisibility(I)V

    .line 270
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->invalidate()V

    return-void
.end method

.method setStatus(Ljava/lang/String;)V
    .registers 2

    .line 281
    iput-object p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->status:Ljava/lang/String;

    .line 282
    invoke-virtual {p0}, Lcom/ghjicb/mcd/SettingsPanel;->invalidate()V

    return-void
.end method

.method showSection(I)V
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_7

    const/4 v0, 0x2

    if-eq p1, v0, :cond_7

    const/4 v0, 0x0

    .line 260
    :cond_7
    iput v0, p0, Lcom/ghjicb/mcd/SettingsPanel;->section:I

    const/4 p1, 0x0

    .line 261
    iput p1, p0, Lcom/ghjicb/mcd/SettingsPanel;->scrollY:F

    return-void
.end method
