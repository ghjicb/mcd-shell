.class final Lcom/ghjicb/mcd/PackMigrationView;
.super Landroid/view/View;
.source "PackMigrationView.java"


# instance fields
.field private final bar:Landroid/graphics/Paint;

.field private final barRect:Landroid/graphics/RectF;

.field private final bg:Landroid/graphics/Paint;

.field private final bodyPaint:Landroid/graphics/Paint;

.field private current:Ljava/lang/String;

.field private done:J

.field private status:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private final titlePaint:Landroid/graphics/Paint;

.field private total:J

.field private final track:Landroid/graphics/Paint;

.field private final trackRect:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 8

    .line 34
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 19
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/ghjicb/mcd/PackMigrationView;->bg:Landroid/graphics/Paint;

    .line 20
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/ghjicb/mcd/PackMigrationView;->titlePaint:Landroid/graphics/Paint;

    .line 21
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/ghjicb/mcd/PackMigrationView;->bodyPaint:Landroid/graphics/Paint;

    .line 22
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/ghjicb/mcd/PackMigrationView;->track:Landroid/graphics/Paint;

    .line 23
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lcom/ghjicb/mcd/PackMigrationView;->bar:Landroid/graphics/Paint;

    .line 24
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, p0, Lcom/ghjicb/mcd/PackMigrationView;->trackRect:Landroid/graphics/RectF;

    .line 25
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, p0, Lcom/ghjicb/mcd/PackMigrationView;->barRect:Landroid/graphics/RectF;

    .line 27
    sget-boolean v5, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v5, :cond_3c

    const-string v5, "\u6b63\u5728\u51c6\u5907\u6e38\u620f\u8d44\u4ea7"

    goto :goto_3e

    :cond_3c
    const-string v5, "Preparing game assets"

    :goto_3e
    iput-object v5, p0, Lcom/ghjicb/mcd/PackMigrationView;->title:Ljava/lang/String;

    .line 28
    const-string v5, ""

    iput-object v5, p0, Lcom/ghjicb/mcd/PackMigrationView;->status:Ljava/lang/String;

    .line 29
    iput-object v5, p0, Lcom/ghjicb/mcd/PackMigrationView;->current:Ljava/lang/String;

    const/high16 v5, -0x1000000

    .line 35
    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, -0x1

    .line 36
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p1, 0x41a00000    # 20.0f

    .line 37
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PackMigrationView;->sp(F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 38
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    const p1, -0x40403a

    .line 39
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 40
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/PackMigrationView;->sp(F)F

    move-result p0

    invoke-virtual {v2, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    const p0, -0xd9d9d4

    .line 41
    invoke-virtual {v3, p0}, Landroid/graphics/Paint;->setColor(I)V

    const p0, -0x90308d

    .line 42
    invoke-virtual {v4, p0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private dp(F)F
    .registers 2

    .line 50
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackMigrationView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private drawCentered(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V
    .registers 7

    .line 116
    invoke-virtual {p5, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p0, v0

    sub-float/2addr p3, p0

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static fit(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;
    .registers 6

    .line 105
    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_9

    return-object p0

    .line 109
    :cond_9
    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    const-string v2, "\u2026"

    if-le v0, v1, :cond_2d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpl-float v0, v0, p2

    if-lez v0, :cond_2d

    const/4 v0, 0x1

    .line 110
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_9

    .line 112
    :cond_2d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static gb(J)Ljava/lang/String;
    .registers 5

    const-wide/32 v0, 0x40000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1c

    .line 121
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f GB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 123
    :cond_1c
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.0f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private sp(F)F
    .registers 2

    .line 46
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackMigrationView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr p1, p0

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .line 72
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackMigrationView;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackMigrationView;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lcom/ghjicb/mcd/PackMigrationView;->bg:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object v8, v1

    .line 73
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackMigrationView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float v10, p1, v0

    .line 74
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackMigrationView;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const v1, 0x3ecccccd    # 0.4f

    mul-float v11, p1, v1

    .line 75
    iget-object v9, p0, Lcom/ghjicb/mcd/PackMigrationView;->title:Ljava/lang/String;

    iget-object v12, p0, Lcom/ghjicb/mcd/PackMigrationView;->titlePaint:Landroid/graphics/Paint;

    move-object v7, p0

    invoke-direct/range {v7 .. v12}, Lcom/ghjicb/mcd/PackMigrationView;->drawCentered(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 p0, 0x41f00000    # 30.0f

    .line 76
    invoke-direct {v7, p0}, Lcom/ghjicb/mcd/PackMigrationView;->dp(F)F

    move-result p0

    add-float/2addr v11, p0

    .line 77
    iget-object p0, v7, Lcom/ghjicb/mcd/PackMigrationView;->status:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    const/4 p1, 0x0

    if-nez p0, :cond_6a

    .line 78
    invoke-virtual {v7}, Lcom/ghjicb/mcd/PackMigrationView;->getWidth()I

    move-result p0

    int-to-float p0, p0

    const v1, 0x3f6147ae    # 0.88f

    mul-float/2addr p0, v1

    .line 79
    iget-object v1, v7, Lcom/ghjicb/mcd/PackMigrationView;->status:Ljava/lang/String;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v3, p1

    :goto_51
    if-ge v3, v2, :cond_6a

    aget-object v4, v1, v3

    .line 80
    iget-object v5, v7, Lcom/ghjicb/mcd/PackMigrationView;->bodyPaint:Landroid/graphics/Paint;

    invoke-static {v4, v5, p0}, Lcom/ghjicb/mcd/PackMigrationView;->fit(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;

    move-result-object v9

    iget-object v12, v7, Lcom/ghjicb/mcd/PackMigrationView;->bodyPaint:Landroid/graphics/Paint;

    invoke-direct/range {v7 .. v12}, Lcom/ghjicb/mcd/PackMigrationView;->drawCentered(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v4, 0x41b00000    # 22.0f

    .line 81
    invoke-direct {v7, v4}, Lcom/ghjicb/mcd/PackMigrationView;->dp(F)F

    move-result v4

    add-float/2addr v11, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_51

    :cond_6a
    const/high16 p0, 0x42380000    # 46.0f

    .line 84
    invoke-direct {v7, p0}, Lcom/ghjicb/mcd/PackMigrationView;->dp(F)F

    move-result p0

    add-float/2addr v11, p0

    .line 85
    invoke-virtual {v7}, Lcom/ghjicb/mcd/PackMigrationView;->getWidth()I

    move-result p0

    int-to-float p0, p0

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr p0, v1

    const/high16 v1, 0x44020000    # 520.0f

    invoke-direct {v7, v1}, Lcom/ghjicb/mcd/PackMigrationView;->dp(F)F

    move-result v1

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 86
    iget-object v1, v7, Lcom/ghjicb/mcd/PackMigrationView;->trackRect:Landroid/graphics/RectF;

    div-float/2addr p0, v0

    sub-float v0, v10, p0

    add-float/2addr p0, v10

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {v7, v2}, Lcom/ghjicb/mcd/PackMigrationView;->dp(F)F

    move-result v2

    add-float/2addr v2, v11

    invoke-virtual {v1, v0, v11, p0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 87
    iget-object p0, v7, Lcom/ghjicb/mcd/PackMigrationView;->trackRect:Landroid/graphics/RectF;

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-direct {v7, v0}, Lcom/ghjicb/mcd/PackMigrationView;->dp(F)F

    move-result v1

    invoke-direct {v7, v0}, Lcom/ghjicb/mcd/PackMigrationView;->dp(F)F

    move-result v2

    iget-object v3, v7, Lcom/ghjicb/mcd/PackMigrationView;->track:Landroid/graphics/Paint;

    invoke-virtual {v8, p0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 88
    iget-wide v1, v7, Lcom/ghjicb/mcd/PackMigrationView;->total:J

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-lez p0, :cond_b4

    iget-wide p0, v7, Lcom/ghjicb/mcd/PackMigrationView;->done:J

    const-wide/16 v3, 0x64

    mul-long/2addr p0, v3

    div-long/2addr p0, v1

    long-to-int p1, p0

    .line 89
    :cond_b4
    iget-object p0, v7, Lcom/ghjicb/mcd/PackMigrationView;->barRect:Landroid/graphics/RectF;

    iget-object v1, v7, Lcom/ghjicb/mcd/PackMigrationView;->trackRect:Landroid/graphics/RectF;

    invoke-virtual {p0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 90
    iget-object p0, v7, Lcom/ghjicb/mcd/PackMigrationView;->barRect:Landroid/graphics/RectF;

    iget-object v1, v7, Lcom/ghjicb/mcd/PackMigrationView;->trackRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, v7, Lcom/ghjicb/mcd/PackMigrationView;->trackRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    int-to-float v3, p1

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iput v1, p0, Landroid/graphics/RectF;->right:F

    .line 91
    iget-object p0, v7, Lcom/ghjicb/mcd/PackMigrationView;->barRect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    const/4 v1, 0x0

    cmpl-float p0, p0, v1

    if-lez p0, :cond_e9

    .line 92
    iget-object p0, v7, Lcom/ghjicb/mcd/PackMigrationView;->barRect:Landroid/graphics/RectF;

    invoke-direct {v7, v0}, Lcom/ghjicb/mcd/PackMigrationView;->dp(F)F

    move-result v1

    invoke-direct {v7, v0}, Lcom/ghjicb/mcd/PackMigrationView;->dp(F)F

    move-result v0

    iget-object v2, v7, Lcom/ghjicb/mcd/PackMigrationView;->bar:Landroid/graphics/Paint;

    invoke-virtual {v8, p0, v1, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_e9
    const/high16 p0, 0x42080000    # 34.0f

    .line 94
    invoke-direct {v7, p0}, Lcom/ghjicb/mcd/PackMigrationView;->dp(F)F

    move-result p0

    add-float/2addr v11, p0

    .line 95
    iget-wide v0, v7, Lcom/ghjicb/mcd/PackMigrationView;->done:J

    invoke-static {v0, v1}, Lcom/ghjicb/mcd/PackMigrationView;->gb(J)Ljava/lang/String;

    move-result-object p0

    iget-wide v0, v7, Lcom/ghjicb/mcd/PackMigrationView;->total:J

    invoke-static {v0, v1}, Lcom/ghjicb/mcd/PackMigrationView;->gb(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "%\u3000"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " / "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 96
    iget-object v12, v7, Lcom/ghjicb/mcd/PackMigrationView;->bodyPaint:Landroid/graphics/Paint;

    invoke-direct/range {v7 .. v12}, Lcom/ghjicb/mcd/PackMigrationView;->drawCentered(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 97
    iget-object p0, v7, Lcom/ghjicb/mcd/PackMigrationView;->current:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_147

    const/high16 p0, 0x41d00000    # 26.0f

    .line 98
    invoke-direct {v7, p0}, Lcom/ghjicb/mcd/PackMigrationView;->dp(F)F

    move-result p0

    add-float/2addr v11, p0

    .line 99
    iget-object p0, v7, Lcom/ghjicb/mcd/PackMigrationView;->current:Ljava/lang/String;

    iget-object p1, v7, Lcom/ghjicb/mcd/PackMigrationView;->bodyPaint:Landroid/graphics/Paint;

    invoke-virtual {v7}, Lcom/ghjicb/mcd/PackMigrationView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v1

    invoke-static {p0, p1, v0}, Lcom/ghjicb/mcd/PackMigrationView;->fit(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;

    move-result-object v9

    iget-object v12, v7, Lcom/ghjicb/mcd/PackMigrationView;->bodyPaint:Landroid/graphics/Paint;

    invoke-direct/range {v7 .. v12}, Lcom/ghjicb/mcd/PackMigrationView;->drawCentered(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_147
    return-void
.end method

.method setProgress(JJLjava/lang/String;)V
    .registers 6

    .line 64
    iput-wide p1, p0, Lcom/ghjicb/mcd/PackMigrationView;->done:J

    .line 65
    iput-wide p3, p0, Lcom/ghjicb/mcd/PackMigrationView;->total:J

    if-nez p5, :cond_8

    .line 66
    const-string p5, ""

    :cond_8
    iput-object p5, p0, Lcom/ghjicb/mcd/PackMigrationView;->current:Ljava/lang/String;

    .line 67
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackMigrationView;->invalidate()V

    return-void
.end method

.method setStatus(Ljava/lang/String;)V
    .registers 2

    .line 59
    iput-object p1, p0, Lcom/ghjicb/mcd/PackMigrationView;->status:Ljava/lang/String;

    .line 60
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackMigrationView;->invalidate()V

    return-void
.end method

.method setTitleText(Ljava/lang/String;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcom/ghjicb/mcd/PackMigrationView;->title:Ljava/lang/String;

    .line 55
    invoke-virtual {p0}, Lcom/ghjicb/mcd/PackMigrationView;->invalidate()V

    return-void
.end method
