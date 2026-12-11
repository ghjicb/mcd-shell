package com.ghjicb.mcd;

import android.app.Activity;
import android.content.Intent;
import android.content.res.AssetManager;
import android.hardware.input.InputManager;
import android.hardware.input.InputManager.InputDeviceListener;
import android.net.Uri;
import android.os.Build.VERSION;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.util.Log;
import android.view.InputDevice;
import android.view.InputEvent;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.SurfaceHolder;
import android.view.SurfaceHolder.Callback;
import android.view.SurfaceView;
import android.view.WindowInsets.Type;
import android.view.WindowInsetsController;
import android.widget.FrameLayout;
import android.widget.FrameLayout.LayoutParams;
import android.widget.Toast;
import com.pkg_nx.android.game.Native;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

public final class GameActivity extends Activity implements Callback {
    private static final String DEFAULT_PACK = null;
    private static final String[] HOOK_LIBS = null;
    private static final String[] PACK_CANDIDATES = null;
    private static final long RUMBLE_MS = 15L;
    private static final String TAG = "McdShell";
    private static final String TITLE_ID = "01006C100EC08000";
    private final long bootAt;
    private long bootResumeAt;
    private long bootRunMs;
    private final Runnable bootTick;
    private Handler bootTimer;
    private int controllerCount;
    private final Handler controllerHandler;
    private InputDeviceListener controllerListener;
    private final Runnable controllerRescan;
    private String driverPath;
    private LayoutEditor editor;
    private final Listener editorHost;
    private FpsOverlay fpsOverlay;
    private final AtomicBoolean holdWanted;
    private final ExecutorService hostCalls;
    private boolean hostHeld;
    private InputManager inputManager;
    private long lastBackAt;
    private boolean launched;
    private PadLayout layoutSnapshot;
    private String legacyEnvNotice;
    private PackMigrationView migration;
    private String pack;
    private File packDir;
    private boolean packReady;
    private PadOverlay pad;
    private SettingsPanel panel;
    private final com.ghjicb.mcd.SettingsPanel.Listener panelHost;
    private boolean panelOpen;
    private boolean permBlocked;
    private ShellSettings settings;
    private boolean surfaceReady;
    private SurfaceView surfaceView;
    private Vibrator vibrator;

    public final class AnonymousClass0 implements Runnable {
        public final GameActivity f$0;
        public final String f$1;

        public AnonymousClass0(GameActivity gameActivity, String str) {
            super();
            this.f$0 = gameActivity;
            this.f$1 = str;
        }

        public final void run() {
            this.f$0.mlambda$queueHold$3$com_ghjicb_mcd_GameActivity(this.f$1);
        }
    }

    public final class AnonymousClass10 implements Runnable {
        public final GameActivity f$0;

        public AnonymousClass10(GameActivity gameActivity) {
            super();
            this.f$0 = gameActivity;
        }

        public final void run() {
            GameActivity.$r8$lambda$3hMNFKpQ9me2623dXCNFjqjEKbo(this.f$0);
        }
    }

    public final class AnonymousClass11 implements UncaughtExceptionHandler {
        public final GameActivity f$0;
        public final UncaughtExceptionHandler f$1;

        public AnonymousClass11(GameActivity gameActivity, UncaughtExceptionHandler uncaughtExceptionHandler) {
            super();
            this.f$0 = gameActivity;
            this.f$1 = uncaughtExceptionHandler;
        }

        public final void uncaughtException(Thread thread, Throwable throwable) {
            this.f$0.mlambda$installCrashLog$4$com_ghjicb_mcd_GameActivity(this.f$1, thread, throwable);
        }
    }

    public final class AnonymousClass12 implements FilenameFilter {

        public AnonymousClass12() {
            super();
        }

        public final boolean accept(File file, String str) {
            return GameActivity.lambda$importSave$1(file, str);
        }
    }

    public final class AnonymousClass13 implements ThreadFactory {

        public AnonymousClass13() {
            super();
        }

        public final Thread newThread(Runnable runnable) {
            return GameActivity.lambda$new$0(runnable);
        }
    }

    public final class AnonymousClass14 implements Runnable {
        public final GameActivity f$0;
        public final int f$1;
        public final String f$2;

        public AnonymousClass14(GameActivity gameActivity, int i, String str) {
            super();
            this.f$0 = gameActivity;
            this.f$1 = i;
            this.f$2 = str;
        }

        public final void run() {
            this.f$0.mlambda$queueLifecycle$2$com_ghjicb_mcd_GameActivity(this.f$1, this.f$2);
        }
    }

    static class AnonymousClass9 {
        static final int[] $SwitchMap$com$ghjicb$mcd$PackInstaller$Result;

        static {
            int[] iArr = new int[Result.values().length];
            $SwitchMap$com$ghjicb$mcd$PackInstaller$Result = iArr;
            try {
                iArr[Result.DONE.ordinal()] = 1;
            } catch (NoSuchFieldError th) {
            }
            try {
                $SwitchMap$com$ghjicb$mcd$PackInstaller$Result[Result.SKIPPED.ordinal()] = 2;
            } catch (NoSuchFieldError th) {
            }
            try {
                $SwitchMap$com$ghjicb$mcd$PackInstaller$Result[Result.NO_SPACE.ordinal()] = 3;
            } catch (NoSuchFieldError th) {
            }
            try {
                $SwitchMap$com$ghjicb$mcd$PackInstaller$Result[Result.SOURCE_MISSING.ordinal()] = 4;
            } catch (NoSuchFieldError th) {
            }
            try {
                $SwitchMap$com$ghjicb$mcd$PackInstaller$Result[Result.SOURCE_EMPTY.ordinal()] = 5;
            } catch (NoSuchFieldError th) {
            }
        }
    }

    public static void $r8$lambda$3hMNFKpQ9me2623dXCNFjqjEKbo(GameActivity gameActivity) {
        gameActivity.openSettings();
    }

    /* renamed from: -$$Nest$fgetbootResumeAt */
    static long m_$$Nest$fgetbootResumeAt(GameActivity gameActivity) {
        return gameActivity.bootResumeAt;
    }

    /* renamed from: -$$Nest$fgetbootRunMs */
    static long m_$$Nest$fgetbootRunMs(GameActivity gameActivity) {
        return gameActivity.bootRunMs;
    }

    /* renamed from: -$$Nest$fgetbootTimer */
    static Handler m_$$Nest$fgetbootTimer(GameActivity gameActivity) {
        return gameActivity.bootTimer;
    }

    /* renamed from: -$$Nest$fgeteditor */
    static LayoutEditor m_$$Nest$fgeteditor(GameActivity gameActivity) {
        return gameActivity.editor;
    }

    /* renamed from: -$$Nest$fgetfpsOverlay */
    static FpsOverlay m_$$Nest$fgetfpsOverlay(GameActivity gameActivity) {
        return gameActivity.fpsOverlay;
    }

    /* renamed from: -$$Nest$fgetmigration */
    static PackMigrationView m_$$Nest$fgetmigration(GameActivity gameActivity) {
        return gameActivity.migration;
    }

    /* renamed from: -$$Nest$fgetpackDir */
    static File m_$$Nest$fgetpackDir(GameActivity gameActivity) {
        return gameActivity.packDir;
    }

    /* renamed from: -$$Nest$fgetpad */
    static PadOverlay m_$$Nest$fgetpad(GameActivity gameActivity) {
        return gameActivity.pad;
    }

    /* renamed from: -$$Nest$fgetsettings */
    static ShellSettings m_$$Nest$fgetsettings(GameActivity gameActivity) {
        return gameActivity.settings;
    }

    /* renamed from: -$$Nest$fputbootTimer */
    static void m_$$Nest$fputbootTimer(GameActivity gameActivity, Handler handler) {
        gameActivity.bootTimer = handler;
    }

    /* renamed from: -$$Nest$fputlayoutSnapshot */
    static void m_$$Nest$fputlayoutSnapshot(GameActivity gameActivity, PadLayout padLayout) {
        gameActivity.layoutSnapshot = padLayout;
    }

    /* renamed from: -$$Nest$mcloseSettings */
    static void m_$$Nest$mcloseSettings(GameActivity gameActivity) {
        gameActivity.closeSettings();
    }

    /* renamed from: -$$Nest$mexportSave */
    static String m_$$Nest$mexportSave(GameActivity gameActivity) {
        return gameActivity.exportSave();
    }

    /* renamed from: -$$Nest$mimportSave */
    static String m_$$Nest$mimportSave(GameActivity gameActivity) {
        return gameActivity.importSave();
    }

    /* renamed from: -$$Nest$monPackResult */
    static void m_$$Nest$monPackResult(GameActivity gameActivity, Result result, File file) {
        gameActivity.onPackResult(result, file);
    }

    /* renamed from: -$$Nest$mopenLayoutEditor */
    static void m_$$Nest$mopenLayoutEditor(GameActivity gameActivity) {
        gameActivity.openLayoutEditor();
    }

    /* renamed from: -$$Nest$mreopenPanelAfterEditor */
    static void m_$$Nest$mreopenPanelAfterEditor(GameActivity gameActivity, String str) {
        gameActivity.reopenPanelAfterEditor(str);
    }

    /* renamed from: -$$Nest$mrescanControllers */
    static void m_$$Nest$mrescanControllers(GameActivity gameActivity) {
        gameActivity.rescanControllers();
    }

    /* renamed from: -$$Nest$mrumbleTap */
    static void m_$$Nest$mrumbleTap(GameActivity gameActivity, String str, int i) {
        gameActivity.rumbleTap(str, i);
    }

    /* renamed from: -$$Nest$msyncPadHidden */
    static void m_$$Nest$msyncPadHidden(GameActivity gameActivity) {
        gameActivity.syncPadHidden();
    }

    static {
        String[] strArr = new String[2];
        strArr[0] = "/storage/emulated/0/Minecraft Dungeons";
        strArr[1] = "/storage/emulated/0/\u6c49\u5316/Minecraft Dungeons";
        PACK_CANDIDATES = strArr;
        DEFAULT_PACK = "/storage/emulated/0/Minecraft Dungeons";
        String[] strArr2 = new String[5];
        strArr2[0] = "libadrenotools.so";
        strArr2[1] = "libmain_hook.so";
        strArr2[2] = "libhook_impl.so";
        strArr2[3] = "libgsl_alloc_hook.so";
        strArr2[4] = "libfile_redirect_hook.so";
        HOOK_LIBS = strArr2;
        try {
            System.loadLibrary("adrenotools");
        } catch (Throwable throwable) {
            String str = String.valueOf(throwable);
            Log.w("McdShell", new StringBuilder("libadrenotools.so not loaded: ").append(str).toString());
            return;
        }
    }

