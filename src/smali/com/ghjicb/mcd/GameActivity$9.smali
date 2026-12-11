.class synthetic Lcom/ghjicb/mcd/GameActivity$9;
.super Ljava/lang/Object;
.source "GameActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ghjicb/mcd/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$ghjicb$mcd$PackInstaller$Result:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1132
    invoke-static {}, Lcom/ghjicb/mcd/PackInstaller$Result;->values()[Lcom/ghjicb/mcd/PackInstaller$Result;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/ghjicb/mcd/GameActivity$9;->$SwitchMap$com$ghjicb$mcd$PackInstaller$Result:[I

    :try_start_9
    sget-object v1, Lcom/ghjicb/mcd/PackInstaller$Result;->DONE:Lcom/ghjicb/mcd/PackInstaller$Result;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/PackInstaller$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/ghjicb/mcd/GameActivity$9;->$SwitchMap$com$ghjicb$mcd$PackInstaller$Result:[I

    sget-object v1, Lcom/ghjicb/mcd/PackInstaller$Result;->SKIPPED:Lcom/ghjicb/mcd/PackInstaller$Result;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/PackInstaller$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/ghjicb/mcd/GameActivity$9;->$SwitchMap$com$ghjicb$mcd$PackInstaller$Result:[I

    sget-object v1, Lcom/ghjicb/mcd/PackInstaller$Result;->NO_SPACE:Lcom/ghjicb/mcd/PackInstaller$Result;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/PackInstaller$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/ghjicb/mcd/GameActivity$9;->$SwitchMap$com$ghjicb$mcd$PackInstaller$Result:[I

    sget-object v1, Lcom/ghjicb/mcd/PackInstaller$Result;->SOURCE_MISSING:Lcom/ghjicb/mcd/PackInstaller$Result;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/PackInstaller$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/ghjicb/mcd/GameActivity$9;->$SwitchMap$com$ghjicb$mcd$PackInstaller$Result:[I

    sget-object v1, Lcom/ghjicb/mcd/PackInstaller$Result;->SOURCE_EMPTY:Lcom/ghjicb/mcd/PackInstaller$Result;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/PackInstaller$Result;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    return-void
.end method
