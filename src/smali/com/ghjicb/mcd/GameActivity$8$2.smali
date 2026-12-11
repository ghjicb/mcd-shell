.class Lcom/ghjicb/mcd/GameActivity$8$2;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$settled:Lcom/ghjicb/mcd/PackInstaller$Result;


# direct methods
.method constructor <init>(Lcom/ghjicb/mcd/GameActivity$8;Lcom/ghjicb/mcd/PackInstaller$Result;)V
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

    .line 1121
    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$8$2;->this$1:Lcom/ghjicb/mcd/GameActivity$8;

    iput-object p2, p0, Lcom/ghjicb/mcd/GameActivity$8$2;->val$settled:Lcom/ghjicb/mcd/PackInstaller$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1124
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$8$2;->this$1:Lcom/ghjicb/mcd/GameActivity$8;

    iget-object v0, v0, Lcom/ghjicb/mcd/GameActivity$8;->this$0:Lcom/ghjicb/mcd/GameActivity;

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity$8$2;->val$settled:Lcom/ghjicb/mcd/PackInstaller$Result;

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$8$2;->this$1:Lcom/ghjicb/mcd/GameActivity$8;

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$8;->val$target:Ljava/io/File;

    invoke-static {v0, v1, p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$monPackResult(Lcom/ghjicb/mcd/GameActivity;Lcom/ghjicb/mcd/PackInstaller$Result;Ljava/io/File;)V

    return-void
.end method
