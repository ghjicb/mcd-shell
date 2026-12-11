.class public final synthetic Lcom/ghjicb/mcd/GameActivity$14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ghjicb/mcd/GameActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/ghjicb/mcd/GameActivity;ILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$14;->f$0:Lcom/ghjicb/mcd/GameActivity;

    iput p2, p0, Lcom/ghjicb/mcd/GameActivity$14;->f$1:I

    iput-object p3, p0, Lcom/ghjicb/mcd/GameActivity$14;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$14;->f$0:Lcom/ghjicb/mcd/GameActivity;

    iget v1, p0, Lcom/ghjicb/mcd/GameActivity$14;->f$1:I

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$14;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Lcom/ghjicb/mcd/GameActivity;->lambda$queueLifecycle$2$com-ghjicb-mcd-GameActivity(ILjava/lang/String;)V

    return-void
.end method
