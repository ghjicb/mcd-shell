.class final Lcom/ghjicb/mcd/PadLayout;
.super Ljava/lang/Object;
.source "PadLayout.java"


# static fields
.field private static final HEADER:Ljava/lang/String; = "v1"

.field static final SCALE_MAX:F = 3.0f

.field static final SCALE_MIN:F = 0.5f

.field static final SKIN_MAX:F = 3.0f

.field static final SKIN_MIN:F = 0.1f

.field static final X_MAX:F = 0.98f

.field static final X_MIN:F = 0.02f

.field static final Y_MAX:F = 0.96f

.field static final Y_MIN:F = 0.04f


# instance fields
.field private final items:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .registers 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    return-void
.end method

.method static clamp(FFF)F
    .registers 4

    .line 117
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_a

    cmpg-float v0, p0, p1

    if-gez v0, :cond_b

    :cond_a
    return p1

    :cond_b
    cmpl-float p1, p0, p2

    if-lez p1, :cond_10

    return p2

    :cond_10
    return p0
.end method

.method static empty()Lcom/ghjicb/mcd/PadLayout;
    .registers 1

    .line 38
    new-instance v0, Lcom/ghjicb/mcd/PadLayout;

    invoke-direct {v0}, Lcom/ghjicb/mcd/PadLayout;-><init>()V

    return-object v0
.end method

.method private static fmt(F)Ljava/lang/String;
    .registers 3

    .line 136
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.4f"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static parse(Ljava/lang/String;)Lcom/ghjicb/mcd/PadLayout;
    .registers 14

    .line 142
    new-instance v0, Lcom/ghjicb/mcd/PadLayout;

    invoke-direct {v0}, Lcom/ghjicb/mcd/PadLayout;-><init>()V

    if-eqz p0, :cond_7e

    .line 143
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7e

    .line 144
    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v6, p0

    const/4 v7, 0x0

    move v8, v7

    :goto_16
    if-ge v8, v6, :cond_7e

    aget-object v1, p0, v8

    .line 145
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 146
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7b

    const-string v2, "v1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7b

    .line 147
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 148
    array-length v2, v1

    const/4 v3, 0x3

    if-lt v2, v3, :cond_7b

    .line 149
    aget-object v2, v1, v7

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 150
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7b

    const/4 v4, 0x1

    .line 152
    :try_start_43
    aget-object v4, v1, v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const/4 v5, 0x2

    .line 153
    aget-object v5, v1, v5

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    .line 157
    array-length v9, v1

    const/4 v10, 0x4

    const/high16 v11, 0x3f800000    # 1.0f

    if-ne v9, v10, :cond_5d

    .line 159
    aget-object v1, v1, v3

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    goto :goto_72

    .line 160
    :cond_5d
    array-length v9, v1

    const/4 v12, 0x5

    if-lt v9, v12, :cond_71

    .line 161
    aget-object v3, v1, v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    .line 162
    aget-object v1, v1, v10

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v11

    move-object v1, v2

    move v2, v4

    move v4, v3

    goto :goto_76

    :cond_71
    const/4 v1, 0x0

    :goto_72
    move v3, v4

    move v4, v1

    move-object v1, v2

    move v2, v3

    :goto_76
    move v3, v5

    move v5, v11

    .line 164
    invoke-virtual/range {v0 .. v5}, Lcom/ghjicb/mcd/PadLayout;->put(Ljava/lang/String;FFFF)V
    :try_end_7b
    .catch Ljava/lang/NumberFormatException; {:try_start_43 .. :try_end_7b} :catch_7b

    :catch_7b
    :cond_7b
    add-int/lit8 v8, v8, 0x1

    goto :goto_16

    :cond_7e
    return-object v0
.end method


