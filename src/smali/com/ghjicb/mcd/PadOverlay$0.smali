.class public final synthetic Lcom/ghjicb/mcd/PadOverlay$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ghjicb/mcd/PadOverlay;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/ghjicb/mcd/PadOverlay;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ghjicb/mcd/PadOverlay$0;->f$0:Lcom/ghjicb/mcd/PadOverlay;

    iput-wide p2, p0, Lcom/ghjicb/mcd/PadOverlay$0;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/ghjicb/mcd/PadOverlay$0;->f$0:Lcom/ghjicb/mcd/PadOverlay;

    iget-wide v1, p0, Lcom/ghjicb/mcd/PadOverlay$0;->f$1:J

    invoke-virtual {v0, v1, v2}, Lcom/ghjicb/mcd/PadOverlay;->lambda$tapPress$0$com-ghjicb-mcd-PadOverlay(J)V

    return-void
.end method
