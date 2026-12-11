.class Lcom/ghjicb/mcd/GameActivity$6;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Lcom/ghjicb/mcd/SettingsPanel$Listener;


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

    .line 491
    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose()V
    .registers 1

    .line 577
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$mcloseSettings(Lcom/ghjicb/mcd/GameActivity;)V

    return-void
.end method

.method public onControllerInput(Z)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ghjicb/mcd/ShellSettings;->setControllerInput(Z)V

    if-nez p1, :cond_16

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/ghjicb/mcd/PadOverlay;->releaseControllerInputs()V

    :cond_16
    if-eqz p1, :cond_22

    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_1f

    const-string p0, "\u5df2\u5f00\uff1a\u5b9e\u4f53\u624b\u67c4\u53ef\u63a7\u5236\u6e38\u620f"

    goto :goto_21

    :cond_1f
    const-string p0, "On: physical controller can control the game"

    :goto_21
    return-object p0

    :cond_22
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_29

    const-string p0, "\u5df2\u5173\uff1a\u5b9e\u4f53\u624b\u67c4\u8f93\u5165\u5df2\u62e6\u622a"

    goto :goto_2b

    :cond_29
    const-string p0, "Off: physical controller input is blocked"

    :goto_2b
    return-object p0
.end method

.method public onEditLayout()V
    .registers 1

    .line 572
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$mopenLayoutEditor(Lcom/ghjicb/mcd/GameActivity;)V

    return-void
.end method

