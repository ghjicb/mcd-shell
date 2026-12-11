.class public final synthetic Lcom/ghjicb/mcd/GameActivity$11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# instance fields
.field public final synthetic f$0:Lcom/ghjicb/mcd/GameActivity;

.field public final synthetic f$1:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method public synthetic constructor <init>(Lcom/ghjicb/mcd/GameActivity;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$11;->f$0:Lcom/ghjicb/mcd/GameActivity;

    iput-object p2, p0, Lcom/ghjicb/mcd/GameActivity$11;->f$1:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-void
.end method


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$11;->f$0:Lcom/ghjicb/mcd/GameActivity;

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$11;->f$1:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-virtual {v0, p0, p1, p2}, Lcom/ghjicb/mcd/GameActivity;->lambda$installCrashLog$4$com-ghjicb-mcd-GameActivity(Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method
