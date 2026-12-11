.class Lcom/ghjicb/mcd/GameActivity$8$1$1;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ghjicb/mcd/GameActivity$8$1;->onMessage(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/ghjicb/mcd/GameActivity$8$1;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ghjicb/mcd/GameActivity$8$1;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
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

    .line 1100
    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$8$1$1;->this$2:Lcom/ghjicb/mcd/GameActivity$8$1;

    iput-object p2, p0, Lcom/ghjicb/mcd/GameActivity$8$1$1;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1103
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$8$1$1;->this$2:Lcom/ghjicb/mcd/GameActivity$8$1;

    iget-object v0, v0, Lcom/ghjicb/mcd/GameActivity$8$1;->this$1:Lcom/ghjicb/mcd/GameActivity$8;

    iget-object v0, v0, Lcom/ghjicb/mcd/GameActivity$8;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetmigration(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PackMigrationView;

    move-result-object v0

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$8$1$1;->val$text:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/ghjicb/mcd/PackMigrationView;->setStatus(Ljava/lang/String;)V

    return-void
.end method
