.class final Lcom/ghjicb/mcd/LayoutEditor;
.super Landroid/view/View;
.source "LayoutEditor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ghjicb/mcd/LayoutEditor$Listener;
    }
.end annotation


# instance fields
.field private final borderPaint:Landroid/graphics/Paint;

.field private final cancelBtn:Landroid/graphics/RectF;

.field private final card:Landroid/graphics/RectF;

.field private final cardPaint:Landroid/graphics/Paint;

.field private final chipPaint:Landroid/graphics/Paint;

.field private final chipText:Landroid/graphics/Paint;

.field private final chipTextOn:Landroid/graphics/Paint;

.field private draggingCard:Z

.field private draggingSize:Z

.field private draggingSkin:Z

.field private grabX:F

.field private grabY:F

.field private h:I

.field private final hideBtn:Landroid/graphics/RectF;

.field private final listener:Lcom/ghjicb/mcd/LayoutEditor$Listener;

.field private final notePaint:Landroid/graphics/Paint;

.field private final pad:Lcom/ghjicb/mcd/PadOverlay;

.field private final resetBtn:Landroid/graphics/RectF;

.field private final saveBtn:Landroid/graphics/RectF;

.field private scale:F

.field private selected:Ljava/lang/String;

.field private final sizeSlider:Landroid/graphics/RectF;

.field private final sizeSliderHit:Landroid/graphics/RectF;

.field private skinScale:F

.field private final skinSlider:Landroid/graphics/RectF;

.field private final skinSliderHit:Landroid/graphics/RectF;

.field private final sliderFill:Landroid/graphics/Paint;

.field private final sliderKnob:Landroid/graphics/Paint;

.field private final sliderTrack:Landroid/graphics/Paint;

.field private status:Ljava/lang/String;

.field private final titlePaint:Landroid/graphics/Paint;

