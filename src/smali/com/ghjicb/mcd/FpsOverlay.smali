.class final Lcom/ghjicb/mcd/FpsOverlay;
.super Landroid/view/View;
.source "FpsOverlay.java"


# static fields
.field private static final PERIOD_MS:J = 0x1f4L

.field private static final TAG:Ljava/lang/String; = "McdFps"


# instance fields
.field private fps:D

.field private final handler:Landroid/os/Handler;

.field private prev:[J

.field private running:Z

.field private final text:Landroid/graphics/Paint;

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method static bridge synthetic -$$Nest$fgethandler(Lcom/ghjicb/mcd/FpsOverlay;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/ghjicb/mcd/FpsOverlay;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrunning(Lcom/ghjicb/mcd/FpsOverlay;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/ghjicb/mcd/FpsOverlay;->running:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$msample(Lcom/ghjicb/mcd/FpsOverlay;)V
    .registers 1

    invoke-direct {p0}, Lcom/ghjicb/mcd/FpsOverlay;->sample()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 41
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/ghjicb/mcd/FpsOverlay;->text:Landroid/graphics/Paint;

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->handler:Landroid/os/Handler;

    .line 31
    new-instance v0, Lcom/ghjicb/mcd/FpsOverlay$1;

    invoke-direct {v0, p0}, Lcom/ghjicb/mcd/FpsOverlay$1;-><init>(Lcom/ghjicb/mcd/FpsOverlay;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->tick:Ljava/lang/Runnable;

    .line 42
    invoke-virtual {p0}, Lcom/ghjicb/mcd/FpsOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/16 v1, -0xd50

    .line 43
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41700000    # 15.0f

    mul-float/2addr v1, v0

    .line 44
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 45
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v0, v2

    const/high16 v2, -0x1000000

    const/4 v3, 0x0

    .line 46
    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    const/4 p1, 0x0

    .line 47
    invoke-virtual {p0, p1}, Lcom/ghjicb/mcd/FpsOverlay;->setClickable(Z)V

    .line 48
    invoke-virtual {p0, p1}, Lcom/ghjicb/mcd/FpsOverlay;->setFocusable(Z)V

    return-void
.end method

.method private sample()V
    .registers 4

    .line 74
    :try_start_0
    invoke-static {}, Lcom/nx/android/game/Native;->perfSample()[J

    move-result-object v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_12

    .line 84
    iget-object v1, p0, Lcom/ghjicb/mcd/FpsOverlay;->prev:[J

    invoke-static {v1, v0}, Lcom/ghjicb/mcd/PerfSample;->fps([J[J)D

    move-result-wide v1

    iput-wide v1, p0, Lcom/ghjicb/mcd/FpsOverlay;->fps:D

    .line 85
    iput-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->prev:[J

    .line 86
    invoke-virtual {p0}, Lcom/ghjicb/mcd/FpsOverlay;->invalidate()V

    return-void

    :catchall_12
    move-exception v0

    .line 77
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "perfSample unavailable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "McdFps"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->running:Z

    const-wide/16 v0, 0x0

    .line 79
    iput-wide v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->fps:D

    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->prev:[J

    .line 81
    invoke-virtual {p0}, Lcom/ghjicb/mcd/FpsOverlay;->invalidate()V

    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 3

    .line 91
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 92
    iget-boolean v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->running:Z

    if-eqz v0, :cond_15

    .line 93
    iget-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ghjicb/mcd/FpsOverlay;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 94
    iget-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/ghjicb/mcd/FpsOverlay;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_15
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 100
    iget-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ghjicb/mcd/FpsOverlay;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 101
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 106
    iget-boolean v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->running:Z

    if-nez v0, :cond_5

    return-void

    .line 107
    :cond_5
    invoke-virtual {p0}, Lcom/ghjicb/mcd/FpsOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v0, v1

    .line 109
    iget-object v1, p0, Lcom/ghjicb/mcd/FpsOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v1

    add-float/2addr v1, v0

    .line 110
    iget-wide v2, p0, Lcom/ghjicb/mcd/FpsOverlay;->fps:D

    invoke-static {v2, v3}, Lcom/ghjicb/mcd/PerfSample;->label(D)Ljava/lang/String;

    move-result-object v2

    .line 111
    invoke-virtual {p0}, Lcom/ghjicb/mcd/FpsOverlay;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v0

    iget-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    sub-float/2addr v3, v0

    .line 112
    iget-object p0, p0, Lcom/ghjicb/mcd/FpsOverlay;->text:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p0, 0x0

    return p0
.end method

.method readoutOn()Z
    .registers 1

    .line 68
    iget-boolean p0, p0, Lcom/ghjicb/mcd/FpsOverlay;->running:Z

    return p0
.end method

.method setReadout(Z)V
    .registers 5

    .line 53
    iget-boolean v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->running:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 54
    :cond_5
    iput-boolean p1, p0, Lcom/ghjicb/mcd/FpsOverlay;->running:Z

    .line 55
    iget-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ghjicb/mcd/FpsOverlay;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    if-eqz p1, :cond_1f

    .line 57
    iput-object v2, p0, Lcom/ghjicb/mcd/FpsOverlay;->prev:[J

    .line 58
    iput-wide v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->fps:D

    .line 59
    iget-object p1, p0, Lcom/ghjicb/mcd/FpsOverlay;->handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_23

    .line 61
    :cond_1f
    iput-object v2, p0, Lcom/ghjicb/mcd/FpsOverlay;->prev:[J

    .line 62
    iput-wide v0, p0, Lcom/ghjicb/mcd/FpsOverlay;->fps:D

    .line 64
    :goto_23
    invoke-virtual {p0}, Lcom/ghjicb/mcd/FpsOverlay;->invalidate()V

    return-void
.end method