.method public onFpsDisplay(Z)Ljava/lang/String;
    .registers 3

    .line 527
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ghjicb/mcd/ShellSettings;->setFpsOverlay(Z)V

    .line 528
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetfpsOverlay(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/FpsOverlay;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetfpsOverlay(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/FpsOverlay;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/ghjicb/mcd/FpsOverlay;->setReadout(Z)V

    :cond_1a
    if-eqz p1, :cond_26

    .line 529
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_23

    const-string p0, "\u5df2\u5f00\uff1a\u53f3\u4e0a\u89d2\u663e\u793a\u5e27\u7387\uff0c\u6bcf 0.5 \u79d2\u5237\u65b0"

    goto :goto_25

    :cond_23
    const-string p0, "On: FPS shown at the top-right, refreshed every 0.5 s"

    :goto_25
    return-object p0

    :cond_26
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_2d

    const-string p0, "\u5df2\u5173\uff1a\u89d2\u6807\u9690\u85cf"

    goto :goto_2f

    :cond_2d
    const-string p0, "Off: badge hidden"

    :goto_2f
    return-object p0
.end method

.method public onFpsPin(I)Ljava/lang/String;
    .registers 4

    .line 508
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ghjicb/mcd/ShellSettings;->setFpsPin(I)V

    .line 510
    :try_start_9
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ghjicb/mcd/ShellSettings;->fpsPin()I

    move-result v0

    invoke-static {v0}, Lcom/nx/android/game/Native;->perfPinSet(I)V

    .line 511
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    invoke-static {}, Lcom/nx/android/game/Native;->perfPinGet()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/ShellSettings;->setFpsEffective(I)V
    :try_end_23
    .catchall {:try_start_9 .. :try_end_23} :catchall_9b

    .line 516
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v1}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpackDir(Lcom/ghjicb/mcd/GameActivity;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/ShellSettings;->writeEnvFile(Ljava/io/File;)V

    const/16 v0, 0x78

    if-ne p1, v0, :cond_57

    .line 518
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object p0

    .line 519
    invoke-virtual {p0}, Lcom/ghjicb/mcd/ShellSettings;->fpsEffectiveLabel()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_49

    const-string v0, "\u5df2\u8bf7\u6c42 120\uff08\u5b9e\u9a8c\uff09\uff1a\u56db\u884c env \u5df2\u5199\u5165\uff0c\u91cd\u5f00\u6e38\u620f\u540e host \u624d\u5f00 120 \u6863\uff1b\u73b0\u5728\u751f\u6548\u7684\u662f "

    goto :goto_4b

    :cond_49
    const-string v0, "Requested 120 (experimental): four env lines written, the 120 tier turns on only after restarting; currently active: "

    :goto_4b
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_57
    if-nez p1, :cond_63

    .line 521
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_60

    const-string p0, "\u5e27\u7387\u4ea4\u8fd8 host \u81ea\u9002\u5e94\uff0860/40/30 \u81ea\u52a8\u964d\u6863\uff09"

    goto :goto_62

    :cond_60
    const-string p0, "Frame rate handed back to host auto (auto downshift 60/40/30)"

    :goto_62
    return-object p0

    .line 522
    :cond_63
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ghjicb/mcd/ShellSettings;->fpsEffectiveLabel()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_76

    const-string v1, "\u5df2\u5207\u5230 "

    goto :goto_78

    :cond_76
    const-string v1, "Switched to "

    :goto_78
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_86

    const-string v0, " fps\uff08host \u62a5\uff1a"

    goto :goto_88

    :cond_86
    const-string v0, " fps (host reports: "

    :goto_88
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\uff09"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_9b
    move-exception p0

    .line 513
    const-string p1, "McdShell"

    const-string v0, "perfPinSet threw"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 514
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_b0

    const-string v0, "\u5207\u6362\u5931\u8d25\uff1a"

    goto :goto_b2

    :cond_b0
    const-string v0, "Switch failed: "

    :goto_b2
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public onOpMode(I)Ljava/lang/String;
    .registers 5

    .line 494
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ghjicb/mcd/ShellSettings;->setOpMode(I)V

    const/4 v0, 0x4

    int-to-double v1, p1

    .line 496
    :try_start_b
    invoke-static {v0, v1, v2}, Lcom/nx/android/game/Native;->menuSet(ID)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_34

    .line 501
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpackDir(Lcom/ghjicb/mcd/GameActivity;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/ghjicb/mcd/ShellSettings;->writeEnvFile(Ljava/io/File;)V

    const/4 p0, 0x1

    if-ne p1, p0, :cond_2a

    .line 502
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_27

    const-string p0, "\u5df2\u5207\u5230\u5e95\u5ea7 1080p\uff1b\u753b\u9762\u5c3a\u5bf8\u6ca1\u53d8\u5c31\u91cd\u5f00\u6e38\u620f"

    goto :goto_29

    :cond_27
    const-string p0, "Switched to docked 1080p; if the picture size does not change, restart the game"

    :goto_29
    return-object p0

    .line 503
    :cond_2a
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_31

    const-string p0, "\u5df2\u5207\u5230\u638c\u673a 720p\uff1b\u753b\u9762\u5c3a\u5bf8\u6ca1\u53d8\u5c31\u91cd\u5f00\u6e38\u620f"

    goto :goto_33

    :cond_31
    const-string p0, "Switched to handheld 720p; if the picture size does not change, restart the game"

    :goto_33
    return-object p0

    :catchall_34
    move-exception p0

    .line 498
    const-string p1, "McdShell"

    const-string v0, "menuSet(4) threw"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 499
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_49

    const-string v0, "\u5207\u6362\u5931\u8d25\uff1a"

    goto :goto_4b

    :cond_49
    const-string v0, "Switch failed: "

    :goto_4b
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public onPadAlpha(I)Ljava/lang/String;
    .registers 3

    .line 548
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ghjicb/mcd/ShellSettings;->setPadAlpha(I)V

    .line 549
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/ghjicb/mcd/PadOverlay;->setPadAlpha(I)V

    :cond_1a
    const/4 p0, 0x0

    return-object p0
.end method

.method public onPadShown(Z)Ljava/lang/String;
    .registers 3

    .line 540
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ghjicb/mcd/ShellSettings;->setPadShown(Z)V

    .line 542
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    if-eqz p1, :cond_1a

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->showPadImmediately()V

    .line 543
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_17

    const-string p0, "\u5df2\u5f00\uff1a\u865a\u62df\u89e6\u5c4f\u6309\u952e\u5df2\u663e\u793a"

    goto :goto_19

    :cond_17
    const-string p0, "On: on-screen touch keys shown"

    :goto_19
    return-object p0

    :cond_1a
    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$msyncPadHidden(Lcom/ghjicb/mcd/GameActivity;)V

    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_24

    const-string p0, "\u5df2\u5173\uff1a\u53ea\u7559\u9f7f\u8f6e\u4e0e \uff0b\uff0c\u5176\u4f59\u6309\u952e\u4e0d\u753b"

    goto :goto_26

    :cond_24
    const-string p0, "Off: only the gear and + remain, other keys are not drawn"

    :goto_26
    return-object p0
.end method

.method public onPlayerName(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ghjicb/mcd/ShellSettings;->setPlayerName(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ghjicb/mcd/ShellSettings;->playerName()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v1}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpackDir(Lcom/ghjicb/mcd/GameActivity;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/ShellSettings;->writeEnvFile(Ljava/io/File;)V

    :try_start_16
    const-string v1, "DM_NICK"

    invoke-static {v1, p1}, Lcom/nx/android/game/Native;->setEnv(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1b
    .catchall {:try_start_16 .. :try_end_1b} :catchall_4f

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2b

    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_28

    const-string p0, "\u5df2\u6e05\u9664\u73a9\u5bb6\u540d\u79f0\uff1b\u91cd\u65b0\u5f00\u59cb\u6e38\u620f\u540e\u751f\u6548"

    goto :goto_2a

    :cond_28
    const-string p0, "Player name cleared; takes effect after restarting the game"

    :goto_2a
    return-object p0

    :cond_2b
    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_34

    const-string v1, "\u5df2\u4fdd\u5b58\u73a9\u5bb6\u540d\u79f0\uff1a"

    goto :goto_36

    :cond_34
    const-string v1, "Player name saved: "

    :goto_36
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_44

    const-string p1, "\uff1b\u91cd\u65b0\u5f00\u59cb\u6e38\u620f\u540e\u5237\u65b0"

    goto :goto_46

    :cond_44
    const-string p1, "; refreshed after restarting the game"

    :goto_46
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_4f
    move-exception v0

    const-string v1, "McdShell"

    const-string v2, "Native.setEnv(DM_NICK) threw"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_5e

    const-string p0, "\u5df2\u5199\u5165 env.txt\uff1b\u91cd\u65b0\u5f00\u59cb\u6e38\u620f\u540e\u751f\u6548"

    goto :goto_60

    :cond_5e
    const-string p0, "Written to env.txt; takes effect after restarting the game"

    :goto_60
    return-object p0
.end method

.method public onRumble(Z)Ljava/lang/String;
    .registers 2

    .line 534
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/ghjicb/mcd/ShellSettings;->setRumble(Z)V

    if-eqz p1, :cond_15

    .line 535
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_12

    const-string p0, "\u5df2\u5f00\uff1a\u6309\u4e0b\u6309\u952e\u9707\u52a8 15 ms\uff1b\u5de6\u6447\u6746\u4e0d\u9707"

    goto :goto_14

    :cond_12
    const-string p0, "On: keys vibrate 15 ms on press; left stick does not"

    :goto_14
    return-object p0

    :cond_15
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_1c

    const-string p0, "\u5df2\u5173\uff1a\u6309\u952e\u4e0d\u518d\u9707\u52a8"

    goto :goto_1e

    :cond_1c
    const-string p0, "Off: keys no longer vibrate"

    :goto_1e
    return-object p0
.end method

.method public onSaveExport()Ljava/lang/String;
    .registers 1

    .line 562
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$mexportSave(Lcom/ghjicb/mcd/GameActivity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public onSaveImport()Ljava/lang/String;
    .registers 1

    .line 567
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$mimportSave(Lcom/ghjicb/mcd/GameActivity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public onTouchTrace(Z)Ljava/lang/String;
    .registers 3

    .line 555
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ghjicb/mcd/ShellSettings;->setTouchTrace(Z)V

    .line 556
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {v0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity$6;->this$0:Lcom/ghjicb/mcd/GameActivity;

    invoke-static {p0}, Lcom/ghjicb/mcd/GameActivity;->-$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/ghjicb/mcd/PadOverlay;->setTraceLog(Z)V

    :cond_1a
    if-eqz p1, :cond_26

    .line 557
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_23

    const-string p0, "\u5df2\u5f00\uff1alogcat \u91cc\u6709 [scene]/[touch] \u73b0\u573a\u884c\uff08\u6ed1\u52a8\u65f6\u624d\u51fa\uff09"

    goto :goto_25

    :cond_23
    const-string p0, "On: [scene]/[touch] trace lines appear in logcat (only while swiping)"

    :goto_25
    return-object p0

    :cond_26
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_2d

    const-string p0, "\u5df2\u5173\uff1a\u8bca\u65ad\u65e5\u5fd7\u9759\u9ed8"

    goto :goto_2f

    :cond_2d
    const-string p0, "Off: diagnostic log silent"

    :goto_2f
    return-object p0
.end method
