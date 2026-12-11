.class public final enum Lcom/ghjicb/mcd/PackInstaller$Result;
.super Ljava/lang/Enum;
.source "PackInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ghjicb/mcd/PackInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Result"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ghjicb/mcd/PackInstaller$Result;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ghjicb/mcd/PackInstaller$Result;

.field public static final enum DONE:Lcom/ghjicb/mcd/PackInstaller$Result;

.field public static final enum FAILED:Lcom/ghjicb/mcd/PackInstaller$Result;

.field public static final enum NO_SPACE:Lcom/ghjicb/mcd/PackInstaller$Result;

.field public static final enum SKIPPED:Lcom/ghjicb/mcd/PackInstaller$Result;

.field public static final enum SOURCE_EMPTY:Lcom/ghjicb/mcd/PackInstaller$Result;

.field public static final enum SOURCE_MISSING:Lcom/ghjicb/mcd/PackInstaller$Result;


# direct methods
.method private static synthetic $values()[Lcom/ghjicb/mcd/PackInstaller$Result;
    .registers 6

    .line 49
    sget-object v0, Lcom/ghjicb/mcd/PackInstaller$Result;->SKIPPED:Lcom/ghjicb/mcd/PackInstaller$Result;

    sget-object v1, Lcom/ghjicb/mcd/PackInstaller$Result;->DONE:Lcom/ghjicb/mcd/PackInstaller$Result;

    sget-object v2, Lcom/ghjicb/mcd/PackInstaller$Result;->SOURCE_MISSING:Lcom/ghjicb/mcd/PackInstaller$Result;

    sget-object v3, Lcom/ghjicb/mcd/PackInstaller$Result;->SOURCE_EMPTY:Lcom/ghjicb/mcd/PackInstaller$Result;

    sget-object v4, Lcom/ghjicb/mcd/PackInstaller$Result;->NO_SPACE:Lcom/ghjicb/mcd/PackInstaller$Result;

    sget-object v5, Lcom/ghjicb/mcd/PackInstaller$Result;->FAILED:Lcom/ghjicb/mcd/PackInstaller$Result;

    filled-new-array/range {v0 .. v5}, [Lcom/ghjicb/mcd/PackInstaller$Result;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 51
    new-instance v0, Lcom/ghjicb/mcd/PackInstaller$Result;

    const-string v1, "SKIPPED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ghjicb/mcd/PackInstaller$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ghjicb/mcd/PackInstaller$Result;->SKIPPED:Lcom/ghjicb/mcd/PackInstaller$Result;

    .line 53
    new-instance v0, Lcom/ghjicb/mcd/PackInstaller$Result;

    const-string v1, "DONE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/ghjicb/mcd/PackInstaller$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ghjicb/mcd/PackInstaller$Result;->DONE:Lcom/ghjicb/mcd/PackInstaller$Result;

    .line 55
    new-instance v0, Lcom/ghjicb/mcd/PackInstaller$Result;

    const-string v1, "SOURCE_MISSING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/ghjicb/mcd/PackInstaller$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ghjicb/mcd/PackInstaller$Result;->SOURCE_MISSING:Lcom/ghjicb/mcd/PackInstaller$Result;

    .line 57
    new-instance v0, Lcom/ghjicb/mcd/PackInstaller$Result;

    const-string v1, "SOURCE_EMPTY"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/ghjicb/mcd/PackInstaller$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ghjicb/mcd/PackInstaller$Result;->SOURCE_EMPTY:Lcom/ghjicb/mcd/PackInstaller$Result;

    .line 59
    new-instance v0, Lcom/ghjicb/mcd/PackInstaller$Result;

    const-string v1, "NO_SPACE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/ghjicb/mcd/PackInstaller$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ghjicb/mcd/PackInstaller$Result;->NO_SPACE:Lcom/ghjicb/mcd/PackInstaller$Result;

    .line 61
    new-instance v0, Lcom/ghjicb/mcd/PackInstaller$Result;

    const-string v1, "FAILED"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/ghjicb/mcd/PackInstaller$Result;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ghjicb/mcd/PackInstaller$Result;->FAILED:Lcom/ghjicb/mcd/PackInstaller$Result;

    .line 49
    invoke-static {}, Lcom/ghjicb/mcd/PackInstaller$Result;->$values()[Lcom/ghjicb/mcd/PackInstaller$Result;

    move-result-object v0

    sput-object v0, Lcom/ghjicb/mcd/PackInstaller$Result;->$VALUES:[Lcom/ghjicb/mcd/PackInstaller$Result;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 49
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ghjicb/mcd/PackInstaller$Result;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 49
    const-class v0, Lcom/ghjicb/mcd/PackInstaller$Result;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ghjicb/mcd/PackInstaller$Result;

    return-object p0
.end method

.method public static values()[Lcom/ghjicb/mcd/PackInstaller$Result;
    .registers 1

    .line 49
    sget-object v0, Lcom/ghjicb/mcd/PackInstaller$Result;->$VALUES:[Lcom/ghjicb/mcd/PackInstaller$Result;

    invoke-virtual {v0}, [Lcom/ghjicb/mcd/PackInstaller$Result;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ghjicb/mcd/PackInstaller$Result;

    return-object v0
.end method
