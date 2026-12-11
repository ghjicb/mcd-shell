.class Lcom/ghjicb/mcd/GameActivity$3;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Lcom/ghjicb/mcd/PadOverlay$Callbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ghjicb/mcd/GameActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 265
    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$3;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onControlDown(Ljava/lang/String;I)V
    .registers 3

    .line 268
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$3;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0, p1, p2}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$mrumbleTap(Lcom/ghjicb/mcd/GameActivity;Ljava/lang/String;I)V

    return-void
.end method

.method public onSelect(Ljava/lang/String;I)V
    .registers 3

    .line 273
    iget-object p2, p0, Lcom/ghjicb/mcd/GameActivity$3;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p2}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;

    move-result-object p2

    if-eqz p2, :cond_1d

    iget-object p2, p0, Lcom/ghjicb/mcd/GameActivity$3;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p2}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;

    move-result-object p2

    invoke-virtual {p2}, Lcom/ghjicb/mcd/LayoutEditor;->getVisibility()I

    move-result p2

    if-nez p2, :cond_1d

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$3;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/ghjicb/mcd/LayoutEditor;->setSelected(Ljava/lang/String;)V

    :cond_1d
    return-void
.end method