# virtual methods
.method copy()Lcom/ghjicb/mcd/PadLayout;
    .registers 13

    .line 43
    new-instance v0, Lcom/ghjicb/mcd/PadLayout;

    invoke-direct {v0}, Lcom/ghjicb/mcd/PadLayout;-><init>()V

    .line 44
    iget-object p0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 45
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 46
    iget-object v3, v0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v4, 0x0

    aget v5, v2, v4

    const/4 v6, 0x1

    aget v7, v2, v6

    const/4 v8, 0x2

    aget v9, v2, v8

    const/4 v10, 0x3

    aget v2, v2, v10

    const/4 v11, 0x4

    new-array v11, v11, [F

    aput v5, v11, v4

    aput v7, v11, v6

    aput v9, v11, v8

    aput v2, v11, v10

    invoke-interface {v3, v1, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    :cond_44
    return-object v0
.end method

.method encode()Ljava/lang/String;
    .registers 6

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "v1"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 126
    iget-object p0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_71

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 127
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    const/16 v3, 0x3b

    .line 128
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v4, 0x0

    aget v4, v2, v4

    .line 129
    invoke-static {v4}, Lcom/ghjicb/mcd/PadLayout;->fmt(F)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v4, 0x1

    aget v4, v2, v4

    invoke-static {v4}, Lcom/ghjicb/mcd/PadLayout;->fmt(F)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v4, 0x2

    aget v4, v2, v4

    .line 130
    invoke-static {v4}, Lcom/ghjicb/mcd/PadLayout;->fmt(F)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v3, 0x3

    aget v2, v2, v3

    invoke-static {v2}, Lcom/ghjicb/mcd/PadLayout;->fmt(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_11

    .line 132
    :cond_71
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method fx(Ljava/lang/String;F)F
    .registers 3

    .line 70
    iget-object p0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    if-nez p0, :cond_b

    return p2

    :cond_b
    const/4 p1, 0x0

    .line 71
    aget p0, p0, p1

    return p0
.end method

.method fy(Ljava/lang/String;F)F
    .registers 3

    .line 75
    iget-object p0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    if-nez p0, :cond_b

    return p2

    :cond_b
    const/4 p1, 0x1

    .line 76
    aget p0, p0, p1

    return p0
.end method

.method get(Ljava/lang/String;)[F
    .registers 4

    .line 65
    iget-object p0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return-object p0

    :cond_c
    const/4 p1, 0x2

    .line 66
    new-array p1, p1, [F

    const/4 v0, 0x0

    aget v1, p0, v0

    aput v1, p1, v0

    const/4 v0, 0x1

    aget p0, p0, v0

    aput p0, p1, v0

    return-object p1
.end method

.method has(Ljava/lang/String;)Z
    .registers 2

    .line 60
    iget-object p0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method isEmpty()Z
    .registers 1

    .line 52
    iget-object p0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    return p0
.end method

.method put(Ljava/lang/String;FF)V
    .registers 12

    .line 92
    iget-object v0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    if-nez v0, :cond_10

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    move v6, v0

    move v7, v1

    goto :goto_18

    :cond_10
    const/4 v1, 0x2

    .line 93
    aget v1, v0, v1

    const/4 v2, 0x3

    aget v0, v0, v2

    move v7, v0

    move v6, v1

    :goto_18
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v2 .. v7}, Lcom/ghjicb/mcd/PadLayout;->put(Ljava/lang/String;FFFF)V

    return-void
.end method

.method put(Ljava/lang/String;FFFF)V
    .registers 10

    .line 109
    iget-object p0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    const/4 v0, 0x0

    cmpg-float v1, p2, v0

    const/high16 v2, -0x40800000    # -1.0f

    if-gez v1, :cond_b

    move p2, v2

    goto :goto_15

    :cond_b
    const v1, 0x3ca3d70a    # 0.02f

    const v3, 0x3f7ae148    # 0.98f

    .line 110
    invoke-static {p2, v1, v3}, Lcom/ghjicb/mcd/PadLayout;->clamp(FFF)F

    move-result p2

    :goto_15
    cmpg-float v1, p3, v0

    if-ltz v1, :cond_23

    const v1, 0x3d23d70a    # 0.04f

    const v2, 0x3f75c28f    # 0.96f

    .line 111
    invoke-static {p3, v1, v2}, Lcom/ghjicb/mcd/PadLayout;->clamp(FFF)F

    move-result v2

    :cond_23
    cmpg-float p3, p4, v0

    const/high16 v1, 0x40400000    # 3.0f

    if-lez p3, :cond_2f

    const/high16 p3, 0x3f000000    # 0.5f

    .line 112
    invoke-static {p4, p3, v1}, Lcom/ghjicb/mcd/PadLayout;->clamp(FFF)F

    move-result v0

    :cond_2f
    const p3, 0x3dcccccd    # 0.1f

    .line 113
    invoke-static {p5, p3, v1}, Lcom/ghjicb/mcd/PadLayout;->clamp(FFF)F

    move-result p3

    const/4 p4, 0x4

    new-array p4, p4, [F

    const/4 p5, 0x0

    aput p2, p4, p5

    const/4 p2, 0x1

    aput v2, p4, p2

    const/4 p2, 0x2

    aput v0, p4, p2

    const/4 p2, 0x3

    aput p3, p4, p2

    .line 109
    invoke-interface {p0, p1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method putScale(Ljava/lang/String;F)V
    .registers 12

    .line 98
    iget-object v0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    if-nez v0, :cond_12

    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    move v5, v0

    move v6, v5

    move v8, v1

    goto :goto_1e

    :cond_12
    const/4 v1, 0x0

    .line 99
    aget v1, v0, v1

    const/4 v2, 0x1

    aget v2, v0, v2

    const/4 v3, 0x3

    aget v0, v0, v3

    move v8, v0

    move v5, v1

    move v6, v2

    :goto_1e
    move-object v3, p0

    move-object v4, p1

    move v7, p2

    invoke-virtual/range {v3 .. v8}, Lcom/ghjicb/mcd/PadLayout;->put(Ljava/lang/String;FFFF)V

    return-void
.end method

.method putSkin(Ljava/lang/String;F)V
    .registers 12

    .line 104
    iget-object v0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    if-nez v0, :cond_11

    const/high16 v0, -0x40800000    # -1.0f

    const/4 v1, 0x0

    move v5, v0

    move v6, v5

    move v7, v1

    goto :goto_1d

    :cond_11
    const/4 v1, 0x0

    .line 105
    aget v1, v0, v1

    const/4 v2, 0x1

    aget v2, v0, v2

    const/4 v3, 0x2

    aget v0, v0, v3

    move v7, v0

    move v5, v1

    move v6, v2

    :goto_1d
    move-object v3, p0

    move-object v4, p1

    move v8, p2

    invoke-virtual/range {v3 .. v8}, Lcom/ghjicb/mcd/PadLayout;->put(Ljava/lang/String;FFFF)V

    return-void
.end method

.method scale(Ljava/lang/String;)F
    .registers 2

    .line 81
    iget-object p0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return p0

    :cond_c
    const/4 p1, 0x2

    .line 82
    aget p0, p0, p1

    return p0
.end method

.method size()I
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method skinScale(Ljava/lang/String;)F
    .registers 2

    .line 86
    iget-object p0, p0, Lcom/ghjicb/mcd/PadLayout;->items:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    if-nez p0, :cond_d

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_d
    const/4 p1, 0x3

    .line 87
    aget p0, p0, p1

    return p0
.end method
