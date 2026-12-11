.class Lcom/ghjicb/mcd/GameActivity$8$1$2;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ghjicb/mcd/GameActivity$8$1;->onProgress(JJLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/ghjicb/mcd/GameActivity$8$1;

.field final synthetic val$current:Ljava/lang/String;

.field final synthetic val$done:J

.field final synthetic val$total:J


# direct methods
.method constructor <init>(Lcom/ghjicb/mcd/GameActivity$8$1;JJLjava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1110
    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$8$1$2;->this$2:Lcom/ghjicb/mcd/GameActivity$8$1;

    iput-wide p2, p0, Lcom/ghjicb/mcd/GameActivity$8$1$2;->val$done:J

    iput-wide p4, p0, Lcom/ghjicb/mcd/GameActivity$8$1$2;->val$total:J

    iput-object p6, p0, Lcom/ghjicb/mcd/GameActivity$8$1$2;->val$current:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1113
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$8$1$2;->this$2:Lcom/ghjicb/mcd/GameActivity$8$1;

    iget-object v0, v0, Lcom/ghjicb/mcd/GameActivity$8$1;->this$1:Lcom/ghjicb/mcd/GameActivity$8;

    iget-object v0, v0, Lcom/ghjicb/mcd/GameActivity$8;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetmigration(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PackMigrationView;

    move-result-object v1

    iget-wide v2, p0, Lcom/ghjicb/mcd/GameActivity$8$1$2;->val$done:J

    iget-wide v4, p0, Lcom/ghjicb/mcd/GameActivity$8$1$2;->val$total:J

    iget-object v6, p0, Lcom/ghjicb/mcd/GameActivity$8$1$2;->val$current:Ljava/lang/String;

    invoke-virtual/range {v1 .. v6}, Lcom/ghjicb/mcd/PackMigrationView;->setProgress(JJLjava/lang/String;)V

    return-void
.end method
