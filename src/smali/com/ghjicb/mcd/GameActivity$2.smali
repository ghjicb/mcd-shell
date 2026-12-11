.class Lcom/ghjicb/mcd/GameActivity$2;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ghjicb/mcd/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ghjicb/mcd/GameActivity;


# direct methods
.method constructor <init>(Lcom/ghjicb/mcd/GameActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$2;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 127
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$2;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    .line 128
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity$2;->this$0:Lcom/ghjicb/mcd/GameActivity;

    const/4 v2, 0x0

    if-nez v0, :cond_f

    .line 127
    invoke-static {v1, v2}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fputbootTimer(Lcom/ghjicb/mcd/GameActivity;Landroid/os/Handler;)V

    return-void

    .line 128
    :cond_f
    invoke-static {v1}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetbootRunMs(Lcom/ghjicb/mcd/GameActivity;)J

    move-result-wide v0

    iget-object v3, p0, Lcom/ghjicb/mcd/GameActivity$2;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v3}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetbootResumeAt(Lcom/ghjicb/mcd/GameActivity;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_2b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v5, p0, Lcom/ghjicb/mcd/GameActivity$2;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v5}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetbootResumeAt(Lcom/ghjicb/mcd/GameActivity;)J

    move-result-wide v5

    sub-long v5, v3, v5

    :cond_2b
    add-long/2addr v0, v5

    const-wide/16 v3, 0x61a8

    cmp-long v0, v0, v3

    .line 130
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity$2;->this$0:Lcom/ghjicb/mcd/GameActivity;

    if-ltz v0, :cond_47

    .line 129
    invoke-static {v1, v2}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fputbootTimer(Lcom/ghjicb/mcd/GameActivity;Landroid/os/Handler;)V

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$2;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setBootCover(Z)V

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$2;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$msyncPadHidden(Lcom/ghjicb/mcd/GameActivity;)V

    return-void

    .line 130
    :cond_47
    invoke-static {v1}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetbootTimer(Lcom/ghjicb/mcd/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
