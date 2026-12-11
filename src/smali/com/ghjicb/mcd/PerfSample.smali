.class final Lcom/ghjicb/mcd/PerfSample;
.super Ljava/lang/Object;
.source "PerfSample.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fps([J[J)D
    .registers 9

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_2d

    .line 25
    array-length v2, p1

    const/4 v3, 0x4

    if-lt v2, v3, :cond_2d

    if-eqz p0, :cond_2d

    .line 26
    array-length v2, p0

    if-lt v2, v3, :cond_2d

    const/4 v2, 0x2

    .line 27
    aget-wide v3, p1, v2

    aget-wide v5, p0, v2

    sub-long/2addr v3, v5

    const/4 v2, 0x3

    .line 28
    aget-wide v5, p1, v2

    aget-wide p0, p0, v2

    sub-long/2addr v5, p0

    const-wide/16 p0, 0x0

    cmp-long v2, v3, p0

    if-lez v2, :cond_2d

    cmp-long p0, v5, p0

    if-lez p0, :cond_2d

    long-to-double p0, v5

    const-wide v0, 0x41cdcd6500000000L    # 1.0E9

    mul-double/2addr p0, v0

    long-to-double v0, v3

    div-double/2addr p0, v0

    return-wide p0

    :cond_2d
    return-wide v0
.end method

.method static label(D)Ljava/lang/String;
    .registers 4

    const-wide/16 v0, 0x0

    cmpl-double v0, p0, v0

    if-gtz v0, :cond_9

    .line 41
    const-string p0, "-- fps"

    return-object p0

    .line 42
    :cond_9
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " fps"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static refreshHz([J)D
    .registers 5

    if-eqz p0, :cond_17

    .line 35
    array-length v0, p0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_17

    const/4 v0, 0x4

    aget-wide v0, p0, v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_17

    const-wide v2, 0x41cdcd6500000000L    # 1.0E9

    long-to-double v0, v0

    div-double/2addr v2, v0

    return-wide v2

    :cond_17
    const-wide/16 v0, 0x0

    return-wide v0
.end method