    public GameActivity() {
        super();
        this.controllerHandler = new Handler(Looper.getMainLooper());
        this.controllerRescan = new Runnable() {
            public void run() {
                GameActivity.m_$$Nest$mrescanControllers(GameActivity.this);
            }
        };
        this.bootTick = new Runnable() {
            public void run() {
                long j3;
                PadOverlay padOverlay = GameActivity.m_$$Nest$fgetpad(GameActivity.this);
                GameActivity gameActivity = GameActivity.this;
                if (padOverlay == null) {
                    GameActivity.m_$$Nest$fputbootTimer(gameActivity, null);
                    return;
                } else {
                    long j = GameActivity.m_$$Nest$fgetbootRunMs(gameActivity);
                    long j2 = GameActivity.m_$$Nest$fgetbootResumeAt(GameActivity.this);
                    j3 = 0L;
                    if (j2 > j3) {
                        j3 = SystemClock.elapsedRealtime() - GameActivity.m_$$Nest$fgetbootResumeAt(GameActivity.this);
                    }
                    int i2 = Long.compare(j + j3, 25000L);
                    GameActivity gameActivity2 = GameActivity.this;
                    if (i2 >= 0) {
                        GameActivity.m_$$Nest$fputbootTimer(gameActivity2, null);
                        GameActivity.m_$$Nest$fgetpad(GameActivity.this).setBootCover(false);
                        GameActivity.m_$$Nest$msyncPadHidden(GameActivity.this);
                        return;
                    } else {
                        GameActivity.m_$$Nest$fgetbootTimer(gameActivity2).postDelayed(this, 1000L);
                        return;
                    }
                }
            }
        };
        this.bootAt = SystemClock.elapsedRealtime();
        this.hostCalls = Executors.newSingleThreadExecutor((runnable) -> lambda$new$0(runnable));
        this.holdWanted = new AtomicBoolean(false);
        this.editorHost = new Listener() {
            public void onCancel() {
                String str;
                GameActivity.m_$$Nest$fgetpad(GameActivity.this).setLayout(GameActivity.m_$$Nest$fgetsettings(GameActivity.this).padLayout());
                GameActivity.m_$$Nest$fgetpad(GameActivity.this).setEditMode(false);
                GameActivity.m_$$Nest$fgeteditor(GameActivity.this).close();
                GameActivity.m_$$Nest$fputlayoutSnapshot(GameActivity.this, null);
                GameActivity gameActivity = GameActivity.this;
                if (I18n.sChinese) {
                    str = "\u5df2\u53d6\u6d88\uff1a\u5e03\u5c40\u6062\u590d\u5230\u8fdb\u5165\u7f16\u8f91\u524d\u7684\u72b6\u6001";
                } else {
                    str = "Cancelled: layout restored to the state before editing";
                }
                GameActivity.m_$$Nest$mreopenPanelAfterEditor(gameActivity, str);
            }
        
            public void onSave() {
                String str2;
                String str3;
                GameActivity.m_$$Nest$fgetsettings(GameActivity.this).setPadLayout(GameActivity.m_$$Nest$fgetpad(GameActivity.this).currentLayout());
                GameActivity.m_$$Nest$fgetpad(GameActivity.this).setEditMode(false);
                GameActivity.m_$$Nest$fgeteditor(GameActivity.this).close();
                GameActivity.m_$$Nest$fputlayoutSnapshot(GameActivity.this, null);
                GameActivity gameActivity = GameActivity.this;
                String str = GameActivity.m_$$Nest$fgetsettings(gameActivity).layoutLabel();
                if (I18n.sChinese) {
                    str2 = "\u5df2\u4fdd\u5b58\uff1a";
                } else {
                    str2 = "Saved: ";
                }
                StringBuilder stringBuilder = new StringBuilder(str2);
                StringBuilder stringBuilder2 = stringBuilder.append(str);
                if (I18n.sChinese) {
                    str3 = "\uff08\u4f4d\u7f6e\u3001\u5927\u5c0f\u5df2\u6301\u4e45\u5316\uff0cPadOverlay \u7acb\u5373\u6309\u5b83\u7ed8\u5236\uff09";
                } else {
                    str3 = "(position and size are persisted, PadOverlay draws it immediately)";
                }
                GameActivity.m_$$Nest$mreopenPanelAfterEditor(gameActivity, stringBuilder2.append(str3).toString());
            }
        
            public void onScale(float f) {
                if (GameActivity.m_$$Nest$fgetpad(GameActivity.this) != null && GameActivity.m_$$Nest$fgeteditor(GameActivity.this) != null && GameActivity.m_$$Nest$fgeteditor(GameActivity.this).selectedName() != null) {
                    GameActivity.m_$$Nest$fgetpad(GameActivity.this).setSelectedScale(GameActivity.m_$$Nest$fgeteditor(GameActivity.this).selectedName(), f);
                }
            }
        
            public void onSkinScale(float f) {
                if (GameActivity.m_$$Nest$fgetpad(GameActivity.this) != null && GameActivity.m_$$Nest$fgeteditor(GameActivity.this) != null && GameActivity.m_$$Nest$fgeteditor(GameActivity.this).selectedName() != null) {
                    GameActivity.m_$$Nest$fgetpad(GameActivity.this).setSelectedSkinScale(GameActivity.m_$$Nest$fgeteditor(GameActivity.this).selectedName(), f);
                }
            }
        };
        this.panelHost = new com.ghjicb.mcd.SettingsPanel.Listener() {
            public void onClose() {
                GameActivity.m_$$Nest$mcloseSettings(GameActivity.this);
            }
        
            public String onControllerInput(boolean z) {
                String str;
                String str2;
                GameActivity.m_$$Nest$fgetsettings(GameActivity.this).setControllerInput(z);
                if (!z) {
                    PadOverlay padOverlay = GameActivity.m_$$Nest$fgetpad(GameActivity.this);
                    if (padOverlay != null) {
                        padOverlay.releaseControllerInputs();
                    }
                }
                if (z) {
                    if (I18n.sChinese) {
                        str = "\u5df2\u5f00\uff1a\u5b9e\u4f53\u624b\u67c4\u53ef\u63a7\u5236\u6e38\u620f";
                    } else {
                        str = "On: physical controller can control the game";
                    }
                    return str;
                } else {
                    if (I18n.sChinese) {
                        str2 = "\u5df2\u5173\uff1a\u5b9e\u4f53\u624b\u67c4\u8f93\u5165\u5df2\u62e6\u622a";
                    } else {
                        str2 = "Off: physical controller input is blocked";
                    }
                    return str2;
                }
            }
        
            public void onEditLayout() {
                GameActivity.m_$$Nest$mopenLayoutEditor(GameActivity.this);
            }
        
            public String onFpsDisplay(boolean z) {
                String str;
                String str2;
                GameActivity.m_$$Nest$fgetsettings(GameActivity.this).setFpsOverlay(z);
                if (GameActivity.m_$$Nest$fgetfpsOverlay(GameActivity.this) != null) {
                    GameActivity.m_$$Nest$fgetfpsOverlay(GameActivity.this).setReadout(z);
                }
                if (z) {
                    if (I18n.sChinese) {
                        str = "\u5df2\u5f00\uff1a\u53f3\u4e0a\u89d2\u663e\u793a\u5e27\u7387\uff0c\u6bcf 0.5 \u79d2\u5237\u65b0";
                    } else {
                        str = "On: FPS shown at the top-right, refreshed every 0.5 s";
                    }
                    return str;
                } else {
                    if (I18n.sChinese) {
                        str2 = "\u5df2\u5173\uff1a\u89d2\u6807\u9690\u85cf";
                    } else {
                        str2 = "Off: badge hidden";
                    }
                    return str2;
                }
            }
        
            public String onFpsPin(int i) {
                String str2;
                String str3;
                String str5;
                String str6;
                String str8;
                GameActivity.m_$$Nest$fgetsettings(GameActivity.this).setFpsPin(i);
                try {
                    Native.perfPinSet(GameActivity.m_$$Nest$fgetsettings(GameActivity.this).fpsPin());
                    GameActivity.m_$$Nest$fgetsettings(GameActivity.this).setFpsEffective(Native.perfPinGet());
                } catch (Throwable throwable) {
                    Log.w("McdShell", "perfPinSet threw", throwable);
                    String str7 = String.valueOf(throwable);
                    if (I18n.sChinese) {
                        str8 = "\u5207\u6362\u5931\u8d25\uff1a";
                    } else {
                        str8 = "Switch failed: ";
                    }
                    StringBuilder stringBuilder4 = new StringBuilder(str8);
                    return stringBuilder4.append(str7).toString();
                }
                GameActivity.m_$$Nest$fgetsettings(GameActivity.this).writeEnvFile(GameActivity.m_$$Nest$fgetpackDir(GameActivity.this));
                if (i == 120) {
                    String str = GameActivity.m_$$Nest$fgetsettings(GameActivity.this).fpsEffectiveLabel();
                    if (I18n.sChinese) {
                        str2 = "\u5df2\u8bf7\u6c42 120\uff08\u5b9e\u9a8c\uff09\uff1a\u56db\u884c env \u5df2\u5199\u5165\uff0c\u91cd\u5f00\u6e38\u620f\u540e host \u624d\u5f00 120 \u6863\uff1b\u73b0\u5728\u751f\u6548\u7684\u662f ";
                    } else {
                        str2 = "Requested 120 (experimental): four env lines written, the 120 tier turns on only after restarting; currently active: ";
                    }
                    StringBuilder stringBuilder = new StringBuilder(str2);
                    return stringBuilder.append(str).toString();
                } else {
                    if (i == 0) {
                        if (I18n.sChinese) {
                            str3 = "\u5e27\u7387\u4ea4\u8fd8 host \u81ea\u9002\u5e94\uff0860/40/30 \u81ea\u52a8\u964d\u6863\uff09";
                        } else {
                            str3 = "Frame rate handed back to host auto (auto downshift 60/40/30)";
                        }
                        return str3;
                    } else {
                        String str4 = GameActivity.m_$$Nest$fgetsettings(GameActivity.this).fpsEffectiveLabel();
                        if (I18n.sChinese) {
                            str5 = "\u5df2\u5207\u5230 ";
                        } else {
                            str5 = "Switched to ";
                        }
                        StringBuilder stringBuilder2 = new StringBuilder(str5);
                        StringBuilder stringBuilder3 = stringBuilder2.append(i);
                        if (I18n.sChinese) {
                            str6 = " fps\uff08host \u62a5\uff1a";
                        } else {
                            str6 = " fps (host reports: ";
                        }
                        return stringBuilder3.append(str6).append(str4).append("\uff09").toString();
                    }
                }
            }
        
            public String onOpMode(int i) {
                String str;
                String str2;
                String str4;
                GameActivity.m_$$Nest$fgetsettings(GameActivity.this).setOpMode(i);
                double d = (double) i;
                try {
                    Native.menuSet(4, d);
                } catch (Throwable throwable) {
                    Log.w("McdShell", "menuSet(4) threw", throwable);
                    String str3 = String.valueOf(throwable);
                    if (I18n.sChinese) {
                        str4 = "\u5207\u6362\u5931\u8d25\uff1a";
                    } else {
                        str4 = "Switch failed: ";
                    }
                    StringBuilder stringBuilder = new StringBuilder(str4);
                    return stringBuilder.append(str3).toString();
                }
                GameActivity.m_$$Nest$fgetsettings(GameActivity.this).writeEnvFile(GameActivity.m_$$Nest$fgetpackDir(GameActivity.this));
                if (i == 1) {
                    if (I18n.sChinese) {
                        str = "\u5df2\u5207\u5230\u5e95\u5ea7 1080p\uff1b\u753b\u9762\u5c3a\u5bf8\u6ca1\u53d8\u5c31\u91cd\u5f00\u6e38\u620f";
                    } else {
                        str = "Switched to docked 1080p; if the picture size does not change, restart the game";
                    }
                    return str;
                } else {
                    if (I18n.sChinese) {
                        str2 = "\u5df2\u5207\u5230\u638c\u673a 720p\uff1b\u753b\u9762\u5c3a\u5bf8\u6ca1\u53d8\u5c31\u91cd\u5f00\u6e38\u620f";
                    } else {
                        str2 = "Switched to handheld 720p; if the picture size does not change, restart the game";
                    }
                    return str2;
                }
            }
        
            public String onPadAlpha(int i) {
                GameActivity.m_$$Nest$fgetsettings(GameActivity.this).setPadAlpha(i);
                if (GameActivity.m_$$Nest$fgetpad(GameActivity.this) != null) {
                    GameActivity.m_$$Nest$fgetpad(GameActivity.this).setPadAlpha(i);
                }
                return null;
            }
        
            public String onPadShown(boolean z) {
                String str;
                String str2;
                GameActivity.m_$$Nest$fgetsettings(GameActivity.this).setPadShown(z);
                GameActivity gameActivity = GameActivity.this;
                if (z) {
                    gameActivity.showPadImmediately();
                    if (I18n.sChinese) {
                        str = "\u5df2\u5f00\uff1a\u865a\u62df\u89e6\u5c4f\u6309\u952e\u5df2\u663e\u793a";
                    } else {
                        str = "On: on-screen touch keys shown";
                    }
                    return str;
                } else {
                    GameActivity.m_$$Nest$msyncPadHidden(gameActivity);
                    if (I18n.sChinese) {
                        str2 = "\u5df2\u5173\uff1a\u53ea\u7559\u9f7f\u8f6e\u4e0e \uff0b\uff0c\u5176\u4f59\u6309\u952e\u4e0d\u753b";
                    } else {
                        str2 = "Off: only the gear and + remain, other keys are not drawn";
                    }
                    return str2;
                }
            }
        
            public String onPlayerName(String str) {
                String str3;
                String str4;
                String str5;
                String str6;
                ShellSettings shellSettings = GameActivity.m_$$Nest$fgetsettings(GameActivity.this);
                shellSettings.setPlayerName(str);
                String str2 = shellSettings.playerName();
                shellSettings.writeEnvFile(GameActivity.m_$$Nest$fgetpackDir(GameActivity.this));
                try {
                    Native.setEnv("DM_NICK", str2);
                } catch (Throwable throwable) {
                    Log.w("McdShell", "Native.setEnv(DM_NICK) threw", throwable);
                    if (I18n.sChinese) {
                        str6 = "\u5df2\u5199\u5165 env.txt\uff1b\u91cd\u65b0\u5f00\u59cb\u6e38\u620f\u540e\u751f\u6548";
                    } else {
                        str6 = "Written to env.txt; takes effect after restarting the game";
                    }
                    return str6;
                }
                if (str2.isEmpty()) {
                    if (I18n.sChinese) {
                        str3 = "\u5df2\u6e05\u9664\u73a9\u5bb6\u540d\u79f0\uff1b\u91cd\u65b0\u5f00\u59cb\u6e38\u620f\u540e\u751f\u6548";
                    } else {
                        str3 = "Player name cleared; takes effect after restarting the game";
                    }
                    return str3;
                } else {
                    if (I18n.sChinese) {
                        str4 = "\u5df2\u4fdd\u5b58\u73a9\u5bb6\u540d\u79f0\uff1a";
                    } else {
                        str4 = "Player name saved: ";
                    }
                    StringBuilder stringBuilder = new StringBuilder(str4);
                    StringBuilder stringBuilder2 = stringBuilder.append(str2);
                    if (I18n.sChinese) {
                        str5 = "\uff1b\u91cd\u65b0\u5f00\u59cb\u6e38\u620f\u540e\u5237\u65b0";
                    } else {
                        str5 = "; refreshed after restarting the game";
                    }
                    return stringBuilder2.append(str5).toString();
                }
            }
        
            public String onRumble(boolean z) {
                String str;
                String str2;
                GameActivity.m_$$Nest$fgetsettings(GameActivity.this).setRumble(z);
                if (z) {
                    if (I18n.sChinese) {
                        str = "\u5df2\u5f00\uff1a\u6309\u4e0b\u6309\u952e\u9707\u52a8 15 ms\uff1b\u5de6\u6447\u6746\u4e0d\u9707";
                    } else {
                        str = "On: keys vibrate 15 ms on press; left stick does not";
                    }
                    return str;
                } else {
                    if (I18n.sChinese) {
                        str2 = "\u5df2\u5173\uff1a\u6309\u952e\u4e0d\u518d\u9707\u52a8";
                    } else {
                        str2 = "Off: keys no longer vibrate";
                    }
                    return str2;
                }
            }
        
            public String onSaveExport() {
                return GameActivity.m_$$Nest$mexportSave(GameActivity.this);
            }
        
            public String onSaveImport() {
                return GameActivity.m_$$Nest$mimportSave(GameActivity.this);
            }
        
            public String onTouchTrace(boolean z) {
                String str;
                String str2;
                GameActivity.m_$$Nest$fgetsettings(GameActivity.this).setTouchTrace(z);
                if (GameActivity.m_$$Nest$fgetpad(GameActivity.this) != null) {
                    GameActivity.m_$$Nest$fgetpad(GameActivity.this).setTraceLog(z);
                }
                if (z) {
                    if (I18n.sChinese) {
                        str = "\u5df2\u5f00\uff1alogcat \u91cc\u6709 [scene]/[touch] \u73b0\u573a\u884c\uff08\u6ed1\u52a8\u65f6\u624d\u51fa\uff09";
                    } else {
                        str = "On: [scene]/[touch] trace lines appear in logcat (only while swiping)";
                    }
                    return str;
                } else {
                    if (I18n.sChinese) {
                        str2 = "\u5df2\u5173\uff1a\u8bca\u65ad\u65e5\u5fd7\u9759\u9ed8";
                    } else {
                        str2 = "Off: diagnostic log silent";
                    }
                    return str2;
                }
            }
        };
    }