.field private w:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/ghjicb/mcd/PadOverlay;Lcom/ghjicb/mcd/LayoutEditor$Listener;)V
    .registers 15

    .line 68
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->hideBtn:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->resetBtn:Landroid/graphics/RectF;

    .line 40
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->cardPaint:Landroid/graphics/Paint;

    .line 41
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->borderPaint:Landroid/graphics/Paint;

    .line 42
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->titlePaint:Landroid/graphics/Paint;

    .line 43
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->notePaint:Landroid/graphics/Paint;

    .line 44
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->chipPaint:Landroid/graphics/Paint;

    .line 45
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lcom/ghjicb/mcd/LayoutEditor;->chipText:Landroid/graphics/Paint;

    .line 46
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v6, p0, Lcom/ghjicb/mcd/LayoutEditor;->chipTextOn:Landroid/graphics/Paint;

    .line 47
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lcom/ghjicb/mcd/LayoutEditor;->sliderTrack:Landroid/graphics/Paint;

    .line 48
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v8, p0, Lcom/ghjicb/mcd/LayoutEditor;->sliderFill:Landroid/graphics/Paint;

    .line 49
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, p0, Lcom/ghjicb/mcd/LayoutEditor;->sliderKnob:Landroid/graphics/Paint;

    .line 51
    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    iput-object v10, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    .line 52
    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    iput-object v10, p0, Lcom/ghjicb/mcd/LayoutEditor;->saveBtn:Landroid/graphics/RectF;

    .line 53
    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    iput-object v10, p0, Lcom/ghjicb/mcd/LayoutEditor;->cancelBtn:Landroid/graphics/RectF;

    .line 54
    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    iput-object v10, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSlider:Landroid/graphics/RectF;

    .line 55
    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    iput-object v10, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSliderHit:Landroid/graphics/RectF;

    .line 56
    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    iput-object v10, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSlider:Landroid/graphics/RectF;

    .line 57
    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    iput-object v10, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSliderHit:Landroid/graphics/RectF;

    const/high16 v10, 0x3f800000    # 1.0f

    .line 63
    iput v10, p0, Lcom/ghjicb/mcd/LayoutEditor;->scale:F

    .line 64
    iput v10, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinScale:F

    .line 69
    iput-object p2, p0, Lcom/ghjicb/mcd/LayoutEditor;->pad:Lcom/ghjicb/mcd/PadOverlay;

    .line 70
    iput-object p3, p0, Lcom/ghjicb/mcd/LayoutEditor;->listener:Lcom/ghjicb/mcd/LayoutEditor$Listener;

    .line 71
    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->setClickable(Z)V

    .line 72
    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const p2, -0xfe7e7e4

    .line 73
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    const p1, -0xc3c3ba

    .line 74
    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 75
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p1, 0x3fc00000    # 1.5f

    mul-float/2addr p1, p0

    .line 76
    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p1, -0xd0d0b

    .line 77
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p2, 0x41880000    # 17.0f

    mul-float/2addr p2, p0

    .line 78
    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 79
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p2, -0x56564d

    .line 80
    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p2, 0x41400000    # 12.0f

    mul-float/2addr p2, p0

    .line 81
    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 82
    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 83
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p2, 0x41600000    # 14.0f

    mul-float/2addr p0, p2

    .line 84
    invoke-virtual {v5, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    const p2, -0x191916

    .line 85
    invoke-virtual {v5, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 86
    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 87
    invoke-virtual {v6, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    const p0, -0xefdbf1

    .line 88
    invoke-virtual {v6, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 89
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, p0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 90
    invoke-virtual {v6, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const p0, -0xcbcbc4

    .line 91
    invoke-virtual {v7, p0}, Landroid/graphics/Paint;->setColor(I)V

    const p0, -0x90308d

    .line 92
    invoke-virtual {v8, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 93
    invoke-virtual {v9, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private applySizeSlider(F)V
    .registers 4

    .line 238
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSlider:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSlider:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr p1, v0

    const/4 v0, 0x0

    .line 239
    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 v0, 0x40200000    # 2.5f

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    .line 240
    iput p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->scale:F

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float/2addr p1, v0

    .line 241
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v0

    iput p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->scale:F

    .line 242
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->listener:Lcom/ghjicb/mcd/LayoutEditor$Listener;

    invoke-interface {v0, p1}, Lcom/ghjicb/mcd/LayoutEditor$Listener;->onScale(F)V

    .line 243
    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->invalidate()V

    return-void
.end method

.method private applySkinSlider(F)V
    .registers 4

    .line 247
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSlider:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSlider:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr p1, v0

    const/4 v0, 0x0

    .line 248
    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const v0, 0x4039999a    # 2.9f

    mul-float/2addr p1, v0

    const v0, 0x3dcccccd    # 0.1f

    add-float/2addr p1, v0

    .line 249
    iput p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinScale:F

    .line 250
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->listener:Lcom/ghjicb/mcd/LayoutEditor$Listener;

    invoke-interface {v0, p1}, Lcom/ghjicb/mcd/LayoutEditor$Listener;->onSkinScale(F)V

    .line 251
    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->invalidate()V

    return-void
.end method

.method private cardHeight()F
    .registers 5

    const/high16 v0, 0x42180000    # 38.0f

    .line 131
    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v2

    add-float/2addr v0, v2

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v3

    add-float/2addr v0, v3

    .line 132
    iget-object v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->selected:Ljava/lang/String;

    if-eqz v3, :cond_33

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v1

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v3

    add-float/2addr v1, v3

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {p0, v3}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v3

    add-float/2addr v1, v3

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v2

    add-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    :cond_33
    const/high16 v1, 0x41000000    # 8.0f

    .line 133
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v1

    const/high16 v2, 0x42100000    # 36.0f

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v2

    add-float/2addr v1, v2

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result p0

    add-float/2addr v1, p0

    add-float/2addr v0, v1

    return v0
.end method

.method private clampCard()V
    .registers 5

    .line 170
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_11

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    neg-float v2, v2

    invoke-virtual {v0, v2, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 171
    :cond_11
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_21

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->top:F

    neg-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 172
    :cond_21
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->w:I

    int-to-float v3, v2

    cmpl-float v0, v0, v3

    if-lez v0, :cond_35

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v3

    invoke-virtual {v0, v2, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 173
    :cond_35
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->h:I

    int-to-float v3, v2

    cmpl-float v0, v0, v3

    if-lez v0, :cond_49

    iget-object p0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    int-to-float v0, v2

    iget v2, p0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, v2

    invoke-virtual {p0, v1, v0}, Landroid/graphics/RectF;->offset(FF)V

    :cond_49
    return-void
.end method

.method private dp(F)F
    .registers 2

    .line 97
    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private drawButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V
    .registers 8

    .line 225
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->chipPaint:Landroid/graphics/Paint;

    if-eqz p4, :cond_8

    const v1, -0x90308d

    goto :goto_b

    :cond_8
    const v1, -0xd1d1ca

    :goto_b
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 226
    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v1

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v0

    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->chipPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz p4, :cond_22

    .line 227
    iget-object p4, p0, Lcom/ghjicb/mcd/LayoutEditor;->chipTextOn:Landroid/graphics/Paint;

    goto :goto_24

    :cond_22
    iget-object p4, p0, Lcom/ghjicb/mcd/LayoutEditor;->chipText:Landroid/graphics/Paint;

    .line 228
    :goto_24
    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 229
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    sub-float/2addr v1, v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result p0

    add-float/2addr p2, p0

    invoke-virtual {p1, p3, v1, p2, p4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawSlider(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;FFF)V
    .registers 11

    .line 214
    invoke-virtual {p2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    const/high16 v0, 0x41100000    # 9.0f

    .line 215
    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v1

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->sliderTrack:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sub-float v1, p4, p5

    sub-float/2addr p6, p5

    div-float/2addr v1, p6

    const/high16 p5, 0x3f800000    # 1.0f

    .line 217
    invoke-static {p5, v1}, Ljava/lang/Math;->min(FF)F

    move-result p5

    const/4 p6, 0x0

    invoke-static {p6, p5}, Ljava/lang/Math;->max(FF)F

    move-result p5

    .line 218
    iget p6, p2, Landroid/graphics/RectF;->left:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    mul-float/2addr p5, v1

    add-float/2addr p6, p5

    .line 219
    new-instance p5, Landroid/graphics/RectF;

    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget v3, p2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p5, v1, v2, p6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v1

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v0

    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->sliderFill:Landroid/graphics/Paint;

    invoke-virtual {p1, p5, v1, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 220
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p5

    const/high16 v0, 0x41300000    # 11.0f

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v0

    iget-object v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->sliderKnob:Landroid/graphics/Paint;

    invoke-virtual {p1, p6, p5, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 p5, 0x42c80000    # 100.0f

    mul-float/2addr p4, p5

    .line 221
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p5, " "

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "%"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iget p4, p2, Landroid/graphics/RectF;->left:F

    iget p2, p2, Landroid/graphics/RectF;->top:F

    const/high16 p5, 0x40c00000    # 6.0f

    invoke-direct {p0, p5}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result p5

    sub-float/2addr p2, p5

    iget-object p0, p0, Lcom/ghjicb/mcd/LayoutEditor;->notePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, p2, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private layoutCard(Z)V
    .registers 15

    .line 138
    iget v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->w:I

    if-nez v0, :cond_5

    return-void

    :cond_5
    int-to-float v0, v0

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v1

    const/high16 v1, 0x43dc0000    # 440.0f

    .line 139
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 140
    invoke-direct {p0}, Lcom/ghjicb/mcd/LayoutEditor;->cardHeight()F

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    if-eqz p1, :cond_36

    .line 142
    iget p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->w:I

    int-to-float p1, p1

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v3

    sub-float/2addr p1, v3

    sub-float/2addr p1, v0

    .line 143
    iget v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->h:I

    int-to-float v3, v3

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    sub-float/2addr v3, v1

    .line 144
    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    add-float/2addr v0, p1

    add-float/2addr v1, v3

    invoke-virtual {v4, p1, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_4e

    .line 146
    :cond_36
    iget-object p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v3, p1, Landroid/graphics/RectF;->left:F

    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v0

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v1

    invoke-virtual {p1, v3, v4, v5, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 147
    invoke-direct {p0}, Lcom/ghjicb/mcd/LayoutEditor;->clampCard()V

    :goto_4e
    const/high16 p1, 0x41600000    # 14.0f

    .line 149
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v0

    .line 151
    iget-object v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->selected:Ljava/lang/String;

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v1, :cond_10b

    .line 152
    iget-object v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42180000    # 38.0f

    invoke-direct {p0, v4}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v4

    add-float/2addr v1, v4

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v5

    add-float/2addr v1, v5

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v6

    add-float/2addr v1, v6

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v6

    add-float/2addr v1, v6

    .line 153
    iget-object v6, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSlider:Landroid/graphics/RectF;

    iget-object v7, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    add-float/2addr v7, v0

    iget-object v8, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    sub-float/2addr v8, v0

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v9

    add-float/2addr v9, v1

    invoke-virtual {v6, v7, v1, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 154
    iget-object v6, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSliderHit:Landroid/graphics/RectF;

    iget-object v7, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSlider:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v5}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v8

    sub-float/2addr v7, v8

    iget-object v8, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSlider:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    const/high16 v9, 0x41800000    # 16.0f

    invoke-direct {p0, v9}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v10

    sub-float/2addr v8, v10

    iget-object v10, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSlider:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->right:F

    invoke-direct {p0, v5}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v11

    add-float/2addr v10, v11

    iget-object v11, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSlider:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v9}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v12

    add-float/2addr v11, v12

    invoke-virtual {v6, v7, v8, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 155
    invoke-direct {p0, v4}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v4

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v6

    add-float/2addr v4, v6

    invoke-direct {p0, v9}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v6

    add-float/2addr v4, v6

    invoke-direct {p0, v3}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v6

    add-float/2addr v4, v6

    add-float/2addr v1, v4

    .line 156
    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSlider:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    add-float/2addr v6, v0

    iget-object v7, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    sub-float/2addr v7, v0

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result p1

    add-float/2addr p1, v1

    invoke-virtual {v4, v6, v1, v7, p1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 157
    iget-object p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSliderHit:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSlider:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v5}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v4

    sub-float/2addr v1, v4

    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSlider:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, v9}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v6

    sub-float/2addr v4, v6

    iget-object v6, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSlider:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    invoke-direct {p0, v5}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v5

    add-float/2addr v6, v5

    iget-object v5, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSlider:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v9}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v7

    add-float/2addr v5, v7

    invoke-virtual {p1, v1, v4, v6, v5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_11f

    .line 159
    :cond_10b
    iget-object p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSlider:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->setEmpty()V

    iget-object p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSliderHit:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->setEmpty()V

    .line 160
    iget-object p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSlider:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->setEmpty()V

    iget-object p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSliderHit:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->setEmpty()V

    .line 163
    :goto_11f
    iget-object p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v0

    sub-float/2addr p1, v1

    div-float/2addr p1, v3

    .line 164
    iget-object v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v2

    sub-float/2addr v1, v2

    const/high16 v2, 0x42100000    # 36.0f

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v3

    sub-float/2addr v1, v3

    .line 165
    iget-object v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->cancelBtn:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v0

    iget-object v5, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v0

    add-float/2addr v5, p1

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v6

    add-float/2addr v6, v1

    invoke-virtual {v3, v4, v1, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 166
    iget-object v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->saveBtn:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v0

    sub-float/2addr v4, p1

    iget-object p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    sub-float/2addr p1, v0

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result p0

    add-float/2addr p0, v1

    invoke-virtual {v3, v4, v1, p1, p0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private layoutExtraButtons()V
    .registers 14

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget v2, v0, Landroid/graphics/RectF;->right:F

    iget v3, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v2, v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v5

    const/high16 v6, 0x42100000    # 36.0f

    invoke-direct {p0, v6}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, v7}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v7

    sub-float v3, v3, v5

    sub-float v3, v3, v6

    sub-float v3, v3, v7

    sub-float v3, v3, v6

    add-float v8, v1, v5

    add-float v9, v8, v4

    sub-float v10, v2, v5

    add-float v11, v3, v6

    iget-object v12, p0, Lcom/ghjicb/mcd/LayoutEditor;->hideBtn:Landroid/graphics/RectF;

    invoke-virtual {v12, v8, v3, v9, v11}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v12, p0, Lcom/ghjicb/mcd/LayoutEditor;->resetBtn:Landroid/graphics/RectF;

    invoke-virtual {v12, v9, v3, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private onHideClicked()V
    .registers 7

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->selected:Ljava/lang/String;

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->selected:Ljava/lang/String;

    if-nez v0, :cond_22

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_d

    const-string v0, "\u5148\u70b9\u4e00\u4e2a\u6309\u952e\u9009\u4e2d\uff0c\u518d\u70b9\u9690\u85cf"

    goto :goto_f

    :cond_d
    const-string v0, "Tap a key first, then hide it"

    :goto_f
    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->setStatus(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->invalidate()V

    return-void

    :cond_22
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/ghjicb/mcd/PadHider;

    invoke-direct {v2, v1}, Lcom/ghjicb/mcd/PadHider;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Lcom/ghjicb/mcd/PadHider;->toggle(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3b

    sget-boolean v4, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v4, :cond_38

    const-string v4, "\u5df2\u53d6\u6d88\u9690\u85cf\uff1a"

    goto :goto_3a

    :cond_38
    const-string v4, "Shown again: "

    :goto_3a
    goto :goto_4b

    :cond_3b
    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v4, :cond_42

    invoke-virtual {v4}, Lcom/ghjicb/mcd/PadOverlay;->clearSelection()V

    :cond_42
    sget-boolean v4, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v4, :cond_49

    const-string v4, "\u5df2\u9690\u85cf\uff1a"

    goto :goto_4b

    :cond_49
    const-string v4, "Hidden: "

    :goto_4b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/ghjicb/mcd/LayoutEditor;->setStatus(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->pad:Lcom/ghjicb/mcd/PadOverlay;

    invoke-virtual {v2, v3}, Lcom/ghjicb/mcd/PadHider;->apply(Lcom/ghjicb/mcd/PadOverlay;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Lcom/ghjicb/mcd/GameActivity;

    invoke-virtual {v3}, Lcom/ghjicb/mcd/GameActivity;->syncPadHidden()V

    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->invalidate()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const/4 v2, 0x0

    invoke-static {v5, v4, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private onResetClicked()V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/ghjicb/mcd/PadHider;

    invoke-direct {v1, v0}, Lcom/ghjicb/mcd/PadHider;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/ghjicb/mcd/PadHider;->clear()V

    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->pad:Lcom/ghjicb/mcd/PadOverlay;

    invoke-virtual {v1, v2}, Lcom/ghjicb/mcd/PadHider;->apply(Lcom/ghjicb/mcd/PadOverlay;)V

    if-eqz v2, :cond_1a

    invoke-static {v0}, Lcom/ghjicb/mcd/PadHider;->defaultLayout(Landroid/content/Context;)Lcom/ghjicb/mcd/PadLayout;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/ghjicb/mcd/PadOverlay;->setLayout(Lcom/ghjicb/mcd/PadLayout;)V

    :cond_1a
    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_21

    const-string v3, "\u5df2\u6062\u590d\u9ed8\u8ba4\u5e03\u5c40\uff0c\u9690\u85cf\u7684\u6309\u952e\u4e5f\u56de\u6765\u4e86"

    goto :goto_23

    :cond_21
    const-string v3, "Default layout restored; hidden keys are back"

    :goto_23
    invoke-virtual {p0, v3}, Lcom/ghjicb/mcd/LayoutEditor;->setStatus(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->invalidate()V

    return-void
.end method


# virtual methods
.method close()V
    .registers 2

    const/16 v0, 0x8

    .line 114
    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->setVisibility(I)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 185
    iget v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->w:I

    if-eqz v2, :cond_120

    const/high16 v2, 0x41600000    # 14.0f

    .line 186
    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v3

    .line 187
    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/ghjicb/mcd/LayoutEditor;->cardPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v3, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 188
    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/ghjicb/mcd/LayoutEditor;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v3, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 190
    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v7

    .line 191
    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v7

    iget-object v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-direct {p0, v4}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->titlePaint:Landroid/graphics/Paint;

    sget-boolean v5, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v5, :cond_35

    const-string v5, "\u6309\u952e\u5e03\u5c40"

    goto :goto_37

    :cond_35
    const-string v5, "Key layout"

    :goto_37
    invoke-virtual {p1, v5, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 192
    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->selected:Ljava/lang/String;

    if-nez v2, :cond_48

    .line 193
    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_45

    const-string v2, "\u70b9\u6309\u952e\u9009\u4e2d\uff1b\u62d6\u6309\u952e\u6539\u4f4d\u7f6e\uff0c\u62d6\u8fd9\u4e2a\u7a97\u53e3\u53ef\u4ee5\u79fb\u5f00\u5b83"

    goto :goto_47

    :cond_45
    const-string v2, "Tap a key to select it; drag a key to move it, drag this window to move it aside"

    :goto_47
    goto :goto_6b

    .line 194
    :cond_48
    new-instance v3, Ljava/lang/StringBuilder;

    sget-boolean v4, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v4, :cond_51

    const-string v4, "\u5df2\u9009\u4e2d "

    goto :goto_53

    :cond_51
    const-string v4, "Selected "

    :goto_53
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_61

    const-string v3, "\uff1a\u62d6\u5b83\u6216\u8c03\u4e0b\u9762\u4e24\u9879"

    goto :goto_63

    :cond_61
    const-string v3, ": drag it or adjust the two items below"

    :goto_63
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 195
    :goto_6b
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 196
    iget-object v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v7

    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v7

    iget-object v6, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 197
    iget-object v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v7

    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x42500000    # 52.0f

    invoke-direct {p0, v5}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/ghjicb/mcd/LayoutEditor;->notePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 198
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 200
    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->selected:Ljava/lang/String;

    if-eqz v2, :cond_c8

    .line 201
    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSlider:Landroid/graphics/RectF;

    iget v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->scale:F

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v6, 0x40400000    # 3.0f

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_ae

    const-string v3, "\u6309\u952e\u5927\u5c0f"

    goto :goto_b0

    :cond_ae
    const-string v3, "Key size"

    :goto_b0
    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/ghjicb/mcd/LayoutEditor;->drawSlider(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;FFF)V

    .line 202
    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSlider:Landroid/graphics/RectF;

    iget v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinScale:F

    const v5, 0x3dcccccd    # 0.1f

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_c3

    const-string v3, "\u76ae\u80a4\u5927\u5c0f"

    goto :goto_c5

    :cond_c3
    const-string v3, "Skin size"

    :goto_c5
    invoke-direct/range {v0 .. v6}, Lcom/ghjicb/mcd/LayoutEditor;->drawSlider(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;FFF)V

    .line 204
    :cond_c8
    invoke-direct {p0}, Lcom/ghjicb/mcd/LayoutEditor;->layoutExtraButtons()V

    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->hideBtn:Landroid/graphics/RectF;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_d4

    const-string v3, "\u9690\u85cf"

    goto :goto_d6

    :cond_d4
    const-string v3, "Hide"

    :goto_d6
    const/4 v4, 0x0

    invoke-direct {p0, p1, v2, v3, v4}, Lcom/ghjicb/mcd/LayoutEditor;->drawButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->resetBtn:Landroid/graphics/RectF;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_e3

    const-string v3, "\u6062\u590d"

    goto :goto_e5

    :cond_e3
    const-string v3, "Reset"

    :goto_e5
    const/4 v4, 0x0

    invoke-direct {p0, p1, v2, v3, v4}, Lcom/ghjicb/mcd/LayoutEditor;->drawButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->cancelBtn:Landroid/graphics/RectF;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_f2

    const-string v3, "\u53d6\u6d88"

    goto :goto_f4

    :cond_f2
    const-string v3, "Cancel"

    :goto_f4
    const/4 v4, 0x0

    invoke-direct {p0, p1, v2, v3, v4}, Lcom/ghjicb/mcd/LayoutEditor;->drawButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    .line 206
    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->saveBtn:Landroid/graphics/RectF;

    sget-boolean v3, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v3, :cond_101

    const-string v3, "\u4fdd\u5b58"

    goto :goto_103

    :cond_101
    const-string v3, "Save"

    :goto_103
    const/4 v4, 0x1

    invoke-direct {p0, p1, v2, v3, v4}, Lcom/ghjicb/mcd/LayoutEditor;->drawButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/String;Z)V

    .line 208
    iget-object v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->status:Ljava/lang/String;

    if-eqz v2, :cond_120

    .line 209
    iget-object v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v7

    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {p0, v5}, Lcom/ghjicb/mcd/LayoutEditor;->dp(F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->notePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_120
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 178
    iput p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->w:I

    .line 179
    iput p2, p0, Lcom/ghjicb/mcd/LayoutEditor;->h:I

    .line 180
    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->getVisibility()I

    move-result p1

    if-nez p1, :cond_e

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/LayoutEditor;->layoutCard(Z)V

    :cond_e
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    .line 256
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 257
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_9b

    .line 259
    iput-boolean v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingSkin:Z

    iput-boolean v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingSize:Z

    iput-boolean v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingCard:Z

    .line 260
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-nez v0, :cond_1f

    return v2

    .line 263
    :cond_1f
    invoke-direct {p0}, Lcom/ghjicb/mcd/LayoutEditor;->layoutExtraButtons()V

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->hideBtn:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-direct {p0}, Lcom/ghjicb/mcd/LayoutEditor;->onHideClicked()V

    return v3

    :cond_2e
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->resetBtn:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-direct {p0}, Lcom/ghjicb/mcd/LayoutEditor;->onResetClicked()V

    return v3

    .line 264
    :cond_3a
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->cancelBtn:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_48

    iget-object p0, p0, Lcom/ghjicb/mcd/LayoutEditor;->listener:Lcom/ghjicb/mcd/LayoutEditor$Listener;

    invoke-interface {p0}, Lcom/ghjicb/mcd/LayoutEditor$Listener;->onCancel()V

    return v3

    .line 265
    :cond_48
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->saveBtn:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_56

    iget-object p0, p0, Lcom/ghjicb/mcd/LayoutEditor;->listener:Lcom/ghjicb/mcd/LayoutEditor$Listener;

    invoke-interface {p0}, Lcom/ghjicb/mcd/LayoutEditor$Listener;->onSave()V

    return v3

    .line 266
    :cond_56
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->selected:Ljava/lang/String;

    if-eqz v0, :cond_70

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSliderHit:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_70

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->sizeSliderHit:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 267
    iput-boolean v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingSize:Z

    .line 268
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/LayoutEditor;->applySizeSlider(F)V

    return v3

    .line 271
    :cond_70
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->selected:Ljava/lang/String;

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSliderHit:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8a

    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinSliderHit:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 272
    iput-boolean v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingSkin:Z

    .line 273
    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/LayoutEditor;->applySkinSlider(F)V

    return v3

    .line 276
    :cond_8a
    iput-boolean v3, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingCard:Z

    .line 277
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v0

    iput v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->grabX:F

    .line 278
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, v0

    iput p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->grabY:F

    return v3

    :cond_9b
    const/4 v4, 0x2

    if-ne v0, v4, :cond_cf

    .line 282
    iget-boolean v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingSize:Z

    if-eqz v0, :cond_a6

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/LayoutEditor;->applySizeSlider(F)V

    return v3

    .line 283
    :cond_a6
    iget-boolean v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingSkin:Z

    if-eqz v0, :cond_ae

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/LayoutEditor;->applySkinSlider(F)V

    return v3

    .line 284
    :cond_ae
    iget-boolean v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingCard:Z

    if-eqz v0, :cond_ce

    .line 285
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->grabX:F

    sub-float/2addr v1, v4

    iget v4, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v4

    iget v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->grabY:F

    sub-float/2addr p1, v4

    iget-object v4, p0, Lcom/ghjicb/mcd/LayoutEditor;->card:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, v4

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->offset(FF)V

    .line 286
    invoke-direct {p0}, Lcom/ghjicb/mcd/LayoutEditor;->clampCard()V

    .line 287
    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/LayoutEditor;->layoutCard(Z)V

    .line 288
    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->invalidate()V

    :cond_ce
    return v3

    :cond_cf
    if-eq v0, v3, :cond_d5

    const/4 p1, 0x3

    if-eq v0, p1, :cond_d5

    return v3

    .line 293
    :cond_d5
    iput-boolean v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingSkin:Z

    iput-boolean v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingSize:Z

    iput-boolean v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingCard:Z

    return v3
.end method

.method open()V
    .registers 4

    const/4 v0, 0x0

    .line 102
    iput-boolean v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingSkin:Z

    iput-boolean v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingSize:Z

    iput-boolean v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->draggingCard:Z

    const/4 v1, 0x0

    .line 103
    iput v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->grabY:F

    iput v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->grabX:F

    const/4 v1, 0x0

    .line 104
    iput-object v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->selected:Ljava/lang/String;

    const/high16 v2, 0x3f800000    # 1.0f

    .line 105
    iput v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->scale:F

    .line 106
    iput v2, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinScale:F

    .line 107
    iput-object v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->status:Ljava/lang/String;

    .line 108
    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->setVisibility(I)V

    const/4 v0, 0x1

    .line 109
    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/LayoutEditor;->layoutCard(Z)V

    .line 110
    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->invalidate()V

    return-void
.end method

.method selectedName()Ljava/lang/String;
    .registers 1

    .line 127
    iget-object p0, p0, Lcom/ghjicb/mcd/LayoutEditor;->selected:Ljava/lang/String;

    return-object p0
.end method

.method setSelected(Ljava/lang/String;)V
    .registers 4

    .line 119
    iput-object p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->selected:Ljava/lang/String;

    .line 120
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->pad:Lcom/ghjicb/mcd/PadOverlay;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_f

    if-eqz p1, :cond_f

    invoke-virtual {v0, p1}, Lcom/ghjicb/mcd/PadOverlay;->scaleOf(Ljava/lang/String;)F

    move-result v0

    goto :goto_10

    :cond_f
    move v0, v1

    :goto_10
    iput v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->scale:F

    .line 121
    iget-object v0, p0, Lcom/ghjicb/mcd/LayoutEditor;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v0, :cond_1c

    if-eqz p1, :cond_1c

    invoke-virtual {v0, p1}, Lcom/ghjicb/mcd/PadOverlay;->skinScaleOf(Ljava/lang/String;)F

    move-result v1

    :cond_1c
    iput v1, p0, Lcom/ghjicb/mcd/LayoutEditor;->skinScale:F

    const/4 p1, 0x0

    .line 122
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/LayoutEditor;->layoutCard(Z)V

    .line 123
    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->invalidate()V

    return-void
.end method

.method setStatus(Ljava/lang/String;)V
    .registers 2

    .line 233
    iput-object p1, p0, Lcom/ghjicb/mcd/LayoutEditor;->status:Ljava/lang/String;

    .line 234
    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->invalidate()V

    return-void
.end method
