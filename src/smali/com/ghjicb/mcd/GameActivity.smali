.class public final Lcom/ghjicb/mcd/GameActivity;
.super Landroid/app/Activity;
.source "GameActivity.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# static fields
.field private static final DEFAULT_PACK:Ljava/lang/String;

.field private static final HOOK_LIBS:[Ljava/lang/String;

.field private static final PACK_CANDIDATES:[Ljava/lang/String;

.field private static final RUMBLE_MS:J = 0xfL

.field private static final TAG:Ljava/lang/String; = "McdShell"

.field private static final TITLE_ID:Ljava/lang/String; = "01006C100EC08000"


# instance fields
.field private final bootAt:J

.field private bootResumeAt:J

.field private bootRunMs:J

.field private final bootTick:Ljava/lang/Runnable;

.field private bootTimer:Landroid/os/Handler;

.field private controllerCount:I

.field private final controllerHandler:Landroid/os/Handler;

.field private controllerListener:Landroid/hardware/input/InputManager$InputDeviceListener;

.field private final controllerRescan:Ljava/lang/Runnable;

.field private driverPath:Ljava/lang/String;

.field private editor:Lcom/ghjicb/mcd/LayoutEditor;

.field private final editorHost:Lcom/ghjicb/mcd/LayoutEditor$Listener;

.field private fpsOverlay:Lcom/ghjicb/mcd/FpsOverlay;

.field private final holdWanted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final hostCalls:Ljava/util/concurrent/ExecutorService;

.field private hostHeld:Z

.field private inputManager:Landroid/hardware/input/InputManager;

.field private lastBackAt:J

.field private launched:Z

.field private layoutSnapshot:Lcom/ghjicb/mcd/PadLayout;

.field private legacyEnvNotice:Ljava/lang/String;

.field private migration:Lcom/ghjicb/mcd/PackMigrationView;

.field private pack:Ljava/lang/String;

.field private packDir:Ljava/io/File;

.field private packReady:Z

.field private pad:Lcom/ghjicb/mcd/PadOverlay;

.field private panel:Lcom/ghjicb/mcd/SettingsPanel;

.field private final panelHost:Lcom/ghjicb/mcd/SettingsPanel$Listener;

.field private panelOpen:Z

.field private permBlocked:Z

.field private settings:Lcom/ghjicb/mcd/ShellSettings;

.field private surfaceReady:Z

.field private surfaceView:Landroid/view/SurfaceView;

.field private vibrator:Landroid/os/Vibrator;


# direct methods
.method public static synthetic $r8$lambda$3hMNFKpQ9me2623dXCNFjqjEKbo(Lcom/ghjicb/mcd/GameActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->openSettings()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetbootResumeAt(Lcom/ghjicb/mcd/GameActivity;)J
    .registers 3

    iget-wide v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetbootRunMs(Lcom/ghjicb/mcd/GameActivity;)J
    .registers 3

    iget-wide v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootRunMs:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetbootTimer(Lcom/ghjicb/mcd/GameActivity;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->bootTimer:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgeteditor(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/LayoutEditor;
    .registers 1

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->editor:Lcom/ghjicb/mcd/LayoutEditor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfpsOverlay(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/FpsOverlay;
    .registers 1

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->fpsOverlay:Lcom/ghjicb/mcd/FpsOverlay;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmigration(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PackMigrationView;
    .registers 1

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpackDir(Lcom/ghjicb/mcd/GameActivity;)Ljava/io/File;
    .registers 1

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->packDir:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpad(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/PadOverlay;
    .registers 1

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsettings(Lcom/ghjicb/mcd/GameActivity;)Lcom/ghjicb/mcd/ShellSettings;
    .registers 1

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbootTimer(Lcom/ghjicb/mcd/GameActivity;Landroid/os/Handler;)V
    .registers 2

    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity;->bootTimer:Landroid/os/Handler;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlayoutSnapshot(Lcom/ghjicb/mcd/GameActivity;Lcom/ghjicb/mcd/PadLayout;)V
    .registers 2

    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity;->layoutSnapshot:Lcom/ghjicb/mcd/PadLayout;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseSettings(Lcom/ghjicb/mcd/GameActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->closeSettings()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mexportSave(Lcom/ghjicb/mcd/GameActivity;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->exportSave()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mimportSave(Lcom/ghjicb/mcd/GameActivity;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->importSave()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monPackResult(Lcom/ghjicb/mcd/GameActivity;Lcom/ghjicb/mcd/PackInstaller$Result;Ljava/io/File;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/ghjicb/mcd/GameActivity;->onPackResult(Lcom/ghjicb/mcd/PackInstaller$Result;Ljava/io/File;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenLayoutEditor(Lcom/ghjicb/mcd/GameActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->openLayoutEditor()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreopenPanelAfterEditor(Lcom/ghjicb/mcd/GameActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/GameActivity;->reopenPanelAfterEditor(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrescanControllers(Lcom/ghjicb/mcd/GameActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->rescanControllers()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrumbleTap(Lcom/ghjicb/mcd/GameActivity;Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/ghjicb/mcd/GameActivity;->rumbleTap(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msyncPadHidden(Lcom/ghjicb/mcd/GameActivity;)V
    .registers 1

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->syncPadHidden()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 6

    const/4 v0, 0x2

    .line 75
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "/storage/emulated/0/Minecraft Dungeons"

    aput-object v3, v1, v2

    const-string v4, "/storage/emulated/0/\u6c49\u5316/Minecraft Dungeons"

    const/4 v5, 0x1

    aput-object v4, v1, v5

    sput-object v1, Lcom/ghjicb/mcd/GameActivity;->PACK_CANDIDATES:[Ljava/lang/String;

    .line 80
    sput-object v3, Lcom/ghjicb/mcd/GameActivity;->DEFAULT_PACK:Ljava/lang/String;

    const/4 v1, 0x5

    .line 84
    new-array v1, v1, [Ljava/lang/String;

    const-string v3, "libadrenotools.so"

    aput-object v3, v1, v2

    const-string v2, "libmain_hook.so"

    aput-object v2, v1, v5

    const-string v2, "libhook_impl.so"

    aput-object v2, v1, v0

    const/4 v0, 0x3

    const-string v2, "libgsl_alloc_hook.so"

    aput-object v2, v1, v0

    const/4 v0, 0x4

    const-string v2, "libfile_redirect_hook.so"

    aput-object v2, v1, v0

    sput-object v1, Lcom/ghjicb/mcd/GameActivity;->HOOK_LIBS:[Ljava/lang/String;

    .line 167
    :try_start_2c
    const-string v0, "adrenotools"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_31
    .catchall {:try_start_2c .. :try_end_31} :catchall_32

    return-void

    :catchall_32
    move-exception v0

    .line 169
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "libadrenotools.so not loaded: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "McdShell"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 61
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 103
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->controllerHandler:Landroid/os/Handler;

    .line 104
    new-instance v0, Lcom/ghjicb/mcd/GameActivity$1;

    invoke-direct {v0, p0}, Lcom/ghjicb/mcd/GameActivity$1;-><init>(Lcom/ghjicb/mcd/GameActivity;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->controllerRescan:Ljava/lang/Runnable;

    .line 125
    new-instance v0, Lcom/ghjicb/mcd/GameActivity$2;

    invoke-direct {v0, p0}, Lcom/ghjicb/mcd/GameActivity$2;-><init>(Lcom/ghjicb/mcd/GameActivity;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootTick:Ljava/lang/Runnable;

    .line 134
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootAt:J

    .line 154
    new-instance v0, Lcom/ghjicb/mcd/GameActivity$13;

    invoke-direct {v0}, Lcom/ghjicb/mcd/GameActivity$13;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->hostCalls:Ljava/util/concurrent/ExecutorService;

    .line 160
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->holdWanted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 323
    new-instance v0, Lcom/ghjicb/mcd/GameActivity$4;

    invoke-direct {v0, p0}, Lcom/ghjicb/mcd/GameActivity$4;-><init>(Lcom/ghjicb/mcd/GameActivity;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->editorHost:Lcom/ghjicb/mcd/LayoutEditor$Listener;

    .line 491
    new-instance v0, Lcom/ghjicb/mcd/GameActivity$6;

    invoke-direct {v0, p0}, Lcom/ghjicb/mcd/GameActivity$6;-><init>(Lcom/ghjicb/mcd/GameActivity;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->panelHost:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    return-void
.end method

.method private adoptPack(Ljava/io/File;)V
    .registers 3

    .line 1083
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pack:Ljava/lang/String;

    const/4 v0, 0x1

    .line 1084
    iput-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->packReady:Z

    .line 1085
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/GameActivity;->warnLegacyEnvRows(Ljava/io/File;)V

    .line 1086
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->maybeLaunch()V

    return-void
.end method

.method private apkStamp()Ljava/lang/String;
    .registers 4

    .line 796
    :try_start_0
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-wide v0, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    goto :goto_12

    :catchall_10
    const-wide/16 v0, 0x0

    .line 800
    :goto_12
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static candidateText()Ljava/lang/String;
    .registers 6

    .line 996
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 997
    sget-object v1, Lcom/ghjicb/mcd/GameActivity;->PACK_CANDIDATES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_25

    aget-object v4, v1, v3

    .line 998
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_1f

    sget-boolean v5, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v5, :cond_1a

    const-string v5, " \u6216 "

    goto :goto_1c

    :cond_1a
    const-string v5, " or "

    :goto_1c
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 999
    :cond_1f
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 1001
    :cond_25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private closeSettings()V
    .registers 7

    .line 698
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->panel:Lcom/ghjicb/mcd/SettingsPanel;

    if-eqz v0, :cond_32

    iget-boolean v1, p0, Lcom/ghjicb/mcd/GameActivity;->panelOpen:Z

    if-eqz v1, :cond_32

    const/4 v1, 0x0

    .line 699
    iput-boolean v1, p0, Lcom/ghjicb/mcd/GameActivity;->panelOpen:Z

    .line 700
    invoke-virtual {v0}, Lcom/ghjicb/mcd/SettingsPanel;->close()V

    .line 701
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/ghjicb/mcd/PadOverlay;->releaseControllerInputs()V

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setVisibility(I)V

    .line 702
    :cond_18
    iget-wide v2, p0, Lcom/ghjicb/mcd/GameActivity;->bootRunMs:J

    const-wide/16 v4, 0x61a8

    cmp-long v2, v2, v4

    if-ltz v2, :cond_26

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    .line 703
    :cond_26
    const-string v0, "panel close"

    invoke-direct {p0, v1, v0}, Lcom/ghjicb/mcd/GameActivity;->queueHold(ZLjava/lang/String;)V

    .line 704
    const-string p0, "McdShell"

    const-string v0, "settings panel closed"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    return-void
.end method

.method private controllerAxis(F)F
    .registers 4

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3e19999a    # 0.15f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_22

    const v1, 0x3e19999a    # 0.15f

    sub-float/2addr v0, v1

    const v1, 0x3f59999a    # 0.85f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1b

    const/high16 v0, 0x3f800000    # 1.0f

    :cond_1b
    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gez v1, :cond_21

    neg-float v0, v0

    :cond_21
    return v0

    :cond_22
    const/4 v0, 0x0

    return v0
.end method

.method private controllerButtonFor(I)J
    .registers 4

    const/16 v0, 0x15

    if-ne p1, v0, :cond_7

    const-wide/16 v0, 0x1000

    return-wide v0

    :cond_7
    const/16 v0, 0x13

    if-ne p1, v0, :cond_e

    const-wide/16 v0, 0x2000

    return-wide v0

    :cond_e
    const/16 v0, 0x16

    if-ne p1, v0, :cond_15

    const-wide/16 v0, 0x4000

    return-wide v0

    :cond_15
    const/16 v0, 0x14

    if-ne p1, v0, :cond_1d

    const-wide/32 v0, 0x8000

    return-wide v0

    :cond_1d
    const/16 v0, 0x60

    if-ne p1, v0, :cond_24

    const-wide/16 v0, 0x1

    return-wide v0

    :cond_24
    const/16 v0, 0x61

    if-ne p1, v0, :cond_2b

    const-wide/16 v0, 0x2

    return-wide v0

    :cond_2b
    const/16 v0, 0x63

    if-ne p1, v0, :cond_32

    const-wide/16 v0, 0x4

    return-wide v0

    :cond_32
    const/16 v0, 0x64

    if-ne p1, v0, :cond_39

    const-wide/16 v0, 0x8

    return-wide v0

    :cond_39
    const/16 v0, 0x6a

    if-ne p1, v0, :cond_40

    const-wide/16 v0, 0x10

    return-wide v0

    :cond_40
    const/16 v0, 0x6b

    if-ne p1, v0, :cond_47

    const-wide/16 v0, 0x20

    return-wide v0

    :cond_47
    const/16 v0, 0x66

    if-ne p1, v0, :cond_4e

    const-wide/16 v0, 0x40

    return-wide v0

    :cond_4e
    const/16 v0, 0x67

    if-ne p1, v0, :cond_55

    const-wide/16 v0, 0x80

    return-wide v0

    :cond_55
    const/16 v0, 0x68

    if-ne p1, v0, :cond_5c

    const-wide/16 v0, 0x100

    return-wide v0

    :cond_5c
    const/16 v0, 0x69

    if-ne p1, v0, :cond_63

    const-wide/16 v0, 0x200

    return-wide v0

    :cond_63
    const/16 v0, 0x6c

    if-ne p1, v0, :cond_6a

    const-wide/16 v0, 0x400

    return-wide v0

    :cond_6a
    const/16 v0, 0x6d

    if-ne p1, v0, :cond_71

    const-wide/16 v0, 0x800

    return-wide v0

    :cond_71
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private controllerHatFor(FF)J
    .registers 7

    const-wide/16 v0, 0x0

    const v2, -0x41000000    # -0.5f

    cmpg-float v2, p1, v2

    if-ltz v2, :cond_c

    const-wide/16 v2, 0x1000

    or-long/2addr v0, v2

    :cond_c
    const v2, 0x3f000000    # 0.5f

    cmpl-float v2, p1, v2

    if-lez v2, :cond_16

    const-wide/16 v2, 0x4000

    or-long/2addr v0, v2

    :cond_16
    const v2, -0x41000000    # -0.5f

    cmpg-float v2, p2, v2

    if-ltz v2, :cond_20

    const-wide/16 v2, 0x2000

    or-long/2addr v0, v2

    :cond_20
    const v2, 0x3f000000    # 0.5f

    cmpl-float v2, p2, v2

    if-lez v2, :cond_2b

    const-wide/32 v2, 0x8000

    or-long/2addr v0, v2

    :cond_2b
    return-wide v0
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 971
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 972
    :try_start_5
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_31

    const/high16 v1, 0x10000

    .line 973
    :try_start_c
    new-array v1, v1, [B

    .line 975
    :goto_e
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_19

    .line 976
    invoke-virtual {p0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_27

    goto :goto_e

    .line 978
    :cond_19
    :try_start_19
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_31

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    const/4 p0, 0x1

    .line 979
    invoke-virtual {p1, p0, v3}, Ljava/io/File;->setReadable(ZZ)Z

    .line 980
    invoke-virtual {p1, p0, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    return-void

    :catchall_27
    move-exception p1

    .line 971
    :try_start_28
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_30

    :catchall_2c
    move-exception p0

    :try_start_2d
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_30
    throw p1
    :try_end_31
    .catchall {:try_start_2d .. :try_end_31} :catchall_31

    :catchall_31
    move-exception p0

    :try_start_32
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    goto :goto_3a

    :catchall_36
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3a
    throw p0
.end method

.method private drainHold(Ljava/lang/String;)V
    .registers 11

    .line 771
    const-string v0, "w"

    const-string v1, ") for "

    const-string v2, "hold("

    const-string v3, "McdShell"

    :cond_8
    :goto_8
    iget-object v4, p0, Lcom/ghjicb/mcd/GameActivity;->holdWanted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    .line 772
    iget-boolean v5, p0, Lcom/ghjicb/mcd/GameActivity;->hostHeld:Z

    if-ne v4, v5, :cond_13

    return-void

    .line 773
    :cond_13
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 775
    :try_start_17
    invoke-static {v4}, Lcom/nx/android/game/Native;->hold(Z)V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_80

    .line 781
    iput-boolean v4, p0, Lcom/ghjicb/mcd/GameActivity;->hostHeld:Z

    .line 782
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long/2addr v7, v5

    const-wide/32 v5, 0xf4240

    div-long/2addr v7, v5

    .line 783
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ms"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v5, 0x320

    cmp-long v5, v7, v5

    if-ltz v5, :cond_8

    .line 785
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " took "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " ms: the host\'s audio suspend (AudioOutputUnitStop spins on in_cb) is the suspect, not a Java crash"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v0, v3, v4}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    :catchall_80
    move-exception v5

    .line 777
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ") threw"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 778
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " threw "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, v3, p1}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private ensureAllFilesAccess()Z
    .registers 8

    .line 865
    const-string v0, "McdShell"

    .line 0
    const-string v1, "package:"

    .line 865
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    const/4 v4, 0x1

    if-ge v2, v3, :cond_c

    return v4

    .line 869
    :cond_c
    :try_start_c
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v2
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_91

    if-eqz v2, :cond_13

    return v4

    .line 876
    :cond_13
    const-string v2, "no all-files access: the asset folder will read as empty"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 877
    iput-boolean v4, p0, Lcom/ghjicb/mcd/GameActivity;->permBlocked:Z

    .line 878
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "w"

    const-string v5, "no MANAGE_EXTERNAL_STORAGE: asking for it"

    invoke-static {v2, v3, v0, v5}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 879
    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    const/4 v3, 0x0

    if-eqz v2, :cond_49

    .line 880
    sget-boolean v5, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v5, :cond_31

    const-string v5, "\u9700\u8981\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u300d\u6743\u9650"

    goto :goto_33

    :cond_31
    const-string v5, "Requires \"All files access\" permission"

    :goto_33
    invoke-virtual {v2, v5}, Lcom/ghjicb/mcd/PackMigrationView;->setTitleText(Ljava/lang/String;)V

    .line 881
    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    sget-boolean v5, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v5, :cond_3f

    const-string v5, "\u6e38\u620f\u8d44\u4ea7\u5728 /storage/emulated/0/Minecraft Dungeons\uff0c\nAndroid 11 \u8d77\u8fd9\u4e2a\u6587\u4ef6\u5939\u8981\u5355\u72ec\u6388\u6743\u624d\u80fd\u8bfb\u3002\n\n\u70b9\u4e0b\u9762\u7684\u6309\u94ae\u6253\u5f00\u8bbe\u7f6e\uff0c\u627e\u5230\u300c\u4f7f\u7528\u60c5\u51b5\u8bbf\u95ee\u300d\u6216\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u300d\uff0c\n\u5141\u8bb8\u540e\u56de\u5230\u8fd9\u91cc\u91cd\u65b0\u6253\u5f00\u6e38\u620f\u3002"

    goto :goto_41

    :cond_3f
    const-string v5, "Game assets are in /storage/emulated/0/Minecraft Dungeons,\\nand since Android 11 this folder needs separate authorization to read.\\n\\nTap the button below to open settings, find \"Usage access\" or \"All files access\",\\nallow it, then come back and reopen the game."

    :goto_41
    invoke-virtual {v2, v5}, Lcom/ghjicb/mcd/PackMigrationView;->setStatus(Ljava/lang/String;)V

    .line 885
    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    invoke-virtual {v2, v3}, Lcom/ghjicb/mcd/PackMigrationView;->setVisibility(I)V

    .line 887
    :cond_49
    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_50

    const-string v2, "\u8bf7\u5141\u8bb8\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u300d\u540e\u91cd\u65b0\u6253\u5f00\u6e38\u620f"

    goto :goto_52

    :cond_50
    const-string v2, "Please allow \"All files access\", then reopen the game"

    :goto_52
    invoke-static {p0, v2, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 889
    :try_start_59
    new-instance v2, Landroid/content/Intent;

    const-string v4, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    .line 890
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v2, v4, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 891
    invoke-virtual {p0, v2}, Lcom/ghjicb/mcd/GameActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_78
    .catchall {:try_start_59 .. :try_end_78} :catchall_79

    goto :goto_90

    :catchall_79
    move-exception v1

    .line 893
    const-string v2, "cannot open the all-files settings page"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 895
    :try_start_7f
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/ghjicb/mcd/GameActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_89
    .catchall {:try_start_7f .. :try_end_89} :catchall_8a

    goto :goto_90

    :catchall_8a
    move-exception p0

    .line 897
    const-string v1, "cannot open the all-files list either"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_90
    return v3

    :catchall_91
    move-exception p0

    .line 873
    const-string v1, "isExternalStorageManager threw"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v4
.end method

.method private exportSave()Ljava/lang/String;
    .registers 7

    .line 589
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "save"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 590
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2c

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_1e

    const-string v1, "\u6ca1\u6709\u5b58\u6863\u76ee\u5f55\uff08\u8fd8\u6ca1\u8fdb\u8fc7\u6e38\u620f\uff1f\uff09\uff1a"

    goto :goto_20

    :cond_1e
    const-string v1, "No save directory (never entered the game?): "

    :goto_20
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 591
    :cond_2c
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "Download"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 592
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_5e

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_5e

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_50

    const-string v1, "\u65e0\u6cd5\u521b\u5efa\u4e0b\u8f7d\u76ee\u5f55\uff1a"

    goto :goto_52

    :cond_50
    const-string v1, "Cannot create download directory: "

    :goto_52
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 593
    :cond_5e
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd-HHmmss"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 594
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "MCD-\u5b58\u6863-"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".zip"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 596
    :try_start_8a
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v1, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_99
    .catchall {:try_start_8a .. :try_end_99} :catchall_e5

    .line 597
    :try_start_99
    invoke-direct {p0, v0, v0, v1}, Lcom/ghjicb/mcd/GameActivity;->zipTree(Ljava/io/File;Ljava/io/File;Ljava/util/zip/ZipOutputStream;)I

    move-result p0
    :try_end_9d
    .catchall {:try_start_99 .. :try_end_9d} :catchall_db

    .line 598
    :try_start_9d
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_a0
    .catchall {:try_start_9d .. :try_end_a0} :catchall_e5

    if-nez p0, :cond_af

    .line 603
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 604
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_ac

    const-string p0, "\u5b58\u6863\u76ee\u5f55\u662f\u7a7a\u7684\uff0c\u6ca1\u6709\u53ef\u5bfc\u51fa\u7684\u6587\u4ef6"

    goto :goto_ae

    :cond_ac
    const-string p0, "The save directory is empty, nothing to export"

    :goto_ae
    return-object p0

    .line 606
    :cond_af
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v2, :cond_bc

    const-string v2, "\u5df2\u5bfc\u51fa "

    goto :goto_be

    :cond_bc
    const-string v2, "Exported "

    :goto_be
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_cc

    const-string v1, " \u4e2a\u6587\u4ef6 \u2192 "

    goto :goto_ce

    :cond_cc
    const-string v1, " files \u2192 "

    :goto_ce
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_db
    move-exception p0

    .line 596
    :try_start_dc
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_df
    .catchall {:try_start_dc .. :try_end_df} :catchall_e0

    goto :goto_e4

    :catchall_e0
    move-exception v0

    :try_start_e1
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e4
    throw p0
    :try_end_e5
    .catchall {:try_start_e1 .. :try_end_e5} :catchall_e5

    :catchall_e5
    move-exception p0

    .line 599
    const-string v0, "McdShell"

    const-string v1, "export save threw"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 600
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_fa

    const-string v1, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    goto :goto_fc

    :cond_fa
    const-string v1, "Export failed: "

    :goto_fc
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private fallbackOrStop(Ljava/io/File;Ljava/lang/String;)V
    .registers 6

    .line 1159
    const-string v0, "McdShell"

    invoke-static {v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1160
    invoke-static {}, Lcom/ghjicb/mcd/GameActivity;->findSource()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_6c

    .line 1163
    new-instance v1, Ljava/io/File;

    const-string v2, "RomFS"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_6c

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6c

    .line 1164
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_3a

    const-string v1, "\uff0c\u6682\u7528 "

    goto :goto_3c

    :cond_3a
    const-string v1, ", using "

    :goto_3c
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-boolean p2, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p2, :cond_4b

    const-string p2, " \u542f\u52a8"

    goto :goto_4d

    :cond_4b
    const-string p2, " launch"

    :goto_4d
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1165
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity;->pack:Ljava/lang/String;

    .line 1166
    iput-boolean p2, p0, Lcom/ghjicb/mcd/GameActivity;->packReady:Z

    .line 1167
    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/GameActivity;->warnLegacyEnvRows(Ljava/io/File;)V

    .line 1168
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->maybeLaunch()V

    return-void

    .line 1171
    :cond_6c
    iget-object p1, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_75

    const-string v0, "\u627e\u4e0d\u5230\u6e38\u620f\u8d44\u4ea7"

    goto :goto_77

    :cond_75
    const-string v0, "Game assets not found"

    :goto_77
    invoke-virtual {p1, v0}, Lcom/ghjicb/mcd/PackMigrationView;->setTitleText(Ljava/lang/String;)V

    .line 1172
    iget-object p1, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    sget-object v0, Lcom/ghjicb/mcd/GameActivity;->DEFAULT_PACK:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_8e

    const-string v1, "\n\u8bf7\u628a Minecraft Dungeons \u76ee\u5f55\u653e\u56de "

    goto :goto_90

    :cond_8e
    const-string v1, "\\nPlease put the Minecraft Dungeons folder back to "

    :goto_90
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_9f

    const-string v0, " \u540e\u91cd\u65b0\u6253\u5f00"

    goto :goto_a1

    :cond_9f
    const-string v0, ", then reopen"

    :goto_a1
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ghjicb/mcd/PackMigrationView;->setStatus(Ljava/lang/String;)V

    .line 1173
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/ghjicb/mcd/PackMigrationView;->setVisibility(I)V

    return-void
.end method

.method private static findSource()Ljava/io/File;
    .registers 5

    .line 987
    sget-object v0, Lcom/ghjicb/mcd/GameActivity;->PACK_CANDIDATES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_1d

    aget-object v3, v0, v2

    .line 988
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 989
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1a

    invoke-virtual {v4}, Ljava/io/File;->canRead()Z

    move-result v3

    if-eqz v3, :cond_1a

    return-object v4

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_1d
    const/4 v0, 0x0

    return-object v0
.end method

.method private fullscreen()V
    .registers 3

    .line 289
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 290
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x480

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 292
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    .line 293
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 300
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_33

    .line 302
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v0, 0x2

    .line 303
    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_33
    return-void
.end method

.method private handleControllerKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 9

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/GameActivity;->controllerButtonFor(I)J

    move-result-wide v0

    move-wide v4, v0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v2, "DIAG mapped code="

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mask=0x"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4, v5}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v2, "McdInput"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v2, 0x0

    cmp-long v0, v4, v2

    if-eqz v0, :cond_51

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v0, :cond_51

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v6

    if-nez v6, :cond_47

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v6

    if-eqz v6, :cond_43

    goto :goto_4f

    :cond_43
    invoke-virtual {v0, v4, v5}, Lcom/ghjicb/mcd/PadOverlay;->padButtonDown(J)V

    goto :goto_4f

    :cond_47
    const/4 v0, 0x1

    if-ne v6, v0, :cond_4f

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    invoke-virtual {v0, v4, v5}, Lcom/ghjicb/mcd/PadOverlay;->padButtonUp(J)V

    :cond_4f
    :goto_4f
    const/4 v0, 0x1

    return v0

    :cond_51
    const/4 v0, 0x0

    return v0
.end method

.method private handleControllerMotionEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v0, :cond_53

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v7

    const/4 v6, 0x3

    if-ne v7, v6, :cond_10

    invoke-virtual {v0}, Lcom/ghjicb/mcd/PadOverlay;->releaseControllerInputs()V

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v6, 0x0

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/GameActivity;->controllerAxis(F)F

    move-result v1

    const/4 v6, 0x1

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/GameActivity;->controllerAxis(F)F

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v0, v1, v2, v5}, Lcom/ghjicb/mcd/PadOverlay;->setStick(FFI)V

    const/16 v6, 0xb

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    invoke-direct {p0, v1}, Lcom/ghjicb/mcd/GameActivity;->controllerAxis(F)F

    move-result v1

    const/16 v6, 0xe

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    invoke-direct {p0, v2}, Lcom/ghjicb/mcd/GameActivity;->controllerAxis(F)F

    move-result v2

    const/4 v5, 0x1

    invoke-virtual {v0, v1, v2, v5}, Lcom/ghjicb/mcd/PadOverlay;->setStick(FFI)V

    const/16 v6, 0xf

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    const/16 v6, 0x10

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/ghjicb/mcd/GameActivity;->controllerHatFor(FF)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/ghjicb/mcd/PadOverlay;->setControllerHat(J)V

    const/4 v0, 0x1

    return v0

    :cond_53
    const/4 v0, 0x0

    return v0
.end method

.method private importSave()Ljava/lang/String;
    .registers 9

    .line 639
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "Download"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 640
    new-instance v1, Lcom/ghjicb/mcd/GameActivity$12;

    invoke-direct {v1}, Lcom/ghjicb/mcd/GameActivity$12;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_13f

    .line 641
    array-length v1, v0

    if-eqz v1, :cond_13f

    .line 642
    new-instance v1, Lcom/ghjicb/mcd/GameActivity$7;

    invoke-direct {v1, p0}, Lcom/ghjicb/mcd/GameActivity$7;-><init>(Lcom/ghjicb/mcd/GameActivity;)V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    const/4 v1, 0x0

    .line 648
    aget-object v0, v0, v1

    .line 649
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v3, "save"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 650
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_56

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result p0

    if-nez p0, :cond_56

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_48

    const-string v1, "\u65e0\u6cd5\u521b\u5efa\u5b58\u6863\u76ee\u5f55\uff1a"

    goto :goto_4a

    :cond_48
    const-string v1, "Cannot create save directory: "

    :goto_4a
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 652
    :cond_56
    :try_start_56
    new-instance p0, Ljava/util/zip/ZipInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v3}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_65
    .catchall {:try_start_56 .. :try_end_65} :catchall_11c

    .line 653
    :try_start_65
    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move v4, v1

    .line 655
    :cond_7d
    :goto_7d
    invoke-virtual {p0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v5

    if-eqz v5, :cond_d6

    .line 656
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_7d

    .line 657
    new-instance v6, Ljava/io/File;

    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 658
    invoke-virtual {v6}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7d

    .line 659
    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_ae

    .line 660
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-nez v7, :cond_ae

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    move-result v5

    if-eqz v5, :cond_7d

    .line 661
    :cond_ae
    new-instance v5, Ljava/io/BufferedOutputStream;

    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v5, v7}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_b8
    .catchall {:try_start_65 .. :try_end_b8} :catchall_112

    const/high16 v6, 0x10000

    .line 662
    :try_start_ba
    new-array v6, v6, [B

    .line 664
    :goto_bc
    invoke-virtual {p0, v6}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_c6

    invoke-virtual {v5, v6, v1, v7}, Ljava/io/OutputStream;->write([BII)V
    :try_end_c5
    .catchall {:try_start_ba .. :try_end_c5} :catchall_cc

    goto :goto_bc

    .line 665
    :cond_c6
    :try_start_c6
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_c9
    .catchall {:try_start_c6 .. :try_end_c9} :catchall_112

    add-int/lit8 v4, v4, 0x1

    goto :goto_7d

    :catchall_cc
    move-exception v0

    .line 661
    :try_start_cd
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_d0
    .catchall {:try_start_cd .. :try_end_d0} :catchall_d1

    goto :goto_d5

    :catchall_d1
    move-exception v1

    :try_start_d2
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d5
    throw v0
    :try_end_d6
    .catchall {:try_start_d2 .. :try_end_d6} :catchall_112

    .line 668
    :cond_d6
    :try_start_d6
    invoke-virtual {p0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_d9
    .catchall {:try_start_d6 .. :try_end_d9} :catchall_11c

    .line 672
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_e6

    const-string v1, "\u5df2\u4ece "

    goto :goto_e8

    :cond_e6
    const-string v1, "Restored from "

    :goto_e8
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_f6

    const-string v0, " \u5bfc\u5165 "

    goto :goto_f8

    :cond_f6
    const-string v0, " imported "

    :goto_f8
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v0, :cond_107

    const-string v0, " \u4e2a\u6587\u4ef6\uff08\u91cd\u5f00\u6e38\u620f\u624d\u8bfb\u5f97\u5230\uff09"

    goto :goto_109

    :cond_107
    const-string v0, " files (read on next launch)"

    :goto_109
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_112
    move-exception v0

    .line 652
    :try_start_113
    invoke-virtual {p0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_116
    .catchall {:try_start_113 .. :try_end_116} :catchall_117

    goto :goto_11b

    :catchall_117
    move-exception p0

    :try_start_118
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_11b
    throw v0
    :try_end_11c
    .catchall {:try_start_118 .. :try_end_11c} :catchall_11c

    :catchall_11c
    move-exception p0

    .line 669
    const-string v0, "McdShell"

    const-string v1, "import save threw"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 670
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_131

    const-string v1, "\u5bfc\u5165\u5931\u8d25\uff1a"

    goto :goto_133

    :cond_131
    const-string v1, "Import failed: "

    :goto_133
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 641
    :cond_13f
    sget-boolean p0, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p0, :cond_146

    const-string p0, "\u4e0b\u8f7d\u76ee\u5f55\u91cc\u6ca1\u6709 MCD-\u5b58\u6863-*.zip"

    goto :goto_148

    :cond_146
    const-string p0, "No MCD-\u5b58\u6863-*.zip in the Downloads folder"

    :goto_148
    return-object p0
.end method

.method private installBundledEnv(Ljava/io/File;)V
    .registers 6

    .line 1210
    const-string v0, "McdShell"

    if-eqz p1, :cond_c2

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_c2

    .line 1211
    new-instance v1, Ljava/io/File;

    const-string v2, "env.txt"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1212
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/ghjicb/mcd/GameActivity;->readLines(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 1213
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_c2

    .line 1214
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1215
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_28
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_28

    .line 1216
    :cond_3e
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 1217
    new-instance p1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".partial"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1218
    :try_start_64
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_64 .. :try_end_69} :catch_b9

    .line 1219
    :try_start_69
    invoke-virtual {v2, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_af

    .line 1220
    :try_start_6c
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6c .. :try_end_6f} :catch_b9

    .line 1226
    invoke-virtual {p1, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_87

    .line 1228
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 1229
    invoke-virtual {p1, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_87

    .line 1231
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1232
    const-string p0, "cannot put the bundled env.txt in place"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1236
    :cond_87
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    array-length p0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bundled env.txt written over "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " ("

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " bytes)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_af
    move-exception p0

    .line 1218
    :try_start_b0
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_b3
    .catchall {:try_start_b0 .. :try_end_b3} :catchall_b4

    goto :goto_b8

    :catchall_b4
    move-exception v1

    :try_start_b5
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b8
    throw p0
    :try_end_b9
    .catch Ljava/io/IOException; {:try_start_b5 .. :try_end_b9} :catch_b9

    :catch_b9
    move-exception p0

    .line 1221
    const-string v1, "cannot write the bundled env.txt"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1223
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_c2
    return-void
.end method

.method private installCrashLog()V
    .registers 3

    .line 939
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 940
    new-instance v1, Lcom/ghjicb/mcd/GameActivity$11;

    invoke-direct {v1, p0, v0}, Lcom/ghjicb/mcd/GameActivity$11;-><init>(Lcom/ghjicb/mcd/GameActivity;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method private isPhysicalControllerEvent(Landroid/view/InputEvent;)Z
    .registers 4

    invoke-virtual {p1}, Landroid/view/InputEvent;->getSource()I

    move-result v0

    const v1, 0x401

    and-int/2addr v1, v0

    if-nez v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const v1, 0x1000000

    and-int/2addr v1, v0

    if-nez v1, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lambda$importSave$1(Ljava/io/File;Ljava/lang/String;)Z
    .registers 2

    .line 640
    const-string p0, "MCD-\u5b58\u6863-"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_12

    const-string p0, ".zip"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 155
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "shell-hostcall"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 156
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private launch()V
    .registers 10

    .line 1253
    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->launched:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x1

    .line 1256
    iput-boolean v1, p0, Lcom/ghjicb/mcd/GameActivity;->launched:Z

    const-wide/16 v2, 0x0

    .line 1259
    iput-wide v2, p0, Lcom/ghjicb/mcd/GameActivity;->bootRunMs:J

    .line 1260
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    .line 1261
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    if-eqz v0, :cond_1b

    const/16 v2, 0x8

    .line 1262
    invoke-virtual {v0, v2}, Lcom/ghjicb/mcd/PackMigrationView;->setVisibility(I)V

    .line 1264
    :cond_1b
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->pack:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->packDir:Ljava/io/File;

    .line 1265
    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/GameActivity;->installBundledEnv(Ljava/io/File;)V

    .line 1266
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v5, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 1271
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->packDir:Ljava/io/File;

    invoke-virtual {v0, v2}, Lcom/ghjicb/mcd/ShellSettings;->writeEnvFile(Ljava/io/File;)V

    .line 1272
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v0}, Lcom/ghjicb/mcd/ShellSettings;->envRows()[Ljava/lang/String;

    move-result-object v6

    .line 1273
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v0}, Lcom/ghjicb/mcd/ShellSettings;->describe()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->driverPath:Ljava/lang/String;

    if-nez v2, :cond_4b

    const-string v2, ""

    goto :goto_5a

    :cond_4b
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " driver="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_5a
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "settings env: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v8, "McdShell"

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1276
    :try_start_72
    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->pack:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "01006C100EC08000"
    :try_end_7e
    .catchall {:try_start_72 .. :try_end_7e} :catchall_86

    move-object v7, p0

    :try_start_7f
    invoke-static/range {v2 .. v7}, Lcom/nx/android/game/Native;->start(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0
    :try_end_83
    .catchall {:try_start_7f .. :try_end_83} :catchall_84

    goto :goto_8f

    :catchall_84
    move-exception v0

    goto :goto_88

    :catchall_86
    move-exception v0

    move-object v7, p0

    :goto_88
    move-object p0, v0

    .line 1278
    const-string v0, "Native.start threw"

    invoke-static {v8, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    .line 1281
    :goto_8f
    iget-object v0, v7, Lcom/ghjicb/mcd/GameActivity;->pack:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Native.start("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p0, :cond_b3

    .line 1283
    invoke-virtual {v7}, Lcom/ghjicb/mcd/GameActivity;->finish()V

    return-void

    .line 1286
    :cond_b3
    invoke-static {v1}, Lcom/nx/android/game/Native;->lifecycle(I)V

    return-void
.end method

.method private static logControllerKey(Ljava/io/File;Landroid/view/KeyEvent;)V
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DIAG key code="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " action="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " device="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " source=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getSource()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " repeat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v1, "McdInput"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    invoke-static {p0, v1, v2, v3}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static logControllerMotion(Ljava/io/File;Landroid/view/MotionEvent;)V
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DIAG motion action="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " device="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " source=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " X="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " Y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " Z="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xb

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " RZ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xe

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " HAT="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xf

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x10

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v1, "McdInput"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x0

    invoke-static {p0, v1, v3, v4}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private maybeLaunch()V
    .registers 2

    .line 1178
    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->launched:Z

    if-nez v0, :cond_f

    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->surfaceReady:Z

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->packReady:Z

    if-eqz v0, :cond_f

    .line 1181
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->launch()V

    :cond_f
    return-void
.end method

.method private onPackResult(Lcom/ghjicb/mcd/PackInstaller$Result;Ljava/io/File;)V
    .registers 5

    .line 1132
    sget-object v0, Lcom/ghjicb/mcd/GameActivity$9;->$SwitchMap$com$ghjicb$mcd$PackInstaller$Result:[I

    invoke-virtual {p1}, Lcom/ghjicb/mcd/PackInstaller$Result;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4b

    const/4 v1, 0x2

    if-eq p1, v1, :cond_4b

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3e

    const/4 v0, 0x4

    if-eq p1, v0, :cond_31

    const/4 v0, 0x5

    if-eq p1, v0, :cond_24

    .line 1150
    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_1e

    const-string p1, "\u8d44\u4ea7\u590d\u5236\u5931\u8d25\uff08\u5df2\u4fdd\u7559\u8fdb\u5ea6\uff0c\u4e0b\u6b21\u542f\u52a8\u7ee7\u7eed\uff09"

    goto :goto_20

    :cond_1e
    const-string p1, "Asset copy failed (progress kept, resumes on next launch)"

    :goto_20
    invoke-direct {p0, p2, p1}, Lcom/ghjicb/mcd/GameActivity;->fallbackOrStop(Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 1147
    :cond_24
    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_2b

    const-string p1, "\u8d44\u4ea7\u76ee\u5f55\u662f\u7a7a\u7684\uff080 KB\uff09"

    goto :goto_2d

    :cond_2b
    const-string p1, "Asset directory is empty (0 KB)"

    :goto_2d
    invoke-direct {p0, p2, p1}, Lcom/ghjicb/mcd/GameActivity;->fallbackOrStop(Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 1144
    :cond_31
    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_38

    const-string p1, "\u8d44\u4ea7\u6e90\u76ee\u5f55\u4e0d\u53ef\u8bfb"

    goto :goto_3a

    :cond_38
    const-string p1, "Asset source directory unreadable"

    :goto_3a
    invoke-direct {p0, p2, p1}, Lcom/ghjicb/mcd/GameActivity;->fallbackOrStop(Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 1141
    :cond_3e
    sget-boolean p1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz p1, :cond_45

    const-string p1, "\u624b\u673a\u7a7a\u95f4\u4e0d\u8db3\uff0c\u8d44\u4ea7\u672a\u80fd\u590d\u5236"

    goto :goto_47

    :cond_45
    const-string p1, "Not enough phone storage, assets could not be copied"

    :goto_47
    invoke-direct {p0, p2, p1}, Lcom/ghjicb/mcd/GameActivity;->fallbackOrStop(Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 1135
    :cond_4b
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity;->pack:Ljava/lang/String;

    .line 1136
    iput-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->packReady:Z

    .line 1137
    invoke-direct {p0, p2}, Lcom/ghjicb/mcd/GameActivity;->warnLegacyEnvRows(Ljava/io/File;)V

    .line 1138
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->maybeLaunch()V

    return-void
.end method

.method private openLayoutEditor()V
    .registers 3

    .line 360
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->editor:Lcom/ghjicb/mcd/LayoutEditor;

    if-eqz v0, :cond_40

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v1, :cond_40

    iget-boolean v1, p0, Lcom/ghjicb/mcd/GameActivity;->panelOpen:Z

    if-eqz v1, :cond_40

    invoke-virtual {v0}, Lcom/ghjicb/mcd/LayoutEditor;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_40

    .line 361
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/ShellSettings;->padLayout()Lcom/ghjicb/mcd/PadLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setLayout(Lcom/ghjicb/mcd/PadLayout;)V

    .line 362
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    invoke-virtual {v0}, Lcom/ghjicb/mcd/PadOverlay;->currentLayout()Lcom/ghjicb/mcd/PadLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->layoutSnapshot:Lcom/ghjicb/mcd/PadLayout;

    .line 363
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    invoke-virtual {v0}, Lcom/ghjicb/mcd/PadOverlay;->cancelAll()V

    .line 364
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->panel:Lcom/ghjicb/mcd/SettingsPanel;

    invoke-virtual {v0}, Lcom/ghjicb/mcd/SettingsPanel;->close()V

    .line 365
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setVisibility(I)V

    .line 366
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setEditMode(Z)V

    .line 367
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->editor:Lcom/ghjicb/mcd/LayoutEditor;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/LayoutEditor;->open()V

    :cond_40
    return-void
.end method

.method private openSettings()V
    .registers 10

    .line 684
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->panel:Lcom/ghjicb/mcd/SettingsPanel;

    if-eqz v0, :cond_4d

    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->launched:Z

    if-eqz v0, :cond_4d

    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->panelOpen:Z

    if-nez v0, :cond_4d

    const/4 v0, 0x1

    .line 685
    iput-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->panelOpen:Z

    .line 686
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/PadOverlay;->cancelAll()V

    .line 687
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/ghjicb/mcd/PadOverlay;->setVisibility(I)V

    .line 688
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->syncSettingsFromHost()V

    .line 689
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->panel:Lcom/ghjicb/mcd/SettingsPanel;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/SettingsPanel;->open()V

    .line 690
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->legacyEnvNotice:Ljava/lang/String;

    if-eqz v1, :cond_2b

    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->panel:Lcom/ghjicb/mcd/SettingsPanel;

    invoke-virtual {v2, v1}, Lcom/ghjicb/mcd/SettingsPanel;->setStatus(Ljava/lang/String;)V

    .line 692
    :cond_2b
    iget-wide v1, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_41

    iget-wide v1, p0, Lcom/ghjicb/mcd/GameActivity;->bootRunMs:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    sub-long/2addr v5, v7

    add-long/2addr v1, v5

    iput-wide v1, p0, Lcom/ghjicb/mcd/GameActivity;->bootRunMs:J

    iput-wide v3, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    .line 693
    :cond_41
    const-string v1, "panel open"

    invoke-direct {p0, v0, v1}, Lcom/ghjicb/mcd/GameActivity;->queueHold(ZLjava/lang/String;)V

    .line 694
    const-string p0, "McdShell"

    const-string v0, "settings panel opened"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4d
    return-void
.end method

.method private prepareDriver()V
    .registers 11

    const-string v0, "bundled driver: "

    const-string v1, "cannot replace the old bundled driver: "

    .line 828
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/ghjicb/mcd/DriverInstaller;->target(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 832
    new-instance v3, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    const-string v5, ".driver_stamp"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 833
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->apkStamp()Ljava/lang/String;

    move-result-object v4

    .line 834
    invoke-static {v3}, Lcom/ghjicb/mcd/GameActivity;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 836
    const-string v6, "McdShell"

    if-nez v5, :cond_47

    :try_start_27
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_47

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v7

    if-nez v7, :cond_47

    .line 837
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_47
    const-wide/32 v7, 0xd594b0

    .line 839
    invoke-static {v2, v7, v8}, Lcom/ghjicb/mcd/DriverInstaller;->ready(Ljava/io/File;J)Z

    move-result v1

    if-nez v1, :cond_6f

    .line 840
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v9, "drivers/Turnip_Gen8_V39/libvulkan_freedreno.so"

    invoke-virtual {v1, v9}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_5a
    .catchall {:try_start_27 .. :try_end_5a} :catchall_ab

    .line 841
    :try_start_5a
    invoke-static {v1, v2, v7, v8}, Lcom/ghjicb/mcd/DriverInstaller;->ensure(Ljava/io/InputStream;Ljava/io/File;J)Ljava/io/File;
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_63

    if-eqz v1, :cond_6f

    .line 842
    :try_start_5f
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_ab

    goto :goto_6f

    :catchall_63
    move-exception v0

    if-eqz v1, :cond_6e

    .line 840
    :try_start_66
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_6a

    goto :goto_6e

    :catchall_6a
    move-exception v1

    :try_start_6b
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6e
    :goto_6e
    throw v0

    .line 844
    :cond_6f
    :goto_6f
    invoke-static {v2, v7, v8}, Lcom/ghjicb/mcd/DriverInstaller;->ready(Ljava/io/File;J)Z

    move-result v1

    if-eqz v1, :cond_a5

    if-nez v5, :cond_7a

    .line 845
    invoke-static {v3, v4}, Lcom/ghjicb/mcd/GameActivity;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 846
    :cond_7a
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->driverPath:Ljava/lang/String;

    .line 847
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bytes)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cd

    .line 849
    :cond_a5
    const-string v0, "no bundled driver at drivers/Turnip_Gen8_V39/libvulkan_freedreno.so: the host will use the system one"

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_aa
    .catchall {:try_start_6b .. :try_end_aa} :catchall_ab

    goto :goto_cd

    :catchall_ab
    move-exception v0

    .line 852
    const-string v1, "driver unpack failed"

    invoke-static {v6, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 853
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "driver unpack failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "w"

    invoke-static {v1, v2, v6, v0}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 855
    :goto_cd
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->driverPath:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/ghjicb/mcd/DriverPicker;->resolve(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->driverPath:Ljava/lang/String;

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->driverPath:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/ghjicb/mcd/ShellSettings;->setVkDriverPath(Ljava/lang/String;)V

    return-void
.end method

.method private prepareMods()V
    .registers 11

    .line 912
    const-string v0, "w"

    const-string v1, "McdShell"

    .line 0
    const-string v2, "mods unpacked into "

    const-string v3, "bundled mods unpacked: "

    const-string v4, "bundled mods already installed: "

    const/4 v5, 0x0

    .line 912
    invoke-virtual {p0, v5}, Lcom/ghjicb/mcd/GameActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/ghjicb/mcd/ModsInstaller;->target(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    .line 913
    new-instance v6, Ljava/io/File;

    const-string v7, ".mods_pack_stamp"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 914
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->apkStamp()Ljava/lang/String;

    move-result-object v7

    .line 915
    invoke-static {v6}, Lcom/ghjicb/mcd/GameActivity;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    xor-int/lit8 v8, v8, 0x1

    .line 917
    :try_start_2c
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v9

    invoke-static {v9, v5, v8}, Lcom/ghjicb/mcd/ModsInstaller;->ensure(Landroid/content/res/AssetManager;Ljava/io/File;Z)I

    move-result v8

    if-nez v8, :cond_4b

    .line 919
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4b
    if-lez v8, :cond_7d

    .line 921
    invoke-static {v6, v7}, Lcom/ghjicb/mcd/GameActivity;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 922
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 923
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v0, v1, v2}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 925
    :cond_7d
    const-string v2, "no bundled mods at assets/mods: the host will stop on the first *.fixups.tsv it looks for"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_82
    .catchall {:try_start_2c .. :try_end_82} :catchall_83

    return-void

    :catchall_83
    move-exception v2

    .line 929
    const-string v3, "mods unpack failed"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 930
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mods unpack failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v1, v2}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private preparePack()V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/GameActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_12

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "pack"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_12
    invoke-static {p0, v0}, Lcom/ghjicb/mcd/BundledPackInstaller;->isComplete(Landroid/content/Context;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-direct {p0, v0}, Lcom/ghjicb/mcd/GameActivity;->adoptPack(Ljava/io/File;)V

    return-void

    :cond_1c
    invoke-direct {p0, v0, v0}, Lcom/ghjicb/mcd/GameActivity;->startCopy(Ljava/io/File;Ljava/io/File;)V

    return-void
.end method

.method private queueHold(ZLjava/lang/String;)V
    .registers 4

    .line 761
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->holdWanted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 763
    :try_start_5
    iget-object p1, p0, Lcom/ghjicb/mcd/GameActivity;->hostCalls:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/ghjicb/mcd/GameActivity$0;

    invoke-direct {v0, p0, p2}, Lcom/ghjicb/mcd/GameActivity$0;-><init>(Lcom/ghjicb/mcd/GameActivity;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_10

    return-void

    :catchall_10
    move-exception p0

    .line 765
    const-string p1, "McdShell"

    const-string p2, "hold queue threw"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private queueLifecycle(ILjava/lang/String;)V
    .registers 5

    .line 737
    :try_start_0
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->hostCalls:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/ghjicb/mcd/GameActivity$14;

    invoke-direct {v1, p0, p1, p2}, Lcom/ghjicb/mcd/GameActivity$14;-><init>(Lcom/ghjicb/mcd/GameActivity;ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    return-void

    :catchall_b
    move-exception p0

    .line 756
    const-string p1, "McdShell"

    const-string p2, "lifecycle queue threw"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static readLines(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/AssetManager;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1241
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1242
    :try_start_5
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_9} :catch_31

    .line 1243
    :try_start_9
    new-instance p1, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {p1, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1245
    :goto_15
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1f

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1e
    .catchall {:try_start_9 .. :try_end_1e} :catchall_25

    goto :goto_15

    :cond_1f
    if-eqz p0, :cond_31

    .line 1246
    :try_start_21
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_24} :catch_31

    return-object v0

    :catchall_25
    move-exception p1

    if-eqz p0, :cond_30

    .line 1242
    :try_start_28
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_30

    :catchall_2c
    move-exception p0

    :try_start_2d
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_30
    :goto_30
    throw p1
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_31} :catch_31

    :catch_31
    :cond_31
    return-object v0
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 805
    const-string v0, ""

    if-eqz p0, :cond_1e

    :try_start_4
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 806
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_4 .. :try_end_1d} :catchall_1e

    return-object p0

    :catchall_1e
    :cond_1e
    return-object v0
.end method

.method private reopenPanelAfterEditor(Ljava/lang/String;)V
    .registers 4

    .line 463
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->panel:Lcom/ghjicb/mcd/SettingsPanel;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->showSection(I)V

    .line 464
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->panel:Lcom/ghjicb/mcd/SettingsPanel;

    invoke-virtual {v0}, Lcom/ghjicb/mcd/SettingsPanel;->open()V

    .line 465
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->panel:Lcom/ghjicb/mcd/SettingsPanel;

    invoke-virtual {v0, p1}, Lcom/ghjicb/mcd/SettingsPanel;->setStatus(Ljava/lang/String;)V

    .line 466
    iget-object p1, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/ghjicb/mcd/PadOverlay;->setVisibility(I)V

    .line 467
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->syncPadHidden()V

    return-void
.end method

.method private rescanControllers()V
    .registers 5

    .line 430
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->scanControllers()I

    move-result v0

    .line 431
    iget v1, p0, Lcom/ghjicb/mcd/GameActivity;->controllerCount:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_c

    move v1, v2

    goto :goto_d

    :cond_c
    move v1, v3

    .line 432
    :goto_d
    iput v0, p0, Lcom/ghjicb/mcd/GameActivity;->controllerCount:I

    if-gtz v0, :cond_12

    move v2, v3

    :cond_12
    if-eq v1, v2, :cond_3f

    if-eqz v1, :cond_1f

    if-eqz v2, :cond_1f

    iget-object v3, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v3, :cond_1f

    invoke-virtual {v3}, Lcom/ghjicb/mcd/PadOverlay;->releaseControllerInputs()V

    .line 435
    :cond_1f
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[pad] physical controllers in use: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 436
    const-string v1, "McdShell"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "i"

    invoke-static {v2, v3, v1, v0}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->syncPadHidden()V

    .line 442
    :cond_3f
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->controllerHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->controllerRescan:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 443
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->controllerHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->controllerRescan:Ljava/lang/Runnable;

    const-wide/16 v1, 0x258

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private rumbleTap(Ljava/lang/String;I)V
    .registers 4

    .line 475
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v0}, Lcom/ghjicb/mcd/ShellSettings;->rumble()Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v0, 0x1

    if-ne p2, v0, :cond_13

    .line 476
    const-string p2, "stick_l"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    .line 477
    :cond_13
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->vibrator:Landroid/os/Vibrator;

    if-nez p0, :cond_18

    :cond_17
    return-void

    :cond_18
    const-wide/16 p1, 0xf

    const/4 v0, -0x1

    .line 479
    :try_start_1b
    invoke-static {p1, p2, v0}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_22
    .catchall {:try_start_1b .. :try_end_22} :catchall_23

    return-void

    :catchall_23
    move-exception p0

    .line 481
    const-string p1, "McdShell"

    const-string p2, "vibrate threw"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private scanControllers()I
    .registers 10

    .line 405
    const-string v0, "McdShell"

    .line 407
    :try_start_2
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_9
    if-ge v3, v2, :cond_61

    aget v5, v1, v3

    .line 408
    invoke-static {v5}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v5

    if-eqz v5, :cond_5e

    .line 409
    invoke-virtual {v5}, Landroid/view/InputDevice;->isVirtual()Z

    move-result v6

    if-nez v6, :cond_5e

    .line 410
    invoke-virtual {v5}, Landroid/view/InputDevice;->getSources()I

    move-result v6

    const v7, 0x1000010

    and-int/2addr v7, v6

    if-eqz v7, :cond_5e

    if-nez v4, :cond_5c

    .line 416
    invoke-virtual {v5}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[pad] counting "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " (sources 0x"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 417
    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const-string v7, "i"

    invoke-static {v6, v7, v0, v5}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5c
    .catchall {:try_start_2 .. :try_end_5c} :catchall_62

    :cond_5c
    add-int/lit8 v4, v4, 0x1

    :cond_5e
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_61
    return v4

    :catchall_62
    move-exception v1

    .line 423
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "controller scan failed, keeping the last count: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    iget p0, p0, Lcom/ghjicb/mcd/GameActivity;->controllerCount:I

    return p0
.end method

.method private startControllerWatch()V
    .registers 4

    .line 448
    :try_start_0
    const-string v0, "input"

    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/GameActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->inputManager:Landroid/hardware/input/InputManager;

    if-nez v0, :cond_d

    return-void

    .line 450
    :cond_d
    new-instance v0, Lcom/ghjicb/mcd/GameActivity$5;

    invoke-direct {v0, p0}, Lcom/ghjicb/mcd/GameActivity$5;-><init>(Lcom/ghjicb/mcd/GameActivity;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->controllerListener:Landroid/hardware/input/InputManager$InputDeviceListener;

    .line 455
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->inputManager:Landroid/hardware/input/InputManager;

    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->controllerHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0, v2}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    .line 456
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->rescanControllers()V
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    return-void

    :catchall_1f
    move-exception p0

    .line 458
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "controller watch unavailable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "McdShell"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private startCopy(Ljava/io/File;Ljava/io/File;)V
    .registers 5

    .line 1090
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_9

    const-string v1, "\u6b63\u5728\u51c6\u5907\u6e38\u620f\u8d44\u4ea7"

    goto :goto_b

    :cond_9
    const-string v1, "Preparing game assets"

    :goto_b
    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PackMigrationView;->setTitleText(Ljava/lang/String;)V

    .line 1091
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_17

    const-string v1, "\u9996\u6b21\u542f\u52a8\uff1a\u628a\u8d44\u4ea7\u590d\u5236\u5230\u5e94\u7528\u76ee\u5f55\uff0c\u4e4b\u540e\u4e0d\u518d\u590d\u5236"

    goto :goto_19

    :cond_17
    const-string v1, "First launch: copy assets into the app directory, not copied again afterwards"

    :goto_19
    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PackMigrationView;->setStatus(Ljava/lang/String;)V

    .line 1092
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PackMigrationView;->setVisibility(I)V

    .line 1093
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/ghjicb/mcd/GameActivity$8;

    invoke-direct {v1, p0, p1, p2}, Lcom/ghjicb/mcd/GameActivity$8;-><init>(Lcom/ghjicb/mcd/GameActivity;Ljava/io/File;Ljava/io/File;)V

    const-string p0, "pack-install"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1128
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private syncSettingsFromHost()V
    .registers 4

    .line 954
    const-string v0, "McdShell"

    :try_start_2
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/nx/android/game/Native;->menuGet(I)I

    move-result v2

    if-eqz v2, :cond_d

    const/4 v2, 0x1

    goto :goto_e

    :cond_d
    const/4 v2, 0x0

    :goto_e
    invoke-virtual {v1, v2}, Lcom/ghjicb/mcd/ShellSettings;->setOpMode(I)V
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_12

    goto :goto_18

    :catchall_12
    move-exception v1

    .line 956
    const-string v2, "menuGet(4) threw"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 959
    :goto_18
    :try_start_18
    invoke-static {}, Lcom/nx/android/game/Native;->perfPinGet()I

    move-result v1

    .line 960
    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v2, v1}, Lcom/ghjicb/mcd/ShellSettings;->setFpsEffective(I)V

    .line 963
    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v2}, Lcom/ghjicb/mcd/ShellSettings;->hasFpsChoice()Z

    move-result v2

    if-nez v2, :cond_39

    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-static {v1}, Lcom/ghjicb/mcd/ShellSettings;->normalizePin(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/ghjicb/mcd/ShellSettings;->setFpsPin(I)V
    :try_end_32
    .catchall {:try_start_18 .. :try_end_32} :catchall_33

    goto :goto_39

    :catchall_33
    move-exception p0

    .line 965
    const-string v1, "perfPinGet threw"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_39
    :goto_39
    return-void
.end method

.method private warnLegacyEnvRows(Ljava/io/File;)V
    .registers 11

    .line 1014
    const-string v0, "McdShell"

    .line 0
    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_9

    const-string v1, "env.txt \u6709 "

    goto :goto_b

    :cond_9
    const-string v1, "env.txt has "

    :goto_b
    const-string v2, "env.txt in "

    const-string v3, "env.txt still names an absolute pack path ("

    .line 1014
    new-instance v4, Ljava/io/File;

    const-string v5, "env.txt"

    invoke-direct {v4, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1016
    :try_start_16
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_b8

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/32 v7, 0x100000

    cmp-long v5, v5, v7

    if-gtz v5, :cond_b8

    .line 1017
    new-instance v5, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    invoke-static {v4}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v4

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v4, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 1018
    sget-object v4, Lcom/ghjicb/mcd/GameActivity;->PACK_CANDIDATES:[Ljava/lang/String;

    invoke-static {v5, v4}, Lcom/ghjicb/mcd/EnvFile;->rowsNaming(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 1019
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b8

    .line 1020
    const-string v5, "\n"

    invoke-static {v5, v4}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v5

    .line 1021
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " row(s)):\n"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1022
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v6, "w"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1023
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " still names an absolute pack path ("

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " row(s)); the host reads those rows after the launch array and with overwrite, so the game reads that folder instead of the pack:\n"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1022
    invoke-static {v3, v6, v0, p1}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1026
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-boolean v1, Lcom/ghjicb/mcd/I18n;->sChinese:Z

    if-eqz v1, :cond_ac

    const-string v1, " \u884c\u7edd\u5bf9\u8def\u5f84\u4ecd\u6307\u5411\u5916\u90e8\u76ee\u5f55"

    goto :goto_ae

    :cond_ac
    const-string v1, " lines still point at an external directory"

    :goto_ae
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity;->legacyEnvNotice:Ljava/lang/String;
    :try_end_b8
    .catchall {:try_start_16 .. :try_end_b8} :catchall_b9

    :cond_b8
    return-void

    :catchall_b9
    move-exception p0

    .line 1028
    const-string p1, "reading env.txt for legacy rows threw"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static writeText(Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    .line 815
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    invoke-static {p0, p1, v0}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_10

    :catchall_10
    return-void
.end method

.method private zipTree(Ljava/io/File;Ljava/io/File;Ljava/util/zip/ZipOutputStream;)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 610
    invoke-virtual {p2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    const/4 v0, 0x0

    if-nez p2, :cond_8

    return v0

    .line 613
    :cond_8
    array-length v1, p2

    move v2, v0

    move v3, v2

    :goto_b
    if-ge v2, v1, :cond_60

    aget-object v4, p2, v2

    .line 614
    invoke-virtual {p1}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v5

    invoke-virtual {v4}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/net/URI;->relativize(Ljava/net/URI;)Ljava/net/URI;

    move-result-object v5

    invoke-virtual {v5}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v5

    .line 615
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_2b

    .line 616
    invoke-direct {p0, p1, v4, p3}, Lcom/ghjicb/mcd/GameActivity;->zipTree(Ljava/io/File;Ljava/io/File;Ljava/util/zip/ZipOutputStream;)I

    move-result v4

    add-int/2addr v3, v4

    goto :goto_53

    .line 619
    :cond_2b
    new-instance v6, Ljava/util/zip/ZipEntry;

    invoke-direct {v6, v5}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v6}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 620
    new-instance v5, Ljava/io/BufferedInputStream;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    const/high16 v4, 0x10000

    .line 621
    :try_start_3f
    new-array v4, v4, [B

    .line 623
    :goto_41
    invoke-virtual {v5, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_4b

    invoke-virtual {p3, v4, v0, v6}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_4a
    .catchall {:try_start_3f .. :try_end_4a} :catchall_56

    goto :goto_41

    .line 624
    :cond_4b
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 625
    invoke-virtual {p3}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    add-int/lit8 v3, v3, 0x1

    :goto_53
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :catchall_56
    move-exception p0

    .line 620
    :try_start_57
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_5b

    goto :goto_5f

    :catchall_5b
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5f
    throw p0

    :cond_60
    return v3
.end method


# virtual methods
.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/ghjicb/mcd/GameActivity;->logControllerMotion(Ljava/io/File;Landroid/view/MotionEvent;)V

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    if-eqz v0, :cond_36

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/GameActivity;->isPhysicalControllerEvent(Landroid/view/InputEvent;)Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v0}, Lcom/ghjicb/mcd/ShellSettings;->controllerInput()Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DIAG motion enabled="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "McdInput"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v2, p0, Lcom/ghjicb/mcd/GameActivity;->panelOpen:Z

    if-eqz v2, :cond_2f

    goto :goto_34

    :cond_2f
    if-eqz v1, :cond_34

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/GameActivity;->handleControllerMotionEvent(Landroid/view/MotionEvent;)Z

    :cond_34
    :goto_34
    const/4 v0, 0x1

    return v0

    :cond_36
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 8

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/ghjicb/mcd/GameActivity;->logControllerKey(Ljava/io/File;Landroid/view/KeyEvent;)V

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_56

    const/16 v1, 0x18

    if-eq v0, v1, :cond_56

    const/16 v1, 0x19

    if-eq v0, v1, :cond_56

    const/16 v1, 0xa4

    if-eq v0, v1, :cond_56

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    if-eqz v0, :cond_56

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/GameActivity;->isPhysicalControllerEvent(Landroid/view/InputEvent;)Z

    move-result v0

    if-nez v0, :cond_31

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x13

    if-ge v0, v1, :cond_56

    const/16 v1, 0x16

    if-le v0, v1, :cond_31

    goto :goto_56

    :cond_31
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v0}, Lcom/ghjicb/mcd/ShellSettings;->controllerInput()Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DIAG key enabled="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "McdInput"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v2, p0, Lcom/ghjicb/mcd/GameActivity;->panelOpen:Z

    if-eqz v2, :cond_4f

    goto :goto_54

    :cond_4f
    if-eqz v1, :cond_54

    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/GameActivity;->handleControllerKeyEvent(Landroid/view/KeyEvent;)Z

    :cond_54
    :goto_54
    const/4 v0, 0x1

    return v0

    :cond_56
    :goto_56
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$installCrashLog$4$com-ghjicb-mcd-GameActivity(Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 10

    .line 0
    const-string v0, "uncaught in "

    .line 942
    :try_start_2
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "e"

    const-string v2, "McdShell"

    .line 943
    invoke-virtual {p2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {p3}, Lcom/ghjicb/mcd/ShellLog;->formatStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 942
    invoke-static {p0, v1, v2, v0}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2c
    .catchall {:try_start_2 .. :try_end_2c} :catchall_2c

    :catchall_2c
    if-eqz p1, :cond_31

    .line 947
    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_31
    return-void
.end method

.method synthetic lambda$queueHold$3$com-ghjicb-mcd-GameActivity(Ljava/lang/String;)V
    .registers 2

    .line 763
    invoke-direct {p0, p1}, Lcom/ghjicb/mcd/GameActivity;->drainHold(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$queueLifecycle$2$com-ghjicb-mcd-GameActivity(ILjava/lang/String;)V
    .registers 11

    .line 738
    const-string v0, "w"

    const-string v1, ") for "

    const-string v2, "lifecycle("

    const-string v3, "McdShell"

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    .line 740
    :try_start_c
    invoke-static {p1}, Lcom/nx/android/game/Native;->lifecycle(I)V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_73

    .line 746
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    sub-long/2addr v6, v4

    const-wide/32 v4, 0xf4240

    div-long/2addr v6, v4

    .line 747
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ms"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v4, 0x320

    cmp-long v4, v6, v4

    if-ltz v4, :cond_72

    .line 749
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " took "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " ms: the host\'s background path (audio suspend spins on in_cb, graphics suspend waits for in-flight calls and drains the queues) blocked it; on the UI thread this was the background ANR"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, v3, p1}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_72
    return-void

    :catchall_73
    move-exception v4

    .line 742
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ") threw"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 743
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " threw "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, v3, p1}, Lcom/ghjicb/mcd/ShellLog;->append(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    invoke-static {p0, p1, p2, p3}, Lcom/ghjicb/mcd/DriverPicker;->handleResult(Landroid/content/Context;IILandroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .registers 9

    .line 1355
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->editor:Lcom/ghjicb/mcd/LayoutEditor;

    const-string v1, "McdShell"

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Lcom/ghjicb/mcd/LayoutEditor;->getVisibility()I

    move-result v0

    if-nez v0, :cond_17

    .line 1356
    const-string v0, "back: cancelling the layout editor"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1357
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->editorHost:Lcom/ghjicb/mcd/LayoutEditor$Listener;

    invoke-interface {p0}, Lcom/ghjicb/mcd/LayoutEditor$Listener;->onCancel()V

    return-void

    .line 1360
    :cond_17
    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->panelOpen:Z

    if-eqz v0, :cond_24

    .line 1361
    const-string v0, "back: closing the panel"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1362
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->closeSettings()V

    return-void

    .line 1371
    :cond_24
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 1372
    iget-wide v4, p0, Lcom/ghjicb/mcd/GameActivity;->lastBackAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x1f4

    cmp-long v0, v4, v6

    if-gez v0, :cond_38

    .line 1373
    const-string p0, "back: the same gesture (dropped)"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1376
    :cond_38
    iput-wide v2, p0, Lcom/ghjicb/mcd/GameActivity;->lastBackAt:J

    .line 1377
    const-string v0, "back: sending the game\'s own back (pad B)"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1378
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    const-wide/16 v0, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->tapGameButton(J)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 16

    .line 176
    const-string v0, "UTF-8"

    const-string v1, "McdShell"

    .line 0
    const-string v2, "laying down the host of this install: "

    const-string v3, "host stamp read: "

    const-string v4, "package info: "

    const-string v5, "cannot create "

    .line 176
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 177
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const-string v7, "host"

    invoke-direct {p1, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 178
    new-instance v6, Ljava/io/File;

    const-string v7, "libdmplay.so"

    invoke-direct {v6, p1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 180
    :try_start_21
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_44

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v8

    if-nez v8, :cond_44

    .line 181
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 183
    :cond_44
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;
    :try_end_4a
    .catchall {:try_start_21 .. :try_end_4a} :catchall_244

    const/4 v8, 0x0

    .line 191
    :try_start_4b
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v9

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10, v8}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v9

    iget-wide v9, v9, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    :try_end_59
    .catchall {:try_start_4b .. :try_end_59} :catchall_5a

    goto :goto_71

    :catchall_5a
    move-exception v9

    .line 193
    :try_start_5b
    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v9, 0x0

    .line 195
    :goto_71
    new-instance v4, Ljava/io/File;

    const-string v11, ".host_stamp"

    invoke-direct {v4, p1, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 196
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 197
    const-string v10, ""
    :try_end_95
    .catchall {:try_start_5b .. :try_end_95} :catchall_244

    .line 199
    :try_start_95
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_c2

    .line 200
    new-instance v11, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v12

    invoke-static {v12}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v12

    invoke-direct {v11, v12, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10
    :try_end_ac
    .catchall {:try_start_95 .. :try_end_ac} :catchall_ad

    goto :goto_c2

    :catchall_ad
    move-exception v11

    .line 203
    :try_start_ae
    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    :cond_c2
    :goto_c2
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_d5

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d5

    move v7, v8

    goto :goto_d6

    :cond_d5
    const/4 v7, 0x1

    :goto_d6
    if-eqz v7, :cond_fd

    .line 208
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, " -> "

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    invoke-static {v3, v6}, Lcom/ghjicb/mcd/GameActivity;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 211
    :cond_fd
    sget-object v2, Lcom/ghjicb/mcd/GameActivity;->HOOK_LIBS:[Ljava/lang/String;

    array-length v3, v2

    move v10, v8

    :goto_101
    if-ge v10, v3, :cond_11d

    aget-object v11, v2, v10

    .line 212
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, p1, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-nez v7, :cond_112

    .line 213
    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v13

    if-nez v13, :cond_11a

    .line 214
    :cond_112
    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v5, v11}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v13, v12}, Lcom/ghjicb/mcd/GameActivity;->copyFile(Ljava/io/File;Ljava/io/File;)V
    :try_end_11a
    .catchall {:try_start_ae .. :try_end_11a} :catchall_244

    :cond_11a
    add-int/lit8 v10, v10, 0x1

    goto :goto_101

    :cond_11d
    if-eqz v7, :cond_148

    .line 219
    :try_start_11f
    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-virtual {v9, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    new-array v2, v8, [Ljava/nio/file/OpenOption;

    invoke-static {p1, v0, v2}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;
    :try_end_12c
    .catchall {:try_start_11f .. :try_end_12c} :catchall_12d

    goto :goto_148

    :catchall_12d
    move-exception p1

    .line 221
    :try_start_12e
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "host stamp write: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    :cond_148
    :goto_148
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/System;->load(Ljava/lang/String;)V
    :try_end_14f
    .catchall {:try_start_12e .. :try_end_14f} :catchall_244

    .line 230
    new-instance p1, Landroid/view/SurfaceView;

    invoke-direct {p1, p0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity;->surfaceView:Landroid/view/SurfaceView;

    .line 231
    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    invoke-interface {p1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 232
    new-instance p1, Lcom/ghjicb/mcd/ShellSettings;

    invoke-direct {p1, p0}, Lcom/ghjicb/mcd/ShellSettings;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    .line 233
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->installCrashLog()V

    .line 234
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->prepareDriver()V

    .line 235
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->prepareMods()V

    .line 236
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 237
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->surfaceView:Landroid/view/SurfaceView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    new-instance v0, Lcom/ghjicb/mcd/PadOverlay;

    invoke-direct {v0, p0}, Lcom/ghjicb/mcd/PadOverlay;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    .line 240
    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/ShellSettings;->padAlpha()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setPadAlpha(I)V

    .line 241
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/ShellSettings;->padLayout()Lcom/ghjicb/mcd/PadLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setLayout(Lcom/ghjicb/mcd/PadLayout;)V

    .line 246
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->startControllerWatch()V

    .line 247
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->syncPadHidden()V

    .line 248
    new-instance v0, Lcom/ghjicb/mcd/FpsOverlay;

    invoke-direct {v0, p0}, Lcom/ghjicb/mcd/FpsOverlay;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->fpsOverlay:Lcom/ghjicb/mcd/FpsOverlay;

    .line 249
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->fpsOverlay:Lcom/ghjicb/mcd/FpsOverlay;

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/ShellSettings;->fpsOverlay()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/FpsOverlay;->setReadout(Z)V

    .line 252
    new-instance v0, Lcom/ghjicb/mcd/SettingsPanel;

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    iget-object v3, p0, Lcom/ghjicb/mcd/GameActivity;->panelHost:Lcom/ghjicb/mcd/SettingsPanel$Listener;

    invoke-direct {v0, p0, v1, v3}, Lcom/ghjicb/mcd/SettingsPanel;-><init>(Landroid/content/Context;Lcom/ghjicb/mcd/ShellSettings;Lcom/ghjicb/mcd/SettingsPanel$Listener;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->panel:Lcom/ghjicb/mcd/SettingsPanel;

    const/16 v1, 0x8

    .line 253
    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/SettingsPanel;->setVisibility(I)V

    .line 254
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->panel:Lcom/ghjicb/mcd/SettingsPanel;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    new-instance v0, Lcom/ghjicb/mcd/LayoutEditor;

    iget-object v3, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    iget-object v4, p0, Lcom/ghjicb/mcd/GameActivity;->editorHost:Lcom/ghjicb/mcd/LayoutEditor$Listener;

    invoke-direct {v0, p0, v3, v4}, Lcom/ghjicb/mcd/LayoutEditor;-><init>(Landroid/content/Context;Lcom/ghjicb/mcd/PadOverlay;Lcom/ghjicb/mcd/LayoutEditor$Listener;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->editor:Lcom/ghjicb/mcd/LayoutEditor;

    .line 257
    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/LayoutEditor;->setVisibility(I)V

    .line 258
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->editor:Lcom/ghjicb/mcd/LayoutEditor;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 260
    new-instance v0, Lcom/ghjicb/mcd/PackMigrationView;

    invoke-direct {v0, p0}, Lcom/ghjicb/mcd/PackMigrationView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    .line 261
    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PackMigrationView;->setVisibility(I)V

    .line 262
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 264
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    new-instance v1, Lcom/ghjicb/mcd/GameActivity$10;

    invoke-direct {v1, p0}, Lcom/ghjicb/mcd/GameActivity$10;-><init>(Lcom/ghjicb/mcd/GameActivity;)V

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setOnSettings(Ljava/lang/Runnable;)V

    .line 265
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    new-instance v1, Lcom/ghjicb/mcd/GameActivity$3;

    invoke-direct {v1, p0}, Lcom/ghjicb/mcd/GameActivity$3;-><init>(Lcom/ghjicb/mcd/GameActivity;)V

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setCallbacks(Lcom/ghjicb/mcd/PadOverlay$Callbacks;)V

    .line 276
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v0, :cond_229

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v1}, Lcom/ghjicb/mcd/ShellSettings;->touchTrace()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setTraceLog(Z)V

    .line 277
    :cond_229
    const-string v0, "vibrator"

    invoke-virtual {p0, v0}, Lcom/ghjicb/mcd/GameActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->vibrator:Landroid/os/Vibrator;

    .line 278
    invoke-virtual {p0, p1}, Lcom/ghjicb/mcd/GameActivity;->setContentView(Landroid/view/View;)V

    .line 279
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->fullscreen()V

    .line 280
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->ensureAllFilesAccess()Z

    move-result p1

    if-nez p1, :cond_240

    return-void

    .line 283
    :cond_240
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->preparePack()V

    return-void

    :catchall_244
    move-exception p1

    .line 226
    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "cannot load the host from "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 227
    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .registers 5

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/ghjicb/mcd/PadOverlay;->releaseControllerInputs()V

    .line 1384
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->inputManager:Landroid/hardware/input/InputManager;

    if-eqz v0, :cond_12

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->controllerListener:Landroid/hardware/input/InputManager$InputDeviceListener;

    if-eqz v1, :cond_12

    invoke-virtual {v0, v1}, Landroid/hardware/input/InputManager;->unregisterInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;)V

    .line 1385
    :cond_12
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->controllerHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->controllerRescan:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_19

    .line 1387
    :catchall_19
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootTimer:Landroid/os/Handler;

    if-eqz v0, :cond_25

    iget-object v1, p0, Lcom/ghjicb/mcd/GameActivity;->bootTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootTimer:Landroid/os/Handler;

    .line 1388
    :cond_25
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->isFinishing()Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onDestroy pid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " finishing="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "McdShell"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1389
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->hostCalls:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 1390
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .registers 9

    .line 1315
    iget-wide v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_16

    iget-wide v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootRunMs:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    sub-long/2addr v4, v6

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootRunMs:J

    iput-wide v2, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    .line 1316
    :cond_16
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 1317
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    iget-boolean v1, p0, Lcom/ghjicb/mcd/GameActivity;->launched:Z

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->isFinishing()Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onPause pid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " launched="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " finishing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "McdShell"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1320
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Lcom/ghjicb/mcd/PadOverlay;->cancelAll()V

    .line 1321
    :cond_52
    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->launched:Z

    if-eqz v0, :cond_5c

    const/4 v0, 0x0

    .line 1322
    const-string v1, "onPause"

    invoke-direct {p0, v0, v1}, Lcom/ghjicb/mcd/GameActivity;->queueLifecycle(ILjava/lang/String;)V

    :cond_5c
    return-void
.end method

.method protected onResume()V
    .registers 6

    .line 1294
    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->panelOpen:Z

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/ghjicb/mcd/PadOverlay;->editMode()Z

    move-result v0

    if-nez v0, :cond_14

    :cond_e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    .line 1295
    :cond_14
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 1296
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    iget-boolean v1, p0, Lcom/ghjicb/mcd/GameActivity;->launched:Z

    iget-boolean v2, p0, Lcom/ghjicb/mcd/GameActivity;->surfaceReady:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onResume pid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " launched="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " surfaceReady="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "McdShell"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1297
    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->launched:Z

    if-eqz v0, :cond_52

    const/4 v0, 0x1

    .line 1298
    const-string v1, "onResume"

    invoke-direct {p0, v0, v1}, Lcom/ghjicb/mcd/GameActivity;->queueLifecycle(ILjava/lang/String;)V

    return-void

    .line 1303
    :cond_52
    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->permBlocked:Z

    if-eqz v0, :cond_74

    iget-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->packReady:Z

    if-nez v0, :cond_74

    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->ensureAllFilesAccess()Z

    move-result v0

    if-eqz v0, :cond_74

    const/4 v0, 0x0

    .line 1304
    iput-boolean v0, p0, Lcom/ghjicb/mcd/GameActivity;->permBlocked:Z

    .line 1305
    const-string v0, "all-files access granted while away: retrying the pack"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1306
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->migration:Lcom/ghjicb/mcd/PackMigrationView;

    if-eqz v0, :cond_71

    const/16 v1, 0x8

    .line 1307
    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PackMigrationView;->setVisibility(I)V

    .line 1309
    :cond_71
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->preparePack()V

    :cond_74
    return-void
.end method

.method protected onStart()V
    .registers 3

    .line 1328
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 1329
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onStart pid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "McdShell"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onStop()V
    .registers 5

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/ghjicb/mcd/PadOverlay;->releaseControllerInputs()V

    .line 1334
    :cond_7
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->isFinishing()Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onStop pid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " finishing="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "McdShell"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1335
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 3

    .line 309
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_d

    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/ghjicb/mcd/PadOverlay;->releaseControllerInputs()V

    return-void

    .line 311
    :cond_d
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->fullscreen()V

    :cond_10
    return-void
.end method

.method public showPadImmediately()V
    .registers 3

    const-wide/16 v0, 0x61a8

    iput-wide v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootRunMs:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->syncPadHidden()V

    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    .line 1193
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p0

    invoke-static {p0}, Lcom/nx/android/game/Native;->setSurface(Landroid/view/Surface;)V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 2

    .line 1186
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-static {p1}, Lcom/nx/android/game/Native;->setSurface(Landroid/view/Surface;)V

    const/4 p1, 0x1

    .line 1187
    iput-boolean p1, p0, Lcom/ghjicb/mcd/GameActivity;->surfaceReady:Z

    .line 1188
    invoke-direct {p0}, Lcom/ghjicb/mcd/GameActivity;->maybeLaunch()V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 2

    const/4 p0, 0x0

    .line 1198
    invoke-static {p0}, Lcom/nx/android/game/Native;->setSurface(Landroid/view/Surface;)V

    return-void
.end method

.method syncPadHidden()V
    .registers 10

    .line 376
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    if-eqz v0, :cond_6a

    .line 379
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->settings:Lcom/ghjicb/mcd/ShellSettings;

    invoke-virtual {v0}, Lcom/ghjicb/mcd/ShellSettings;->padShown()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_10

    move v0, v1

    goto :goto_11

    :cond_10
    move v0, v2

    .line 384
    :goto_11
    iget-wide v3, p0, Lcom/ghjicb/mcd/GameActivity;->bootRunMs:J

    iget-wide v5, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-lez v5, :cond_23

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/ghjicb/mcd/GameActivity;->bootResumeAt:J

    sub-long v7, v5, v7

    :cond_23
    add-long/2addr v3, v7

    const-wide/16 v5, 0x61a8

    cmp-long v3, v3, v5

    if-gez v3, :cond_2b

    move v1, v2

    :cond_2b
    if-eqz v0, :cond_32

    invoke-static {p0}, Lcom/ghjicb/mcd/PadHider;->hiddenList(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    goto :goto_48

    .line 387
    :cond_32
    sget-object v0, Lcom/ghjicb/mcd/PadOverlay;->GAME_CONTROLS:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v0, "plus"

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "settings"

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v0, v2

    .line 389
    :goto_48
    iget-object v2, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    invoke-virtual {v2, v0}, Lcom/ghjicb/mcd/PadOverlay;->setHiddenControls(Ljava/util/Collection;)V

    .line 391
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->pad:Lcom/ghjicb/mcd/PadOverlay;

    invoke-virtual {v0, v1}, Lcom/ghjicb/mcd/PadOverlay;->setBootCover(Z)V

    if-eqz v1, :cond_6a

    .line 392
    iget-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootTimer:Landroid/os/Handler;

    if-nez v0, :cond_6a

    .line 393
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/ghjicb/mcd/GameActivity;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ghjicb/mcd/GameActivity;->bootTimer:Landroid/os/Handler;

    .line 394
    iget-object p0, p0, Lcom/ghjicb/mcd/GameActivity;->bootTick:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_6a
    return-void
.end method
