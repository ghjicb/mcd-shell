.class Lcom/ghjicb/mcd/FpsOverlay$1;
.super Ljava/lang/Object;
.source "FpsOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ghjicb/mcd/FpsOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ghjicb/mcd/FpsOverlay;


# direct methods
.method constructor <init>(Lcom/ghjicb/mcd/FpsOverlay;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 31
    iput-object p1, p0, Lcom/ghjicb/mcd/FpsOverlay$1;->this$0:Lcom/ghjicb/mcd/FpsOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 34
    iget-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay$1;->this$0:Lcom/ghjicb/mcd/FpsOverlay;

    invoke-static {v0}, Lcom/ghjicb/mcd/FpsOverlay;->-$$Nest$fgetrunning(Lcom/ghjicb/mcd/FpsOverlay;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 35
    :cond_9
    iget-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay$1;->this$0:Lcom/ghjicb/mcd/FpsOverlay;

    invoke-static {v0}, Lcom/ghjicb/mcd/FpsOverlay;->-$$Nest$msample(Lcom/ghjicb/mcd/FpsOverlay;)V

    .line 36
    iget-object v0, p0, Lcom/ghjicb/mcd/FpsOverlay$1;->this$0:Lcom/ghjicb/mcd/FpsOverlay;

    invoke-static {v0}, Lcom/ghjicb/mcd/FpsOverlay;->-$$Nest$fgethandler(Lcom/ghjicb/mcd/FpsOverlay;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
