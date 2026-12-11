.class Lcom/ghjicb/mcd/GameActivity$5;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Landroid/hardware/input/InputManager$InputDeviceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ghjicb/mcd/GameActivity;->startControllerWatch()V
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

    .line 450
    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$5;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInputDeviceAdded(I)V
    .registers 2

    .line 451
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$5;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$mrescanControllers(Lcom/ghjicb/mcd/GameActivity;)V

    return-void
.end method

.method public onInputDeviceChanged(I)V
    .registers 2

    .line 453
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$5;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$mrescanControllers(Lcom/ghjicb/mcd/GameActivity;)V

    return-void
.end method

.method public onInputDeviceRemoved(I)V
    .registers 2

    .line 452
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$5;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$mrescanControllers(Lcom/ghjicb/mcd/GameActivity;)V

    return-void
.end method
