.class Lcom/ghjicb/mcd/GameActivity$8$1;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Lcom/ghjicb/mcd/PackInstaller$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ghjicb/mcd/GameActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ghjicb/mcd/GameActivity$8;


# direct methods
.method constructor <init>(Lcom/ghjicb/mcd/GameActivity$8;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1096
    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$8$1;->this$1:Lcom/ghjicb/mcd/GameActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessage(Ljava/lang/String;)V
    .registers 4

    .line 1099
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pack: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "McdShell"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$8$1;->this$1:Lcom/ghjicb/mcd/GameActivity$8;

    iget-object v0, v0, Lcom/ghjicb/mcd/GameActivity$8;->this$0:Lcom/ghjicb/mcd/GameActivity;

    new-instance v1, Lcom/ghjicb/mcd/GameActivity$8$1$1;

    invoke-direct {v1, p0, p1}, Lcom/ghjicb/mcd/GameActivity$8$1$1;-><init>(Lcom/ghjicb/mcd/GameActivity$8$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProgress(JJLjava/lang/String;)V
    .registers 14

    .line 1110
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$8$1;->this$1:Lcom/ghjicb/mcd/GameActivity$8;

    iget-object v0, v0, Lcom/ghjicb/mcd/GameActivity$8;->this$0:Lcom/ghjicb/mcd/GameActivity;

    new-instance v1, Lcom/ghjicb/mcd/GameActivity$8$1$2;

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/ghjicb/mcd/GameActivity$8$1$2;-><init>(Lcom/ghjicb/mcd/GameActivity$8$1;JJLjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/GameActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