    private void adoptPack(File file) {
        this.pack = file.getPath();
        this.packReady = true;
        warnLegacyEnvRows(file);
        maybeLaunch();
    }

    private String apkStamp() {
        long j;
        try {
            j = getPackageManager().getPackageInfo(getPackageName(), 0).lastUpdateTime;
        } catch (Throwable th) {
            j = 0L;
        }
        String str = getPackageName();
        return new StringBuilder().append(j).append("/").append(str).toString();
    }

    private static String candidateText() {
        String str2;
        int i2;
        StringBuilder stringBuilder = new StringBuilder();
        String[] strArr = PACK_CANDIDATES;
        int i = strArr.length;
        i2 = 0;
        while (i2 < i) {
            String str = strArr[i2];
            if (stringBuilder.length() > 0) {
                if (I18n.sChinese) {
                    str2 = " \u6216 ";
                } else {
                    str2 = " or ";
                }
                stringBuilder.append(str2);
            }
            stringBuilder.append(str);
            i2++;
        }
        return stringBuilder.toString();
    }

    private void closeSettings() {
        SettingsPanel settingsPanel = this.panel;
        if (settingsPanel != null && this.panelOpen) {
            this.panelOpen = false;
            settingsPanel.close();
            PadOverlay padOverlay = this.pad;
            if (padOverlay != null) {
                padOverlay.releaseControllerInputs();
                padOverlay.setVisibility(0);
            }
            if (this.bootRunMs >= 25000L) {
                this.bootResumeAt = SystemClock.elapsedRealtime();
            }
            queueHold(false, "panel close");
            Log.mi("McdShell", "settings panel closed");
        }
    }

    private float controllerAxis(float f) {
        float f3;
        float f2 = Math.abs(f);
        if (f2 > 1041865114) {
            f3 = (f2 - 0.15000000596046448f) / 0.8500000238418579f;
            if (f3 > 1065353216) {
                f3 = 1.0f;
            }
            if (f < 0) {
                f3 = -f3;
            }
            return f3;
        } else {
            return 0.0f;
        }
    }

