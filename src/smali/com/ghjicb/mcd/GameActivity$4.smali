.class Lcom/ghjicb/mcd/GameActivity$4;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Lcom/ghjicb/mcd/LayoutEditor$Listener;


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

    .line 323
    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .registers 3

    .line 350
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v1}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ghjicb/mcd/ShellSettings;->padLayout()Lcom/ghjicb/mcd/PadLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setLayout(Lcom/ghjicb/mcd/PadLayout;)V

    .line 351
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setEditMode(Z)V

    .line 352
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ghjicb/mcd/LayoutEditor;->close()V

    .line 353
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fputlayoutSnapshot(Lcom/ghjicb/mcd/GameActivity;Lcom/ghjicb/mcd/PadLayout;)V

    .line 354
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_35

    const-string v0, "\u5df2\u53d6\u6d88\uff1a\u5e03\u5c40\u6062\u590d\u5230\u8fdb\u5165\u7f16\u8f91\u524d\u7684\u72b6\u6001"

    goto :goto_37

    :cond_35
    const-string v0, "Cancelled: layout restored to the state before editing"

    :goto_37
    invoke-static {p0, v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$mreopenPanelAfterEditor(Lcom/ghjicb/mcd/GameActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onSave()V
    .registers 4

    .line 340
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v1}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ghjicb/mcd/PadOverlay;->currentLayout()Lcom/ghjicb/mcd/PadLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/ShellSettings;->setPadLayout(Lcom/ghjicb/mcd/PadLayout;)V

    .line 341
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setEditMode(Z)V

    .line 342
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ghjicb/mcd/LayoutEditor;->close()V

    .line 343
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fputlayoutSnapshot(Lcom/ghjicb/mcd/GameActivity;Lcom/ghjicb/mcd/PadLayout;)V

    .line 344
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ghjicb/mcd/ShellSettings;->layoutLabel()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_3f

    const-string v2, "\u5df2\u4fdd\u5b58\uff1a"

    goto :goto_41

    :cond_3f
    const-string v2, "Saved: "

    :goto_41
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_4f

    const-string v1, "\uff08\u4f4d\u7f6e\u3001\u5927\u5c0f\u5df2\u6301\u4e45\u5316\uff0cPadOverlay \u7acb\u5373\u6309\u5b83\u7ed8\u5236\uff09"

    goto :goto_51

    :cond_4f
    const-string v1, "(position and size are persisted, PadOverlay draws it immediately)"

    :goto_51
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$mreopenPanelAfterEditor(Lcom/ghjicb/mcd/GameActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onScale(F)V
    .registers 3

    .line 326
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ghjicb/mcd/LayoutEditor;->selectedName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2f

    .line 327
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->selectedName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/ghjicb/mcd/PadOverlay;->setSelectedScale(Ljava/lang/String;F)V

    :cond_2f
    return-void
.end method

.method public onSkinScale(F)V
    .registers 3

    .line 333
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ghjicb/mcd/LayoutEditor;->selectedName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2f

    .line 334
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$4;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->selectedName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/ghjicb/mcd/PadOverlay;->setSelectedSkinScale(Ljava/lang/String;F)V

    :cond_2f
    return-void
.end method
