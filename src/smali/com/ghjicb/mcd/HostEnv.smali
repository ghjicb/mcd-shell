.class final Lcom/ghjicb/mcd/HostEnv;
.super Ljava/lang/Object;
.source "HostEnv.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static normalizePin(I)I
    .registers 2

    const/16 v0, 0x78

    if-eq p0, v0, :cond_d

    const/16 v0, 0x3c

    if-eq p0, v0, :cond_d

    const/16 v0, 0x1e

    if-eq p0, v0, :cond_d

    const/4 p0, 0x0

    :cond_d
    return p0
.end method

.method static rows(ILjava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 36
    invoke-static {p0}, Lcom/ghjicb/mcd/HostEnv;->normalizePin(I)I

    move-result p0

    if-lez p0, :cond_1d

    .line 37
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DM_FPS_PIN="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1d
    const/16 v1, 0x78

    if-ne p0, v1, :cond_30

    .line 41
    const-string p0, "DM_FPS_ALLOW_120=1"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 42
    const-string p0, "DM_PRESENT_HZ=120"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    const-string p0, "DM_VSYNC_HZ=120"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_30
    if-eqz p1, :cond_4a

    .line 45
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4a

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "DM_VK_DRIVER="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    :cond_4a
    const-string p0, "DM_NVN_CPU_TEX2D_FIRST_USE=1"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    const-string p0, "DM_VK_MT_REPLAY=1"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method