    private long controllerButtonFor(int i) {
        if (i == 21) {
            return 4096L;
        } else {
            if (i == 19) {
                return 8192L;
            } else {
                if (i == 22) {
                    return 16384L;
                } else {
                    if (i == 20) {
                        return 32768L;
                    } else {
                        if (i == 96) {
                            return 1L;
                        } else {
                            if (i == 97) {
                                return 2L;
                            } else {
                                if (i == 99) {
                                    return 4L;
                                } else {
                                    if (i == 100) {
                                        return 8L;
                                    } else {
                                        if (i == 106) {
                                            return 16L;
                                        } else {
                                            if (i == 107) {
                                                return 32L;
                                            } else {
                                                if (i == 102) {
                                                    return 64L;
                                                } else {
                                                    if (i == 103) {
                                                        return 128L;
                                                    } else {
                                                        if (i == 104) {
                                                            return 256L;
                                                        } else {
                                                            if (i == 105) {
                                                                return 512L;
                                                            } else {
                                                                if (i == 108) {
                                                                    return 1024L;
                                                                } else {
                                                                    if (i == 109) {
                                                                        return 2048L;
                                                                    } else {
                                                                        return 0L;
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private long controllerHatFor(float f, float f2) {
        long j;
        j = 0L;
        if (f >= -1090519040) {
            j |= 4096L;
        }
        if (f > 1056964608) {
            j |= 16384L;
        }
        if (f2 >= -1090519040) {
            j |= 8192L;
        }
        if (f2 > 1056964608) {
            j |= 32768L;
        }
        return j;
    }

    /* WARNING: 3 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private static void copyFile(File file, File file2) throws Exception {
        FileOutputStream fileOutputStream;
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            fileOutputStream = new FileOutputStream(file2);
        } catch (Throwable throwable3) {
        L31:
            try {
                fileInputStream.close();
            } catch (Throwable throwable4) {
                throwable3.addSuppressed(throwable4);
            }
            throw throwable3;
        }
        try {
            byte[] bArr = new byte[65536];
            while (true) {
                int i2 = fileInputStream.read(bArr);
                if (i2 > 0) {
                    fileOutputStream.write(bArr, 0, i2);
                    continue;
                }
            }
        } catch (Throwable throwable) {
            try {
                fileOutputStream.close();
            } catch (Throwable throwable2) {
                try {
                L30:
                    throwable.addSuppressed(throwable2);
                    throw throwable;
                } catch (Throwable th) {
                    goto L31;
                }
            }
            goto L30;
        }
        try {
            fileOutputStream.close();
        } catch (Throwable th) {
            goto L31;
        }
        fileInputStream.close();
        file2.setReadable(true, false);
        file2.setExecutable(true, false);
    }

    private void drainHold(String str) {
        while (true) {
            boolean z = this.holdWanted.get();
            if (z != this.hostHeld) {
                long j = System.nanoTime();
                try {
                    Native.hold(z);
                } catch (Throwable throwable) {
                    Log.w("McdShell", new StringBuilder("hold(").append(z).append(") threw").toString(), throwable);
                    File file = getFilesDir();
                    String str2 = String.valueOf(throwable);
                    ShellLog.append(file, "w", "McdShell", new StringBuilder("hold(").append(z).append(") for ").append(str).append(" threw ").append(str2).toString());
                    return;
                }
                this.hostHeld = z;
                long j2 = (System.nanoTime() - j) / 1000000L;
                Log.mi("McdShell", new StringBuilder("hold(").append(z).append(") for ").append(str).append(": ").append(j2).append(" ms").toString());
                if (j2 >= 800L) {
                    ShellLog.append(getFilesDir(), "w", "McdShell", new StringBuilder("hold(").append(z).append(") for ").append(str).append(" took ").append(j2).append(" ms: the host's audio suspend (AudioOutputUnitStop spins on in_cb) is the suspect, not a Java crash").toString());
                }
                continue;
            }
            break;
        }
    }

    private boolean ensureAllFilesAccess() {
        boolean z;
        String str;
        String str2;
        String str3;
        int i3 = VERSION.SDK_INT;
        if (i3 < 30) {
            return true;
        } else {
            try {
                z = Environment.isExternalStorageManager();
            } catch (Throwable throwable3) {
                Log.w("McdShell", "isExternalStorageManager threw", throwable3);
                return true;
            }
            if (z) {
                return true;
            } else {
                Log.w("McdShell", "no all-files access: the asset folder will read as empty");
                this.permBlocked = true;
                ShellLog.append(getFilesDir(), "w", "McdShell", "no MANAGE_EXTERNAL_STORAGE: asking for it");
                PackMigrationView packMigrationView = this.migration;
                if (packMigrationView != null) {
                    if (I18n.sChinese) {
                        str = "\u9700\u8981\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u300d\u6743\u9650";
                    } else {
                        str = "Requires \"All files access\" permission";
                    }
                    packMigrationView.setTitleText(str);
                    PackMigrationView packMigrationView2 = this.migration;
                    if (I18n.sChinese) {
                        str2 = "\u6e38\u620f\u8d44\u4ea7\u5728 /storage/emulated/0/Minecraft Dungeons\uff0c\nAndroid 11 \u8d77\u8fd9\u4e2a\u6587\u4ef6\u5939\u8981\u5355\u72ec\u6388\u6743\u624d\u80fd\u8bfb\u3002\n\n\u70b9\u4e0b\u9762\u7684\u6309\u94ae\u6253\u5f00\u8bbe\u7f6e\uff0c\u627e\u5230\u300c\u4f7f\u7528\u60c5\u51b5\u8bbf\u95ee\u300d\u6216\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u300d\uff0c\n\u5141\u8bb8\u540e\u56de\u5230\u8fd9\u91cc\u91cd\u65b0\u6253\u5f00\u6e38\u620f\u3002";
                    } else {
                        str2 = "Game assets are in /storage/emulated/0/Minecraft Dungeons,\\nand since Android 11 this folder needs separate authorization to read.\\n\\nTap the button below to open settings, find \"Usage access\" or \"All files access\",\\nallow it, then come back and reopen the game.";
                    }
                    packMigrationView2.setStatus(str2);
                    this.migration.setVisibility(0);
                }
                if (I18n.sChinese) {
                    str3 = "\u8bf7\u5141\u8bb8\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u300d\u540e\u91cd\u65b0\u6253\u5f00\u6e38\u620f";
                } else {
                    str3 = "Please allow \"All files access\", then reopen the game";
                }
                Toast.makeText(this, str3, 1).show();
                try {
                    String str4 = getPackageName();
                    startActivity(new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION", Uri.parse(new StringBuilder("package:").append(str4).toString())));
                } catch (Throwable throwable) {
                    Log.w("McdShell", "cannot open the all-files settings page", throwable);
                    try {
                        startActivity(new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"));
                    } catch (Throwable throwable2) {
                        Log.w("McdShell", "cannot open the all-files list either", throwable2);
                    }
                }
                return false;
            }
        }
    }

    /* WARNING: 3 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private String exportSave() {
        ZipOutputStream zipOutputStream;
        int i;
        String str2;
        String str4;
        String str6;
        String str8;
        String str9;
        String str11;
        File file = new File(getFilesDir(), "save");
        if (!file.isDirectory()) {
            String str = String.valueOf(file);
            if (I18n.sChinese) {
                str2 = "\u6ca1\u6709\u5b58\u6863\u76ee\u5f55\uff08\u8fd8\u6ca1\u8fdb\u8fc7\u6e38\u620f\uff1f\uff09\uff1a";
            } else {
                str2 = "No save directory (never entered the game?): ";
            }
            StringBuilder stringBuilder = new StringBuilder(str2);
            return stringBuilder.append(str).toString();
        } else {
            File file2 = new File(Environment.getExternalStorageDirectory(), "Download");
            if (!file2.isDirectory() && !file2.mkdirs()) {
                String str3 = String.valueOf(file2);
                if (I18n.sChinese) {
                    str4 = "\u65e0\u6cd5\u521b\u5efa\u4e0b\u8f7d\u76ee\u5f55\uff1a";
                } else {
                    str4 = "Cannot create download directory: ";
                }
                StringBuilder stringBuilder2 = new StringBuilder(str4);
                return stringBuilder2.append(str3).toString();
            } else {
                String str5 = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.locale_US).format(new Date());
                File file3 = new File(file2, new StringBuilder("MCD-\u5b58\u6863-").append(str5).append(".zip").toString());
                try {
                    zipOutputStream = new ZipOutputStream(new BufferedOutputStream(new FileOutputStream(file3)));
                } catch (Throwable throwable3) {
                Le5:
                    Log.w("McdShell", "export save threw", throwable3);
                    String str10 = String.valueOf(throwable3);
                    if (I18n.sChinese) {
                        str11 = "\u5bfc\u51fa\u5931\u8d25\uff1a";
                    } else {
                        str11 = "Export failed: ";
                    }
                    StringBuilder stringBuilder5 = new StringBuilder(str11);
                    return stringBuilder5.append(str10).toString();
                }
                try {
                    i = zipTree(file, file, zipOutputStream);
                } catch (Throwable throwable) {
                    try {
                        zipOutputStream.close();
                    } catch (Throwable throwable2) {
                        try {
                        Le4:
                            throwable.addSuppressed(throwable2);
                            throw throwable;
                        } catch (Throwable th) {
                            goto Le5;
                        }
                    }
                    goto Le4;
                }
                try {
                    zipOutputStream.close();
                } catch (Throwable th) {
                    goto Le5;
                }
                if (i == 0) {
                    file3.delete();
                    if (I18n.sChinese) {
                        str6 = "\u5b58\u6863\u76ee\u5f55\u662f\u7a7a\u7684\uff0c\u6ca1\u6709\u53ef\u5bfc\u51fa\u7684\u6587\u4ef6";
                    } else {
                        str6 = "The save directory is empty, nothing to export";
                    }
                    return str6;
                } else {
                    String str7 = file3.getAbsolutePath();
                    if (I18n.sChinese) {
                        str8 = "\u5df2\u5bfc\u51fa ";
                    } else {
                        str8 = "Exported ";
                    }
                    StringBuilder stringBuilder3 = new StringBuilder(str8);
                    StringBuilder stringBuilder4 = stringBuilder3.append(i);
                    if (I18n.sChinese) {
                        str9 = " \u4e2a\u6587\u4ef6 \u2192 ";
                    } else {
                        str9 = " files \u2192 ";
                    }
                    return stringBuilder4.append(str9).append(str7).toString();
                }
            }
        }
    }

    private void fallbackOrStop(File file, String str) {
        String str3;
        String str4;
        String str6;
        String str8;
        String str9;
        Log.w("McdShell", str);
        File file2 = findSource();
        if (file2 != null && new File(file2, "RomFS").isDirectory() && !file2.getAbsolutePath().equals(file.getAbsolutePath())) {
            String str2 = file2.getPath();
            StringBuilder stringBuilder = new StringBuilder().append(str);
            if (I18n.sChinese) {
                str3 = "\uff0c\u6682\u7528 ";
            } else {
                str3 = ", using ";
            }
            StringBuilder stringBuilder2 = stringBuilder.append(str3).append(str2);
            if (I18n.sChinese) {
                str4 = " \u542f\u52a8";
            } else {
                str4 = " launch";
            }
            String str5 = stringBuilder2.append(str4).toString();
            Toast.makeText(this, str5, 1).show();
            this.pack = file2.getAbsolutePath();
            this.packReady = true;
            warnLegacyEnvRows(file2);
            maybeLaunch();
            return;
        } else {
            PackMigrationView packMigrationView = this.migration;
            if (I18n.sChinese) {
                str6 = "\u627e\u4e0d\u5230\u6e38\u620f\u8d44\u4ea7";
            } else {
                str6 = "Game assets not found";
            }
            packMigrationView.setTitleText(str6);
            PackMigrationView packMigrationView2 = this.migration;
            String str7 = DEFAULT_PACK;
            StringBuilder stringBuilder3 = new StringBuilder().append(str);
            if (I18n.sChinese) {
                str8 = "\n\u8bf7\u628a Minecraft Dungeons \u76ee\u5f55\u653e\u56de ";
            } else {
                str8 = "\\nPlease put the Minecraft Dungeons folder back to ";
            }
            StringBuilder stringBuilder4 = stringBuilder3.append(str8).append(str7);
            if (I18n.sChinese) {
                str9 = " \u540e\u91cd\u65b0\u6253\u5f00";
            } else {
                str9 = ", then reopen";
            }
            packMigrationView2.setStatus(stringBuilder4.append(str9).toString());
            this.migration.setVisibility(0);
            return;
        }
    }

    private static File findSource() {
        File file;
        int i2;
        String[] strArr = PACK_CANDIDATES;
        int i = strArr.length;
        i2 = 0;
        while (true) {
            if (i2 < i) {
                file = new File(strArr[i2]);
                if (file.isDirectory() && file.canRead()) {
                    break;
                } else {
                    i2++;
                    continue;
                }
            } else {
                return null;
            }
        }
        return file;
    }

    private void fullscreen() {
        getWindow().setDecorFitsSystemWindows(false);
        getWindow().addFlags(1152);
        getWindow().getDecorView().setSystemUiVisibility(5894);
        WindowInsetsController windowInsetsController = getWindow().getInsetsController();
        if (windowInsetsController != null) {
            windowInsetsController.hide(Type.systemBars());
            windowInsetsController.setSystemBarsBehavior(2);
        }
    }

    private boolean handleControllerKeyEvent(KeyEvent keyEvent) {
        long j = controllerButtonFor(keyEvent.getKeyCode());
        Log.mi("McdInput", "DIAG mapped code=" + keyEvent.getKeyCode() + " mask=0x" + Long.toHexString(j));
        if (j != 0L) {
            PadOverlay padOverlay = this.pad;
            if (padOverlay != null) {
                int i2 = keyEvent.getAction();
                if (i2 == 0) {
                    if (keyEvent.getRepeatCount() == 0) {
                        padOverlay.padButtonDown(j);
                    }
                } else {
                    if (i2 == 1) {
                        this.pad.padButtonUp(j);
                    }
                }
                return true;
            }
        }
        return false;
    }

    private boolean handleControllerMotionEvent(MotionEvent motionEvent) {
        PadOverlay padOverlay = this.pad;
        if (padOverlay != null) {
            if (motionEvent.getAction() == 3) {
                padOverlay.releaseControllerInputs();
                return true;
            } else {
                padOverlay.setStick(controllerAxis(motionEvent.getAxisValue(0)), controllerAxis(motionEvent.getAxisValue(1)), 0);
                padOverlay.setStick(controllerAxis(motionEvent.getAxisValue(11)), controllerAxis(motionEvent.getAxisValue(14)), 1);
                padOverlay.setControllerHat(controllerHatFor(motionEvent.getAxisValue(15), motionEvent.getAxisValue(16)));
                return true;
            }
        } else {
            return false;
        }
    }

    /* WARNING: 6 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private String importSave() {
        ZipInputStream zipInputStream;
        BufferedOutputStream bufferedOutputStream;
        String str2;
        int i4;
        String str7;
        String str8;
        String str9;
        String str11;
        String str12;
        File[] fileArr = new File(Environment.getExternalStorageDirectory(), "Download").listFiles((file, str) -> lambda$importSave$1(file, str));
        if (fileArr != null && fileArr.length != 0) {
            Arrays.sort(fileArr, new Comparator() {
                public int compare(File file, File file2) {
                    return Long.compare(file2.lastModified(), file.lastModified());
                }
            
                public int compare(Object obj, Object obj2) {
                    return compare((File) obj, (File) obj2);
                }
            });
            File file = fileArr[0];
            File file2 = new File(getFilesDir(), "save");
            if (!file2.isDirectory() && !file2.mkdirs()) {
                String str = String.valueOf(file2);
                if (I18n.sChinese) {
                    str2 = "\u65e0\u6cd5\u521b\u5efa\u5b58\u6863\u76ee\u5f55\uff1a";
                } else {
                    str2 = "Cannot create save directory: ";
                }
                StringBuilder stringBuilder = new StringBuilder(str2);
                return stringBuilder.append(str).toString();
            } else {
                try {
                    zipInputStream = new ZipInputStream(new BufferedInputStream(new FileInputStream(file)));
                } catch (Throwable throwable5) {
                L11c:
                    Log.w("McdShell", "import save threw", throwable5);
                    String str10 = String.valueOf(throwable5);
                    if (I18n.sChinese) {
                        str11 = "\u5bfc\u5165\u5931\u8d25\uff1a";
                    } else {
                        str11 = "Import failed: ";
                    }
                    StringBuilder stringBuilder5 = new StringBuilder(str11);
                    return stringBuilder5.append(str10).toString();
                }
                try {
                    String str3 = file2.getCanonicalPath();
                    String str4 = File.separator;
                    String str5 = new StringBuilder().append(str3).append(str4).toString();
                L7d:
                    i4 = 0;
                    while (true) {
                        ZipEntry zipEntry = zipInputStream.getNextEntry();
                        if (zipEntry != null) {
                            if (!zipEntry.isDirectory()) {
                                File file3 = new File(file2, zipEntry.getName());
                                if (file3.getCanonicalPath().startsWith(str5)) {
                                    File file4 = file3.getParentFile();
                                    if (file4 == null || file4.isDirectory() || file4.mkdirs()) {
                                        bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(file3));
                                    }
                                }
                            }
                            continue;
                        }
                    }
            L112:
                } catch (Throwable throwable3) {
                    try {
                        zipInputStream.close();
                    } catch (Throwable throwable4) {
                        try {
                        L11b:
                            throwable3.addSuppressed(throwable4);
                            throw throwable3;
                        } catch (Throwable th) {
                            goto L11c;
                        }
                    }
                    goto L11b;
                }
                try {
                    byte[] bArr = new byte[65536];
                    while (true) {
                        int i3 = zipInputStream.read(bArr);
                        if (i3 > 0) {
                            bufferedOutputStream.write(bArr, 0, i3);
                            continue;
                        }
                    }
                } catch (Throwable throwable) {
                    try {
                        bufferedOutputStream.close();
                Ld5:
                    } catch (Throwable throwable2) {
                        try {
                            throwable.addSuppressed(throwable2);
                            throw throwable;
                        } catch (Throwable th) {
                            goto L112;
                        }
                    }
                    goto Ld5;
                }
                try {
                    bufferedOutputStream.close();
                } catch (Throwable th) {
                    goto L112;
                }
                i4++;
                goto L7d;
            }
        } else {
            if (I18n.sChinese) {
                str12 = "\u4e0b\u8f7d\u76ee\u5f55\u91cc\u6ca1\u6709 MCD-\u5b58\u6863-*.zip";
            } else {
                str12 = "No MCD-\u5b58\u6863-*.zip in the Downloads folder";
            }
            return str12;
        }
    }

    /* WARNING: 1 jump could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private void installBundledEnv(File file) {
        FileOutputStream fileOutputStream;
        if (file != null && file.isDirectory()) {
            File file2 = new File(file, "env.txt");
            List list = readLines(getAssets(), "env.txt");
            if (!list.isEmpty()) {
                StringBuilder stringBuilder = new StringBuilder();
                Iterator iterator = list.iterator();
                while (iterator.hasNext()) {
                    stringBuilder.append((String) iterator.next()).append(10);
                }
                byte[] bArr = stringBuilder.toString().getBytes(StandardCharsets.UTF_8);
                String str = file2.getPath();
                File file3 = new File(new StringBuilder().append(str).append(".partial").toString());
                try {
                    fileOutputStream = new FileOutputStream(file3);
                } catch (IOException throwable3) {
                    Log.w("McdShell", "cannot write the bundled env.txt", throwable3);
                    file3.delete();
                    return;
                }
                try {
                    fileOutputStream.write(bArr);
                } catch (Throwable throwable) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable throwable2) {
                        try {
                            throwable.addSuppressed(throwable2);
                        Lb8:
                            throw throwable;
                        } catch (IOException th) {
                            Log.w("McdShell", "cannot write the bundled env.txt", throwable3);
                            file3.delete();
                            return;
                        }
                    }
                    goto Lb8;
                }
                try {
                    fileOutputStream.close();
                } catch (IOException th) {
                    Log.w("McdShell", "cannot write the bundled env.txt", throwable3);
                    file3.delete();
                    return;
                }
                if (!file3.renameTo(file2)) {
                    file2.delete();
                    if (!file3.renameTo(file2)) {
                        file3.delete();
                        Log.w("McdShell", "cannot put the bundled env.txt in place");
                        return;
                    }
                }
                String str2 = String.valueOf(file2);
                Log.mi("McdShell", new StringBuilder("bundled env.txt written over ").append(str2).append(" (").append(bArr.length).append(" bytes)").toString());
                return;
            }
        }
    }

    private void installCrashLog() {
        Thread.setDefaultUncaughtExceptionHandler(new AnonymousClass11(this, Thread.getDefaultUncaughtExceptionHandler()));
    }

    private boolean isPhysicalControllerEvent(InputEvent inputEvent) {
        int i = inputEvent.getSource();
        if ((1025 & i) == 0) {
            return true;
        } else {
            if ((16777216 & i) == 0) {
                return true;
            } else {
                return false;
            }
        }
    }

    static boolean lambda$importSave$1(File file, String str) {
        if (str.startsWith("MCD-\u5b58\u6863-") && str.endsWith(".zip")) {
            return true;
        } else {
            return false;
        }
    }

    static Thread lambda$new$0(Runnable runnable) {
        Thread thread = new Thread(runnable, "shell-hostcall");
        thread.setDaemon(true);
        return thread;
    }

    private void launch() {
        String str5;
        String str6;
        String str7;
        String str3;
        Throwable throwable;
        GameActivity gameActivity;
        boolean z;
        if (this.launched) {
            return;
        } else {
            this.launched = true;
            this.bootRunMs = 0L;
            this.bootResumeAt = SystemClock.elapsedRealtime();
            PackMigrationView packMigrationView = this.migration;
            if (packMigrationView != null) {
                packMigrationView.setVisibility(8);
            }
            File file = new File(this.pack);
            this.packDir = file;
            installBundledEnv(file);
            int i2 = getResources().getDisplayMetrics().densityDpi;
            this.settings.writeEnvFile(this.packDir);
            String[] strArr = this.settings.envRows();
            String str = this.settings.describe();
            String str2 = this.driverPath;
            if (str2 == null) {
                str3 = "";
            } else {
                str3 = new StringBuilder(" driver=").append(str2).toString();
            }
            String str4 = new StringBuilder("settings env: ").append(str).append(str3).toString();
            Log.mi("McdShell", str4);
            try {
                str5 = this.pack;
                str6 = getFilesDir().getPath();
            } catch (Throwable throwable) {
                gameActivity = this;
                Log.me("McdShell", "Native.start threw", throwable);
                z = false;
                str7 = gameActivity.pack;
                Log.mi("McdShell", new StringBuilder("Native.start(").append(str7).append(") -> ").append(z).toString());
                if (!z) {
                    gameActivity.finish();
                    return;
                } else {
                    Native.lifecycle(1);
                    return;
                }
            }
            gameActivity = this;
            try {
                z = Native.start(str5, str6, "01006C100EC08000", i2, strArr, gameActivity);
            } catch (Throwable throwable) {
                Log.me("McdShell", "Native.start threw", throwable);
                z = false;
            }
            String str7 = gameActivity.pack;
            Log.mi("McdShell", new StringBuilder("Native.start(").append(str7).append(") -> ").append(z).toString());
            if (!z) {
                gameActivity.finish();
                return;
            } else {
                Native.lifecycle(1);
                return;
            }
        }
    }

    private static void logControllerKey(File file, KeyEvent keyEvent) {
        String str = "DIAG key code=" + keyEvent.getKeyCode() + " action=" + keyEvent.getAction() + " device=" + keyEvent.getDeviceId() + " source=0x" + Integer.toHexString(keyEvent.getSource()) + " repeat=" + keyEvent.getRepeatCount();
        Log.mi("McdInput", str);
        ShellLog.append(file, "McdInput", str, null);
    }

    private static void logControllerMotion(File file, MotionEvent motionEvent) {
        String str = "DIAG motion action=" + motionEvent.getAction() + " device=" + motionEvent.getDeviceId() + " source=0x" + Integer.toHexString(motionEvent.getSource()) + " X=" + motionEvent.getAxisValue(0) + " Y=" + motionEvent.getAxisValue(1) + " Z=" + motionEvent.getAxisValue(11) + " RZ=" + motionEvent.getAxisValue(14) + " HAT=" + motionEvent.getAxisValue(15) + "," + motionEvent.getAxisValue(16);
        Log.mi("McdInput", str);
        ShellLog.append(file, "McdInput", str, null);
    }

    private void maybeLaunch() {
        if (!this.launched && this.surfaceReady && this.packReady) {
            launch();
        }
    }

    private void onPackResult(Result result, File file) {
        String str;
        String str2;
        String str3;
        String str4;
        int i = AnonymousClass9.$SwitchMap$com$ghjicb$mcd$PackInstaller$Result[result.ordinal()];
        if (i != 1 && i != 2) {
            if (i != 3) {
                if (i != 4) {
                    if (i != 5) {
                        if (I18n.sChinese) {
                            str = "\u8d44\u4ea7\u590d\u5236\u5931\u8d25\uff08\u5df2\u4fdd\u7559\u8fdb\u5ea6\uff0c\u4e0b\u6b21\u542f\u52a8\u7ee7\u7eed\uff09";
                        } else {
                            str = "Asset copy failed (progress kept, resumes on next launch)";
                        }
                        fallbackOrStop(file, str);
                        return;
                    } else {
                        if (I18n.sChinese) {
                            str2 = "\u8d44\u4ea7\u76ee\u5f55\u662f\u7a7a\u7684\uff080 KB\uff09";
                        } else {
                            str2 = "Asset directory is empty (0 KB)";
                        }
                        fallbackOrStop(file, str2);
                        return;
                    }
                } else {
                    if (I18n.sChinese) {
                        str3 = "\u8d44\u4ea7\u6e90\u76ee\u5f55\u4e0d\u53ef\u8bfb";
                    } else {
                        str3 = "Asset source directory unreadable";
                    }
                    fallbackOrStop(file, str3);
                    return;
                }
            } else {
                if (I18n.sChinese) {
                    str4 = "\u624b\u673a\u7a7a\u95f4\u4e0d\u8db3\uff0c\u8d44\u4ea7\u672a\u80fd\u590d\u5236";
                } else {
                    str4 = "Not enough phone storage, assets could not be copied";
                }
                fallbackOrStop(file, str4);
                return;
            }
        } else {
            this.pack = file.getPath();
            this.packReady = true;
            warnLegacyEnvRows(file);
            maybeLaunch();
            return;
        }
    }

    private void openLayoutEditor() {
        LayoutEditor layoutEditor = this.editor;
        if (layoutEditor != null && this.pad != null && this.panelOpen && layoutEditor.getVisibility() != 0) {
            this.pad.setLayout(this.settings.padLayout());
            this.layoutSnapshot = this.pad.currentLayout();
            this.pad.cancelAll();
            this.panel.close();
            this.pad.setVisibility(0);
            this.pad.setEditMode(true);
            this.editor.open();
        }
    }

    private void openSettings() {
        if (this.panel != null && this.launched && !this.panelOpen) {
            this.panelOpen = true;
            this.pad.cancelAll();
            this.pad.setVisibility(4);
            syncSettingsFromHost();
            this.panel.open();
            String str = this.legacyEnvNotice;
            if (str != null) {
                this.panel.setStatus(str);
            }
            long j = this.bootResumeAt;
            if (j > 0L) {
                this.bootRunMs = this.bootRunMs + (SystemClock.elapsedRealtime() - this.bootResumeAt);
                this.bootResumeAt = 0L;
            }
            queueHold(true, "panel open");
            Log.mi("McdShell", "settings panel opened");
        }
    }

    /* WARNING: 6 jumps could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private void prepareDriver() {
        InputStream inputStream;
        File file = DriverInstaller.target(getFilesDir());
        File file2 = new File(file.getParentFile(), ".driver_stamp");
        String str = apkStamp();
        boolean z = str.equals(readText(file2));
        if (!z) {
            try {
                if (file.isFile() && !file.delete()) {
                    String str2 = String.valueOf(file);
                    Log.w("McdShell", new StringBuilder("cannot replace the old bundled driver: ").append(str2).toString());
                }
            L47:
                if (!DriverInstaller.ready(file, 13997232L)) {
                    inputStream = getAssets().open("drivers/Turnip_Gen8_V39/libvulkan_freedreno.so");
                }
            L6f:
                if (DriverInstaller.ready(file, 13997232L)) {
                    if (!z) {
                        writeText(file2, str);
                    }
                    String str3 = file.getAbsolutePath();
                    this.driverPath = str3;
                    long j = file.length();
                    Log.mi("McdShell", new StringBuilder("bundled driver: ").append(str3).append(" (").append(j).append(" bytes)").toString());
                } else {
                    Log.w("McdShell", "no bundled driver at drivers/Turnip_Gen8_V39/libvulkan_freedreno.so: the host will use the system one");
                }
            } catch (Throwable throwable3) {
            Lab:
                Log.w("McdShell", "driver unpack failed", throwable3);
                File file3 = getFilesDir();
                String str4 = String.valueOf(throwable3);
                ShellLog.append(file3, "w", "McdShell", new StringBuilder("driver unpack failed: ").append(str4).toString());
                this.driverPath = DriverPicker.resolve(this, this.driverPath);
                this.settings.setVkDriverPath(this.driverPath);
                return;
            }
            try {
                DriverInstaller.ensure(inputStream, file, 13997232L);
            } catch (Throwable throwable) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable throwable2) {
                    L6e:
                        try {
                            throwable.addSuppressed(throwable2);
                            throw throwable;
                        } catch (Throwable th) {
                            goto Lab;
                        }
                    }
                }
                goto L6e;
            }
            if (inputStream != null) {
                try {
                    inputStream.close();
                    goto L6f;
                } catch (Throwable th) {
                    goto Lab;
                }
            }
            goto L6f;
        }
        goto L47;
    }

    private void prepareMods() {
        File file = ModsInstaller.target(getExternalFilesDir(null), getFilesDir());
        File file2 = new File(file, ".mods_pack_stamp");
        String str = apkStamp();
        int i6 = str.equals(readText(file2)) ^ 1;
        try {
            int i7 = ModsInstaller.ensure(getAssets(), file, i6);
            if (i7 == 0) {
                String str2 = String.valueOf(file);
                Log.mi("McdShell", new StringBuilder("bundled mods already installed: ").append(str2).toString());
                return;
            } else {
                if (i7 > 0) {
                    writeText(file2, str);
                    String str3 = String.valueOf(file);
                    Log.mi("McdShell", new StringBuilder("bundled mods unpacked: ").append(str3).toString());
                    File file3 = getFilesDir();
                    String str4 = String.valueOf(file);
                    ShellLog.append(file3, "w", "McdShell", new StringBuilder("mods unpacked into ").append(str4).toString());
                    return;
                } else {
                    Log.w("McdShell", "no bundled mods at assets/mods: the host will stop on the first *.fixups.tsv it looks for");
                }
            }
        } catch (Throwable throwable) {
            Log.w("McdShell", "mods unpack failed", throwable);
            File file4 = getFilesDir();
            String str5 = String.valueOf(throwable);
            ShellLog.append(file4, "w", "McdShell", new StringBuilder("mods unpack failed: ").append(str5).toString());
            return;
        }
    }

    private void preparePack() {
        File file;
        file = getExternalFilesDir(null);
        if (file == null) {
            file = new File(getFilesDir(), "pack");
        }
        if (BundledPackInstaller.isComplete(this, file)) {
            adoptPack(file);
            return;
        } else {
            startCopy(file, file);
            return;
        }
    }

    private void queueHold(boolean z, String str) {
        this.holdWanted.set(z);
        try {
            this.hostCalls.execute(() -> mlambda$queueHold$3$com_ghjicb_mcd_GameActivity(str));
        } catch (Throwable throwable) {
            Log.w("McdShell", "hold queue threw", throwable);
            return;
        }
    }

    private void queueLifecycle(int i, String str) {
        try {
            this.hostCalls.execute(() -> mlambda$queueLifecycle$2$com_ghjicb_mcd_GameActivity(i, str));
        } catch (Throwable throwable) {
            Log.w("McdShell", "lifecycle queue threw", throwable);
            return;
        }
    }

    /* WARNING: 1 jump could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private static List readLines(AssetManager assetManager, String str) {
        InputStream inputStream;
        ArrayList arrayList = new ArrayList();
        try {
            inputStream = assetManager.open(str);
        } catch (IOException th) {
            return arrayList;
        }
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream, StandardCharsets.UTF_8));
            while (true) {
                String str2 = bufferedReader.readLine();
                if (str2 != null) {
                    arrayList.add(str2);
                    continue;
                }
            }
        } catch (Throwable throwable) {
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Throwable throwable2) {
                    try {
                        throwable.addSuppressed(throwable2);
                    L30:
                        throw throwable;
                    } catch (IOException th) {
                        return arrayList;
                    }
                }
            }
            goto L30;
        }
        if (inputStream != null) {
            try {
                inputStream.close();
            } catch (IOException th) {
                return arrayList;
            }
            return arrayList;
        } else {
            return arrayList;
        }
    }

    private static String readText(File file) {
        String str;
        if (file != null) {
            try {
                if (file.isFile()) {
                    str = new String(Files.readAllBytes(file.toPath()), StandardCharsets.UTF_8).trim();
                } else {
                }
            } catch (Throwable th) {
                return "";
            }
            return str;
        }
        return "";
    }

    private void reopenPanelAfterEditor(String str) {
        this.panel.showSection(1);
        this.panel.open();
        this.panel.setStatus(str);
        this.pad.setVisibility(4);
        syncPadHidden();
    }

    private void rescanControllers() {
        int i4;
        int i5;
        int i = scanControllers();
        int i2 = this.controllerCount;
        i5 = 1;
        if (i2 > 0) {
            i4 = i5;
        } else {
            i4 = 0;
        }
        this.controllerCount = i;
        if (i <= 0) {
            i5 = 0;
        }
        if (i4 != i5) {
            if (i4 != 0 && i5 != 0) {
                PadOverlay padOverlay = this.pad;
                if (padOverlay != null) {
                    padOverlay.releaseControllerInputs();
                }
            }
            String str = new StringBuilder("[pad] physical controllers in use: ").append(i).toString();
            Log.mi("McdShell", str);
            ShellLog.append(getFilesDir(), "i", "McdShell", str);
            syncPadHidden();
        }
        this.controllerHandler.removeCallbacks(this.controllerRescan);
        this.controllerHandler.postDelayed(this.controllerRescan, 600L);
    }

    private void rumbleTap(String str, int i) {
        if (this.settings.rumble() && (i != 1 || !"stick_l".equals(str))) {
            Vibrator vibrator = this.vibrator;
            if (vibrator != null) {
                try {
                    vibrator.vibrate(VibrationEffect.createOneShot(15L, -1));
                } catch (Throwable throwable) {
                    Log.w("McdShell", "vibrate threw", throwable);
                    return;
                }
                return;
            }
        }
    }

    /* WARNING: 1 jump could not be structured. The Java below may not match the bytecode exactly; check the Smali. */
    private int scanControllers() {
        int i4;
        int i5;
        try {
            int[] iArr = InputDevice.getDeviceIds();
            int i2 = iArr.length;
            i5 = 0;
            i4 = i5;
        L9:
            while (true) {
                if (i5 < i2) {
                    InputDevice inputDevice = InputDevice.getDevice(iArr[i5]);
                    if (inputDevice != null && !inputDevice.isVirtual()) {
                        int i3 = inputDevice.getSources();
                        if ((16777232 & i3) != 0) {
                            if (i4 == 0) {
                                String str = inputDevice.getName();
                                String str2 = Integer.toHexString(i3);
                                String str3 = new StringBuilder().append("[pad] counting ").append(str).append(" (sources 0x").append(str2).append(")").toString();
                                Log.mi("McdShell", str3);
                                ShellLog.append(getFilesDir(), "i", "McdShell", str3);
                            }
                        }
                    }
                }
            }
        } catch (Throwable throwable) {
            String str4 = String.valueOf(throwable);
            Log.w("McdShell", new StringBuilder("controller scan failed, keeping the last count: ").append(str4).toString());
            return this.controllerCount;
        }
        i4++;
        i5++;
        goto L9;
    }

    private void startControllerWatch() {
        try {
            InputManager inputManager = (InputManager) getSystemService("input");
            this.inputManager = inputManager;
            if (inputManager == null) {
                return;
            } else {
                AnonymousClass5 anonymousClass5 = new InputDeviceListener() {
                    public void onInputDeviceAdded(int i) {
                        GameActivity.m_$$Nest$mrescanControllers(GameActivity.this);
                    }
                
                    public void onInputDeviceChanged(int i) {
                        GameActivity.m_$$Nest$mrescanControllers(GameActivity.this);
                    }
                
                    public void onInputDeviceRemoved(int i) {
                        GameActivity.m_$$Nest$mrescanControllers(GameActivity.this);
                    }
                };
                this.controllerListener = anonymousClass5;
                this.inputManager.registerInputDeviceListener(anonymousClass5, this.controllerHandler);
                rescanControllers();
            }
        } catch (Throwable throwable) {
            String str = String.valueOf(throwable);
            Log.w("McdShell", new StringBuilder("controller watch unavailable: ").append(str).toString());
            return;
        }
    }

    private void startCopy(File file, File file2) {
        String str;
        String str2;
        PackMigrationView packMigrationView = this.migration;
        if (I18n.sChinese) {
            str = "\u6b63\u5728\u51c6\u5907\u6e38\u620f\u8d44\u4ea7";
        } else {
            str = "Preparing game assets";
        }
        packMigrationView.setTitleText(str);
        PackMigrationView packMigrationView2 = this.migration;
        if (I18n.sChinese) {
            str2 = "\u9996\u6b21\u542f\u52a8\uff1a\u628a\u8d44\u4ea7\u590d\u5236\u5230\u5e94\u7528\u76ee\u5f55\uff0c\u4e4b\u540e\u4e0d\u518d\u590d\u5236";
        } else {
            str2 = "First launch: copy assets into the app directory, not copied again afterwards";
        }
        packMigrationView2.setStatus(str2);
        this.migration.setVisibility(0);
        new Thread(new Runnable() {
            public void run() {
                AnonymousClass1 anonymousClass1 = new com.ghjicb.mcd.PackInstaller.Listener() {
                    public void onMessage(String str) {
                        Log.mi("McdShell", new StringBuilder("pack: ").append(str).toString());
                        AnonymousClass8.this.this$0.runOnUiThread(new Runnable() {
                            public void run() {
                                GameActivity.m_$$Nest$fgetmigration(AnonymousClass1.this.this$1.this$0).setStatus(str);
                            }
                        });
                    }
                
                    public void onProgress(long j, long j2, String str) {
                        AnonymousClass8.this.this$0.runOnUiThread(new Runnable() {
                            public void run() {
                                GameActivity.m_$$Nest$fgetmigration(AnonymousClass1.this.this$1.this$0).setProgress(j, j2, str);
                            }
                        });
                    }
                };
                Result result = BundledPackInstaller.install(GameActivity.this, file2, anonymousClass1);
                String str = String.valueOf(result);
                String str2 = PackInstaller.describe(file2);
                Log.mi("McdShell", new StringBuilder("pack install -> ").append(str).append(" (").append(str2).append(")").toString());
                GameActivity.this.runOnUiThread(new Runnable() {
                    public void run() {
                        GameActivity.m_$$Nest$monPackResult(AnonymousClass8.this.this$0, result, AnonymousClass8.this.val$target);
                    }
                });
            }
        }, "pack-install").start();
    }

    private void syncSettingsFromHost() {
        int i2;
        try {
            ShellSettings shellSettings = this.settings;
            if (Native.menuGet(4) != 0) {
                i2 = 1;
            } else {
                i2 = 0;
            }
            shellSettings.setOpMode(i2);
        } catch (Throwable throwable) {
            Log.w("McdShell", "menuGet(4) threw", throwable);
        }
        try {
            int i3 = Native.perfPinGet();
            this.settings.setFpsEffective(i3);
            if (!this.settings.hasFpsChoice()) {
                this.settings.setFpsPin(ShellSettings.normalizePin(i3));
            }
        } catch (Throwable throwable2) {
            Log.w("McdShell", "perfPinGet threw", throwable2);
        }
    }

    private void warnLegacyEnvRows(File file) {
        String str;
        String str4;
        if (I18n.sChinese) {
            str = "env.txt \u6709 ";
        } else {
            str = "env.txt has ";
        }
        File file2 = new File(file, "env.txt");
        try {
            if (file2.isFile() && file2.length() <= 1048576L) {
                List list = EnvFile.rowsNaming(new String(Files.readAllBytes(file2.toPath()), StandardCharsets.UTF_8), PACK_CANDIDATES);
                if (!list.isEmpty()) {
                    String str2 = String.join("\n", list);
                    int i4 = list.size();
                    Log.w("McdShell", new StringBuilder("env.txt still names an absolute pack path (").append(i4).append(" row(s)):\n").append(str2).toString());
                    File file3 = getFilesDir();
                    String str3 = String.valueOf(file);
                    int i6 = list.size();
                    ShellLog.append(file3, "w", "McdShell", new StringBuilder("env.txt in ").append(str3).append(" still names an absolute pack path (").append(i6).append(" row(s)); the host reads those rows after the launch array and with overwrite, so the game reads that folder instead of the pack:\n").append(str2).toString());
                    int i7 = list.size();
                    StringBuilder stringBuilder = new StringBuilder(str).append(i7);
                    if (I18n.sChinese) {
                        str4 = " \u884c\u7edd\u5bf9\u8def\u5f84\u4ecd\u6307\u5411\u5916\u90e8\u76ee\u5f55";
                    } else {
                        str4 = " lines still point at an external directory";
                    }
                    this.legacyEnvNotice = stringBuilder.append(str4).toString();
                }
            }
        } catch (Throwable throwable) {
            Log.w("McdShell", "reading env.txt for legacy rows threw", throwable);
            return;
        }
    }

    private static void writeText(File file, String str) {
        try {
            Files.write(file.toPath(), str.getBytes(StandardCharsets.UTF_8), new OpenOption[0]);
        } catch (Throwable th) {
        }
    }

    private int zipTree(File file, File file2, ZipOutputStream zipOutputStream) throws IOException {
        int i5;
        int i6;
        File[] fileArr = file2.listFiles();
        if (fileArr == null) {
            return 0;
        } else {
            int i2 = fileArr.length;
            i6 = 0;
            i5 = i6;
            while (i6 < i2) {
                File file3 = fileArr[i6];
                String str = file.toURI().relativize(file3.toURI()).getPath();
                if (file3.isDirectory()) {
                    i5 += zipTree(file, file3, zipOutputStream);
                } else {
                    zipOutputStream.putNextEntry(new ZipEntry(str));
                    BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(file3));
                    try {
                        byte[] bArr = new byte[65536];
                        while (true) {
                            int i4 = bufferedInputStream.read(bArr);
                            if (i4 > 0) {
                                zipOutputStream.write(bArr, 0, i4);
                                continue;
                            }
                        }
                    } catch (Throwable throwable) {
                        try {
                            bufferedInputStream.close();
                        } catch (Throwable throwable2) {
                            throwable.addSuppressed(throwable2);
                        }
                        throw throwable;
                    }
                    bufferedInputStream.close();
                    zipOutputStream.closeEntry();
                    i5++;
                }
                i6++;
            }
            return i5;
        }
    }

    public boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
        logControllerMotion(getFilesDir(), motionEvent);
        if (this.settings != null && isPhysicalControllerEvent(motionEvent)) {
            boolean z = this.settings.controllerInput();
            Log.mi("McdInput", "DIAG motion enabled=" + z);
            if (!this.panelOpen && z) {
                handleControllerMotionEvent(motionEvent);
            }
            return true;
        } else {
            return super.dispatchGenericMotionEvent(motionEvent);
        }
    }

    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        logControllerKey(getFilesDir(), keyEvent);
        int i = keyEvent.getKeyCode();
        if (i != 4 && i != 24 && i != 25 && i != 164 && this.settings != null) {
            if (!isPhysicalControllerEvent(keyEvent)) {
                int i2 = keyEvent.getKeyCode();
                if (i2 >= 19 || i2 > 22) {
                    return super.dispatchKeyEvent(keyEvent);
                }
            }
            boolean z = this.settings.controllerInput();
            Log.mi("McdInput", "DIAG key enabled=" + z);
            if (!this.panelOpen && z) {
                handleControllerKeyEvent(keyEvent);
            }
            return true;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    /* renamed from: lambda$installCrashLog$4$com-ghjicb-mcd-GameActivity */
    void mlambda$installCrashLog$4$com_ghjicb_mcd_GameActivity(UncaughtExceptionHandler uncaughtExceptionHandler, Thread thread, Throwable throwable) {
        try {
            File file = getFilesDir();
            String str = thread.getName();
            String str2 = ShellLog.formatStack(throwable);
            ShellLog.append(file, "e", "McdShell", new StringBuilder("uncaught in ").append(str).append("\n").append(str2).toString());
        } catch (Throwable th) {
        }
        if (uncaughtExceptionHandler != null) {
            uncaughtExceptionHandler.uncaughtException(thread, throwable);
        }
    }

    /* renamed from: lambda$queueHold$3$com-ghjicb-mcd-GameActivity */
    void mlambda$queueHold$3$com_ghjicb_mcd_GameActivity(String str) {
        drainHold(str);
    }

    /* renamed from: lambda$queueLifecycle$2$com-ghjicb-mcd-GameActivity */
    void mlambda$queueLifecycle$2$com_ghjicb_mcd_GameActivity(int i, String str) {
        long j = System.nanoTime();
        try {
            Native.lifecycle(i);
        } catch (Throwable throwable) {
            Log.w("McdShell", new StringBuilder("lifecycle(").append(i).append(") threw").toString(), throwable);
            File file = getFilesDir();
            String str2 = String.valueOf(throwable);
            ShellLog.append(file, "w", "McdShell", new StringBuilder("lifecycle(").append(i).append(") for ").append(str).append(" threw ").append(str2).toString());
            return;
        }
        long j2 = (System.nanoTime() - j) / 1000000L;
        Log.mi("McdShell", new StringBuilder("lifecycle(").append(i).append(") for ").append(str).append(": ").append(j2).append(" ms").toString());
        if (j2 >= 800L) {
            ShellLog.append(getFilesDir(), "w", "McdShell", new StringBuilder("lifecycle(").append(i).append(") for ").append(str).append(" took ").append(j2).append(" ms: the host's background path (audio suspend spins on in_cb, graphics suspend waits for in-flight calls and drains the queues) blocked it; on the UI thread this was the background ANR").toString());
        }
    }

    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        DriverPicker.handleResult(this, i, i2, intent);
    }

    public void onBackPressed() {
        LayoutEditor layoutEditor = this.editor;
        if (layoutEditor != null && layoutEditor.getVisibility() == 0) {
            Log.mi("McdShell", "back: cancelling the layout editor");
            this.editorHost.onCancel();
            return;
        } else {
            if (this.panelOpen) {
                Log.mi("McdShell", "back: closing the panel");
                closeSettings();
                return;
            } else {
                long j = SystemClock.uptimeMillis();
                if (j - this.lastBackAt < 500L) {
                    Log.mi("McdShell", "back: the same gesture (dropped)");
                    return;
                } else {
                    this.lastBackAt = j;
                    Log.mi("McdShell", "back: sending the game's own back (pad B)");
                    this.pad.tapGameButton(2L);
                    return;
                }
            }
        }
    }

    /* WARNING: 3 jumps could not be structured; exception handler shown outside its try block. The Java below may not match the bytecode exactly; check the Smali. */
    protected void onCreate(Bundle bundle) {
        File file2;
        String str;
        String str2;
        String str12;
        File file3;
        String str5;
        long j;
        String str6;
        int i9;
        int i11;
        super.onCreate(bundle);
        File file = new File(getFilesDir(), "host");
        file2 = new File(file, "libdmplay.so");
        try {
            if (!file.isDirectory() && !file.mkdirs()) {
                str = String.valueOf(file);
                throw new IllegalStateException(new StringBuilder("cannot create ").append(str).toString());
            } else {
                str2 = getApplicationInfo().nativeLibraryDir;
            }
        } catch (Throwable throwable4) {
            str12 = String.valueOf(file2);
            Log.me("McdShell", new StringBuilder("cannot load the host from ").append(str12).toString(), throwable4);
            finish();
            return;
        }
        try {
            j = getPackageManager().getPackageInfo(getPackageName(), 0).lastUpdateTime;
        } catch (Throwable throwable) {
            try {
                String str3 = String.valueOf(throwable);
                Log.w("McdShell", new StringBuilder("package info: ").append(str3).toString());
                j = 0L;
            L71:
                file3 = new File(file, ".host_stamp");
                String str4 = getPackageName();
                str5 = new StringBuilder().append(j).append("/").append(str4).toString();
                str6 = "";
            } catch (Throwable th) {
                str12 = String.valueOf(file2);
                Log.me("McdShell", new StringBuilder("cannot load the host from ").append(str12).toString(), throwable4);
                finish();
                return;
            }
            try {
                if (file3.isFile()) {
                    str6 = new String(Files.readAllBytes(file3.toPath()), "UTF-8").trim();
                }
            } catch (Throwable throwable2) {
                try {
                    String str7 = String.valueOf(throwable2);
                    Log.w("McdShell", new StringBuilder("host stamp read: ").append(str7).toString());
                Lc2:
                    File file4 = new File(str2, "libdmplay.so");
                    if (file2.isFile() && str5.equals(str6)) {
                        i9 = 0;
                    } else {
                        i9 = 1;
                    }
                    if (i9 != 0) {
                        String str8 = String.valueOf(file4);
                        String str9 = String.valueOf(file2);
                        Log.mi("McdShell", new StringBuilder("laying down the host of this install: ").append(str8).append(" -> ").append(str9).toString());
                        copyFile(file4, file2);
                    }
                    String[] strArr = HOOK_LIBS;
                    int i10 = strArr.length;
                    i11 = 0;
                L101:
                    while (true) {
                        if (i11 < i10) {
                            String str10 = strArr[i11];
                            File file5 = new File(file, str10);
                            if (i9 != 0 || !file5.isFile()) {
                                copyFile(new File(str2, str10), file5);
                            }
                        }
                    }
                } catch (Throwable th) {
                    str12 = String.valueOf(file2);
                    Log.me("McdShell", new StringBuilder("cannot load the host from ").append(str12).toString(), throwable4);
                    finish();
                    return;
                }
                i11++;
                goto L101;
            }
            goto Lc2;
        }
        goto L71;
    // catch (Throwable) handler
        Throwable throwable3 = <caught exception>;
        try {
            String str11 = String.valueOf(throwable3);
            Log.w("McdShell", new StringBuilder().append("host stamp write: ").append(str11).toString());
            System.load(file2.getAbsolutePath());
        } catch (Throwable th) {
            String str12 = String.valueOf(file2);
            Log.me("McdShell", new StringBuilder("cannot load the host from ").append(str12).toString(), throwable4);
            finish();
            return;
        }
        SurfaceView surfaceView = new SurfaceView(this);
        this.surfaceView = surfaceView;
        surfaceView.getHolder().addCallback(this);
        this.settings = new ShellSettings(this);
        installCrashLog();
        prepareDriver();
        prepareMods();
        FrameLayout frameLayout = new FrameLayout(this);
        SurfaceView surfaceView2 = this.surfaceView;
        frameLayout.addView(surfaceView2, new LayoutParams(-1, -1));
        PadOverlay padOverlay = new PadOverlay(this);
        this.pad = padOverlay;
        padOverlay.setPadAlpha(this.settings.padAlpha());
        frameLayout.addView(this.pad, new LayoutParams(-1, -1));
        this.pad.setLayout(this.settings.padLayout());
        startControllerWatch();
        syncPadHidden();
        FpsOverlay fpsOverlay = new FpsOverlay(this);
        this.fpsOverlay = fpsOverlay;
        frameLayout.addView(fpsOverlay, new LayoutParams(-1, -1));
        this.fpsOverlay.setReadout(this.settings.fpsOverlay());
        SettingsPanel settingsPanel = new SettingsPanel(this, this.settings, this.panelHost);
        this.panel = settingsPanel;
        settingsPanel.setVisibility(8);
        frameLayout.addView(this.panel, new LayoutParams(-1, -1));
        LayoutEditor layoutEditor = new LayoutEditor(this, this.pad, this.editorHost);
        this.editor = layoutEditor;
        layoutEditor.setVisibility(8);
        frameLayout.addView(this.editor, new LayoutParams(-1, -1));
        PackMigrationView packMigrationView = new PackMigrationView(this);
        this.migration = packMigrationView;
        packMigrationView.setVisibility(8);
        frameLayout.addView(this.migration, new LayoutParams(-1, -1));
        this.pad.setOnSettings(() -> $r8$lambda$3hMNFKpQ9me2623dXCNFjqjEKbo(this));
        this.pad.setCallbacks(new Callbacks() {
            public void onControlDown(String str, int i) {
                GameActivity.m_$$Nest$mrumbleTap(GameActivity.this, str, i);
            }
        
            public void onSelect(String str, int i) {
                if (GameActivity.m_$$Nest$fgeteditor(GameActivity.this) != null && GameActivity.m_$$Nest$fgeteditor(GameActivity.this).getVisibility() == 0) {
                    GameActivity.m_$$Nest$fgeteditor(GameActivity.this).setSelected(str);
                }
            }
        });
        PadOverlay padOverlay2 = this.pad;
        if (padOverlay2 != null) {
            padOverlay2.setTraceLog(this.settings.touchTrace());
        }
        this.vibrator = (Vibrator) getSystemService("vibrator");
        setContentView(frameLayout);
        fullscreen();
        if (!ensureAllFilesAccess()) {
            return;
        } else {
            preparePack();
            return;
        }
    }

    protected void onDestroy() {
        PadOverlay padOverlay = this.pad;
        if (padOverlay != null) {
            padOverlay.releaseControllerInputs();
        }
        try {
            InputManager inputManager = this.inputManager;
            if (inputManager != null) {
                InputDeviceListener inputDeviceListener = this.controllerListener;
                if (inputDeviceListener != null) {
                    inputManager.unregisterInputDeviceListener(inputDeviceListener);
                }
            }
            this.controllerHandler.removeCallbacks(this.controllerRescan);
        } catch (Throwable th) {
        }
        Handler handler = this.bootTimer;
        if (handler != null) {
            handler.removeCallbacks(this.bootTick);
            this.bootTimer = null;
        }
        int i = Process.myPid();
        boolean z = isFinishing();
        Log.mi("McdShell", new StringBuilder("onDestroy pid=").append(i).append(" finishing=").append(z).toString());
        this.hostCalls.shutdownNow();
        super.onDestroy();
    }

    protected void onPause() {
        long j = this.bootResumeAt;
        if (j > 0L) {
            this.bootRunMs = this.bootRunMs + (SystemClock.elapsedRealtime() - this.bootResumeAt);
            this.bootResumeAt = 0L;
        }
        super.onPause();
        int i2 = Process.myPid();
        boolean z = this.launched;
        boolean z2 = isFinishing();
        Log.mi("McdShell", new StringBuilder("onPause pid=").append(i2).append(" launched=").append(z).append(" finishing=").append(z2).toString());
        PadOverlay padOverlay = this.pad;
        if (padOverlay != null) {
            padOverlay.cancelAll();
        }
        if (this.launched) {
            queueLifecycle(0, "onPause");
        }
    }

    protected void onResume() {
        if (!this.panelOpen) {
            PadOverlay padOverlay = this.pad;
            if (padOverlay == null || !padOverlay.editMode()) {
                this.bootResumeAt = SystemClock.elapsedRealtime();
            }
        }
        super.onResume();
        int i = Process.myPid();
        boolean z = this.launched;
        boolean z2 = this.surfaceReady;
        String str = new StringBuilder("onResume pid=").append(i).append(" launched=").append(z).append(" surfaceReady=").append(z2).toString();
        Log.mi("McdShell", str);
        if (this.launched) {
            queueLifecycle(1, "onResume");
            return;
        } else {
            if (this.permBlocked && !this.packReady && ensureAllFilesAccess()) {
                this.permBlocked = false;
                Log.mi("McdShell", "all-files access granted while away: retrying the pack");
                PackMigrationView packMigrationView = this.migration;
                if (packMigrationView != null) {
                    packMigrationView.setVisibility(8);
                }
                preparePack();
            }
            return;
        }
    }

    protected void onStart() {
        super.onStart();
        int i = Process.myPid();
        Log.mi("McdShell", new StringBuilder("onStart pid=").append(i).toString());
    }

    protected void onStop() {
        PadOverlay padOverlay = this.pad;
        if (padOverlay != null) {
            padOverlay.releaseControllerInputs();
        }
        int i = Process.myPid();
        boolean z = isFinishing();
        Log.mi("McdShell", new StringBuilder("onStop pid=").append(i).append(" finishing=").append(z).toString());
        super.onStop();
    }

    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            PadOverlay padOverlay = this.pad;
            if (padOverlay != null) {
                padOverlay.releaseControllerInputs();
                return;
            }
        } else {
            fullscreen();
        }
    }

    public void showPadImmediately() {
        this.bootRunMs = 25000L;
        this.bootResumeAt = 0L;
        syncPadHidden();
    }

    public void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
        Native.setSurface(surfaceHolder.getSurface());
    }

    public void surfaceCreated(SurfaceHolder surfaceHolder) {
        Native.setSurface(surfaceHolder.getSurface());
        this.surfaceReady = true;
        maybeLaunch();
    }

    public void surfaceDestroyed(SurfaceHolder surfaceHolder) {
        Native.setSurface(null);
    }

    void syncPadHidden() {
        boolean z2;
        long j3;
        boolean z3;
        List list;
        if (this.pad != null) {
            boolean z = this.settings.padShown();
            z3 = false;
            if (!z) {
                z2 = z3;
            } else {
                z2 = true;
            }
            long j = this.bootRunMs;
            long j2 = this.bootResumeAt;
            j3 = 0L;
            if (j2 > j3) {
                j3 = SystemClock.elapsedRealtime() - this.bootResumeAt;
            }
            if (j + j3 < 25000L) {
                z3 = true;
            }
            if (z2) {
                list = PadHider.hiddenList(this);
            } else {
                ArrayList arrayList = new ArrayList(Arrays.asList(PadOverlay.GAME_CONTROLS));
                arrayList.add("plus");
                arrayList.add("settings");
                list = arrayList;
            }
            this.pad.setHiddenControls(list);
            this.pad.setBootCover(z3);
            if (z3 && this.bootTimer == null) {
                Handler handler = new Handler(getMainLooper());
                this.bootTimer = handler;
                handler.postDelayed(this.bootTick, 1000L);
            }
        }
    }
}
