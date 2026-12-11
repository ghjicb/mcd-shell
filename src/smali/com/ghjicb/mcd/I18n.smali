.class public final Lcom/ghjicb/mcd/I18n;
.super Ljava/lang/Object;
.source "I18n.java"


# static fields
.field public static final sChinese:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    .line 13
    :try_start_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_13

    .line 14
    const-string v2, "zh"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_14

    if-nez v1, :cond_14

    :cond_13
    const/4 v0, 0x0

    .line 18
    :catchall_14
    :cond_14
    sput-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
