package com.ghjicb.mcd;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.provider.Settings;
import android.os.SystemClock;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.util.Log;
import android.view.MotionEvent;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.Toast;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.Arrays;
import java.util.Comparator;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.IOException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * The shell: one SurfaceView, the host library loaded beside it, the game's data pack handed over.
 *
 * <p>The host library is loaded from {@code files/host/}, not from the APK's native library
 * directory. The reason is in the host's own {@code vk_init}: it hands adrenotools
 * {@code dladdr(vk_init)}'s directory as {@code hookLibDir}, and adrenotools unpacks its hooks
 * into that directory. The APK's library directory is read-only, so a host loaded from there
 * cannot install its hooks and falls back to the system driver. Loading the host from a writable
 * directory of the app's own fixes that: the hook libraries are copied there too.
 *
 * <p>Input: the host has no touch handling of its own (front_player.c dm_pad_input: "the app
 * routes the touches"), so the shell forwards the screen's touches as the game's touch screen
 * and, later, the on-screen buttons as the controller's buttons.
 */
public final class GameActivity extends Activity implements SurfaceHolder.Callback {

    private static final String TAG = "McdShell";

    /**
     * The packs the player may already have: the source of the first-run copy and the fallback, <b>best
     * first</b>. {@link #findSource()} takes the first entry that is a readable directory, so a device with
     * both folders keeps using the new one while a player who still has everything in the port's old folder
     * (汉化/…) keeps playing from it. Nothing is ever deleted from either folder: the shell only reads.
     *
     * <p>The shell does not run from them: it runs from {@link #preparePack()}'s target under
     * {@code Android/data/<package>/files} (APP_ASSETS.md). An Intent extra ("pack") still overrides everything,
     * for debugging.
     */
    private static final String[] PACK_CANDIDATES = {
            "/storage/emulated/0/Minecraft Dungeons",              // the folder the player is expected to have
            "/storage/emulated/0/汉化/Minecraft Dungeons",          // the port's old folder: fallback only
    };
    /** What the messages name when no candidate exists: the folder the player is expected to create. */
    private static final String DEFAULT_PACK = PACK_CANDIDATES[0];
    private static final String TITLE_ID = "01006C100EC08000";

    /** The hook libraries adrenotools needs, beside the host in its writable directory. */
    private static final String[] HOOK_LIBS = {
            "libadrenotools.so",
            "libmain_hook.so",
            "libhook_impl.so",
            "libgsl_alloc_hook.so",
            "libfile_redirect_hook.so",
    };

    private SurfaceView surfaceView;
    private FpsOverlay fpsOverlay;
    private LayoutEditor editor;
    /** The layout as it was when the editor opened: 取消 puts this back, 保存 forgets it. */
    private PadLayout layoutSnapshot;
    private Vibrator vibrator;
    private PadOverlay pad;
    // t120: a physical controller present means every on-screen button must go away, and come back when it leaves.
    private int controllerCount;
    private android.hardware.input.InputManager inputManager;
    private android.hardware.input.InputManager.InputDeviceListener controllerListener;
    private final android.os.Handler controllerHandler = new android.os.Handler(android.os.Looper.getMainLooper());
    private final Runnable controllerRescan = new Runnable() {
        @Override public void run() { rescanControllers(); }
    };
    private SettingsPanel panel;
    private ShellSettings settings;
    /** The data pack the host runs from: the panel's rows are also written into its env.txt. */
    private File packDir;
    private boolean launched;
    /** Shown while the first-run asset copy runs; the game has no picture yet. */
    private PackMigrationView migration;    /** The all-files prompt was shown and we returned: onResume retries the copy once the grant lands. */
    private boolean permBlocked;

    /** t127: when this process came up. The first thirty seconds hide the game's buttons (see syncPadHidden). */
    /** t127: lifts the intro cover thirty seconds after launch. */
    private android.os.Handler bootTimer;
    /** t128: the intro cover counts GAME time, not wall time - the panel pauses the game, going to the background pauses it, and
     *  neither should eat the thirty seconds the cover is meant to last. */
    private long bootRunMs;
    private long bootResumeAt;

    /** t128: checks the cover every second while it is up; the cover is measured in game time, so a fixed one-shot timer is wrong. */
    private final Runnable bootTick = new Runnable() {
        @Override public void run() {
            if (pad == null) { bootTimer = null; return; }
            long now = bootRunMs + (bootResumeAt > 0 ? android.os.SystemClock.elapsedRealtime() - bootResumeAt : 0L);
            if (now >= 25000L) { bootTimer = null; pad.setBootCover(false); syncPadHidden(); return; }
            bootTimer.postDelayed(this, 1000L);
        }
    };

    private final long bootAt = android.os.SystemClock.elapsedRealtime();

    /** Where the host will run from: the app's external files dir, the old pack on a fallback, or an extra. */
    private String pack;
    /** The pack is decided and ready: the copy finished, was skipped, or the shell fell back. */
    private boolean packReady;
    /** Set when the pack's env.txt still names the player's folder: shown in the panel footer (see warnLegacyEnvRows). */
    private String legacyEnvNotice;
    /** The SurfaceView has a surface: launching before this would hand the host a null window. */
    private boolean surfaceReady;
    /** The panel (or the layout editor it hands over to) is up: the gear must not open a second one. */
    private boolean panelOpen;
    /** The bundled Vulkan driver, once unpacked; null = let the host use the system driver. */
    private String driverPath;
    /**
     * Host calls that can block for a while run here, not on the UI thread: {@code Native.hold} goes through
     * the host's audio suspend, which stops every output and (on resume) joins its silent sink. Doing that
     * inside the gear's ACTION_DOWN made the touch queue wait; when it took seconds the system killed the
     * process and the player saw a crash on opening the panel.
     */
    private final ExecutorService hostCalls = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "shell-hostcall");
        t.setDaemon(true);
        return t;
    });
    /** The hold state the UI asked for and the one the host has: the worker reconciles them, in order. */
    private final AtomicBoolean holdWanted = new AtomicBoolean(false);
    /** When the last back was sent: a repeated dispatch of the same gesture inside 500 ms is dropped. */
    private long lastBackAt;
    private boolean hostHeld;   // worker thread only: the last hold value the host accepted

    static {
        try {
            System.loadLibrary("adrenotools");
        } catch (Throwable t) {
            Log.w(TAG, "libadrenotools.so not loaded: " + t);
        }
    }


    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        File hostDir = new File(getFilesDir(), "host");
        File host = new File(hostDir, "libdmplay.so");
        try {
            if (!hostDir.isDirectory() && !hostDir.mkdirs()) {
                throw new IllegalStateException("cannot create " + hostDir);
            }
            String libDir = getApplicationInfo().nativeLibraryDir;
            // A reinstall must bring the host with it. The old rule was "copy only when missing", so the player who
            // installed a new APK kept the previous build's libdmplay.so (files/host survives an upgrade, and the
            // update looked like it did nothing) - that is exactly what happened with the 0.4.1-stick build. The
            // APK's install time is written into files/host/.host_stamp; a different stamp means this APK's host has
            // not been laid down yet. One copy per upgrade, none per launch.
            long apkTime = 0;
            try {
                apkTime = getPackageManager().getPackageInfo(getPackageName(), 0).lastUpdateTime;
            } catch (Throwable t) {
                Log.w(TAG, "package info: " + t);
            }
            File stamp = new File(hostDir, ".host_stamp");
            String want = apkTime + "/" + getPackageName();
            String have = "";
            try {
                if (stamp.isFile()) {
                    have = new String(java.nio.file.Files.readAllBytes(stamp.toPath()), "UTF-8").trim();
                }
            } catch (Throwable t) {
                Log.w(TAG, "host stamp read: " + t);
            }
            File src = new File(libDir, "libdmplay.so");
            boolean fresh = !host.isFile() || !want.equals(have);
            if (fresh) {
                Log.i(TAG, "laying down the host of this install: " + src + " -> " + host);
                copyFile(src, host);
            }
            for (String name : HOOK_LIBS) {
                File dst = new File(hostDir, name);
                if (fresh || !dst.isFile()) {
                    copyFile(new File(libDir, name), dst);
                }
            }
            if (fresh) {
                try {
                    java.nio.file.Files.write(stamp.toPath(), want.getBytes("UTF-8"));
                } catch (Throwable t) {
                    Log.w(TAG, "host stamp write: " + t);
                }
            }
            System.load(host.getAbsolutePath());
        } catch (Throwable t) {
            Log.e(TAG, "cannot load the host from " + host, t);
            finish();
            return;
        }
        surfaceView = new SurfaceView(this);
        surfaceView.getHolder().addCallback(this);
        settings = new ShellSettings(this);
        installCrashLog();
        prepareDriver();
        prepareMods();
        FrameLayout root = new FrameLayout(this);
        root.addView(surfaceView, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        pad = new PadOverlay(this);
        pad.setPadAlpha(settings.padAlpha());   // 按键不透明度: the slider's last position, 60% by default
        root.addView(pad, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        // the gamepad draws the player's own layout (the 「操控」section's editor saves it here)
        pad.setLayout(settings.padLayout());
        // t42: 手柄按键 off = the ten game buttons are hidden from the first frame; the gear and ＋ are never part of that set.
        startControllerWatch();   // t120: before the first syncPadHidden, so a pad already plugged in hides the buttons at once
        syncPadHidden();
        fpsOverlay = new FpsOverlay(this);
        root.addView(fpsOverlay, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        fpsOverlay.setReadout(settings.fpsOverlay());
        panel = new SettingsPanel(this, settings, panelHost);
        panel.setVisibility(View.GONE);
        root.addView(panel, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        editor = new LayoutEditor(this, pad, editorHost);
        editor.setVisibility(View.GONE);
        root.addView(editor, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        migration = new PackMigrationView(this);
        migration.setVisibility(View.GONE);
        root.addView(migration, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        pad.setOnSettings(this::openSettings);
        pad.setCallbacks(new PadOverlay.Callbacks() {
            @Override
            public void onControlDown(String name, int kind) {
                rumbleTap(name, kind);
            }

            @Override
            public void onSelect(String name, int kind) {
                if (editor != null && editor.getVisibility() == View.VISIBLE) editor.setSelected(name);
            }
        });
        if (pad != null) pad.setTraceLog(settings.touchTrace());
        vibrator = (Vibrator) getSystemService(VIBRATOR_SERVICE);
        setContentView(root);
        fullscreen();
        if (!ensureAllFilesAccess()) {
            return;   // 权限页已经铺好：资产读不到，启动只会 abort
        }
        preparePack();
    }

    /** Immersive full screen: no status bar, no navigation bar, the picture fills the display. */
    private void fullscreen() {
        // Both APIs: the platform one (30+) and the older flags some builds still honour.
        getWindow().setDecorFitsSystemWindows(false);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN
                | WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        View decor = getWindow().getDecorView();
        decor.setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                        | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
        WindowInsetsController c = getWindow().getInsetsController();
        if (c != null) {
            c.hide(WindowInsets.Type.systemBars());
            c.setSystemBarsBehavior(WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
        }
    }

    @Override
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) {
            fullscreen();
        }
    }

    // ---- 操控: the layout editor, and the rumble on a control press ----

    /** 15 ms at the default amplitude: a click under the thumb, not a buzz. Shorter than the tap itself, so a
     *  fast press-release still feels like one event rather than a hum. */
    private static final long RUMBLE_MS = 15;

    // The editor has one exit (the system back key): the drags and the skin size already wrote into the pad's
    // draft, so exiting persists it and returns to the panel's 操控 section.
    private final LayoutEditor.Listener editorHost = new LayoutEditor.Listener() {
        @Override
        public void onScale(float scale) {
            if (pad != null && editor != null && editor.selectedName() != null) {
                pad.setSelectedScale(editor.selectedName(), scale);
            }
        }

        @Override
        public void onSkinScale(float scale) {
            if (pad != null && editor != null && editor.selectedName() != null) {
                pad.setSelectedSkinScale(editor.selectedName(), scale);
            }
        }

        @Override
        public void onSave() {
            settings.setPadLayout(pad.currentLayout());
            pad.setEditMode(false);
            editor.close();
            layoutSnapshot = null;
            reopenPanelAfterEditor("已保存：" + settings.layoutLabel() + "（位置、大小已持久化，PadOverlay 立即按它绘制）");
        }

        @Override
        public void onCancel() {
            // restore from what is actually stored (the definition of "what it was before I opened this")
            pad.setLayout(settings.padLayout());
            pad.setEditMode(false);
            editor.close();
            layoutSnapshot = null;
            reopenPanelAfterEditor("已取消：布局恢复到进入编辑前的状态");
        }
    };

    /** The 按键布局 row: hand the pad to the editor, with a snapshot the cancel can return to. */
    private void openLayoutEditor() {
        if (editor == null || pad == null || !panelOpen || editor.getVisibility() == View.VISIBLE) return;
        pad.setLayout(settings.padLayout());
        layoutSnapshot = pad.currentLayout();
        pad.cancelAll();
        panel.close();
        pad.setVisibility(View.VISIBLE);
        pad.setEditMode(true);
        editor.open();   // the game stays held (the panel already queued it; the editor never lifts it)
    }

    /**
     * The one place that decides what the pad hides (t42). Two things can hide the ten game buttons: the 手柄按键 switch being
     * off, and the scene gate saying this screen is a bag/map/menu. Keeping both inputs here is what stops the switch from
     * releasing the buttons on a screen that is still hiding them (AUDIT_T40 B1) - every caller asks, nobody decides.
     */
    private void syncPadHidden() {
        if (pad == null) return;
        // t120: a connected pad hides every button, like the panel switch. Unlike pad5 the count is re-read from the system each
        // time instead of being cached only inside the listener, so a missed event cannot leave the pad hidden forever.
        boolean off = !settings.padShown() || controllerCount > 0;
        java.util.Collection<String> hide = null;
        // t127 (player's rule): the first thirty seconds after the launcher is tapped hide the game's buttons whatever the classifier
        // says. The intro is a movie, then a dark save-slot splash, then the title card - three screens the host calls "play", which
        // put the whole pad on top of the loading art. The gear stays (it opens this panel); only the game controls go.
        long bootNow = bootRunMs + (bootResumeAt > 0 ? android.os.SystemClock.elapsedRealtime() - bootResumeAt : 0L);
        boolean bootCover = bootNow < 25000L;
        if (bootCover || off) {
            hide = java.util.Arrays.asList(PadOverlay.GAME_CONTROLS);
        }
        pad.setHiddenControls(hide);
        // t127: during the intro only the gear (settings) stays on screen - it is the way into this panel, and the player asked for exactly that.
        pad.setBootCover(bootCover);
        if (bootCover && bootTimer == null) {
            bootTimer = new android.os.Handler(getMainLooper());
            bootTimer.postDelayed(bootTick, 1000L);
        }
    }


    /** Back to the panel's 操控 section after save/cancel, with the game still held. */
    /**
     * t120: count the physical pads connected right now. The test is the system's own: not virtual, and it advertises gamepad or
     * joystick sources.
     */
    private int scanControllers() {
        int n = 0;
        try {
            for (int id : android.view.InputDevice.getDeviceIds()) {
                android.view.InputDevice d = android.view.InputDevice.getDevice(id);
                if (d == null || d.isVirtual()) continue;
                int src = d.getSources();
                // t122: SOURCE_GAMEPAD is far too generous on a phone - the built-in keyboard, the power key and the MTP jacks
                // all advertise it (this device reported NINE "controllers" and every button vanished for good). A real pad
                // is the thing that has an analogue stick, so that is the only bit asked for here.
                if ((src & android.view.InputDevice.SOURCE_JOYSTICK) == 0) continue;
                if (n == 0) {
                    String line0 = "[pad] counting " + d.getName() + " (sources 0x" + Integer.toHexString(src) + ")";
                    Log.i(TAG, line0);
                    ShellLog.append(getFilesDir(), "i", TAG, line0);
                }
                n++;
            }
        } catch (Throwable t) {
            Log.w(TAG, "controller scan failed, keeping the last count: " + t);
            return controllerCount;
        }
        return n;
    }

    private void rescanControllers() {
        int n = scanControllers();
        boolean was = controllerCount > 0;
        controllerCount = n;
        boolean now = n > 0;
        if (was != now) {
            String line = "[pad] physical controllers in use: " + n;
            Log.i(TAG, line);
            ShellLog.append(getFilesDir(), "i", TAG, line);
        }
        if (was != now) syncPadHidden();
        // A removal is reported before the device list settles, so look again once it has. pad5 also delayed, but its count only
        // moved inside the listener, so the buttons never came back when the event was missed.
        controllerHandler.removeCallbacks(controllerRescan);
        controllerHandler.postDelayed(controllerRescan, 600);
    }

    private void startControllerWatch() {
        try {
            inputManager = (android.hardware.input.InputManager) getSystemService(INPUT_SERVICE);
            if (inputManager == null) return;
            controllerListener = new android.hardware.input.InputManager.InputDeviceListener() {
                @Override public void onInputDeviceAdded(int id) { rescanControllers(); }
                @Override public void onInputDeviceRemoved(int id) { rescanControllers(); }
                @Override public void onInputDeviceChanged(int id) { rescanControllers(); }
            };
            inputManager.registerInputDeviceListener(controllerListener, controllerHandler);
            rescanControllers();
        } catch (Throwable t) {
            Log.w(TAG, "controller watch unavailable: " + t);
        }
    }

    private void reopenPanelAfterEditor(String status) {
        panel.showSection(SettingsPanel.SECTION_CONTROLS);
        panel.open();
        panel.setStatus(status);
        pad.setVisibility(View.INVISIBLE);   // the panel is up (opened by openSettings), so the pad stays hidden like there
        syncPadHidden();
    }

    /**
     * A control went down: a short strong tap, unless the switch is off or it is the left stick (the player
     * drags that one continuously; buzzing it would be noise, and the task says it must not).
     */
    private void rumbleTap(String name, int kind) {
        if (!settings.rumble()) return;
        if (kind == PadOverlay.KIND_STICK && "stick_l".equals(name)) return;
        if (vibrator == null) return;
        try {
            vibrator.vibrate(VibrationEffect.createOneShot(RUMBLE_MS, VibrationEffect.DEFAULT_AMPLITUDE));
        } catch (Throwable t) {
            Log.w(TAG, "vibrate threw", t);
        }
    }

    // ---- the settings panel: what a tap on each 「画面」 row does to the host ----

    /**
     * The settings panel's rows. Each returns the line the panel's footer shows, which says honestly whether
     * the change is in force now or only at the next launch.
     */
    private final SettingsPanel.Listener panelHost = new SettingsPanel.Listener() {
        @Override
        public String onOpMode(int docked) {
            settings.setOpMode(docked);
            try {
                com.nx.android.game.Native.menuSet(4, (double) docked);
            } catch (Throwable t) {
                Log.w(TAG, "menuSet(4) threw", t);
                return "切换失败：" + t;
            }
            settings.writeEnvFile(packDir);
            return docked == 1 ? "已切到底座 1080p；画面尺寸没变就重开游戏"
                    : "已切到掌机 720p；画面尺寸没变就重开游戏";
        }

        @Override
        public String onFpsPin(int fps) {
            settings.setFpsPin(fps);
            try {
                com.nx.android.game.Native.perfPinSet(settings.fpsPin());
                settings.setFpsEffective(com.nx.android.game.Native.perfPinGet());
            } catch (Throwable t) {
                Log.w(TAG, "perfPinSet threw", t);
                return "切换失败：" + t;
            }
            settings.writeEnvFile(packDir);
            if (fps == 120) {
                return "已请求 120（实验）：四行 env 已写入，重开游戏后 host 才开 120 档；现在生效的是 "
                        + settings.fpsEffectiveLabel();
            }
            if (fps == 0) return "帧率交还 host 自适应（60/40/30 自动降档）";
            return "已切到 " + fps + " fps（host 报：" + settings.fpsEffectiveLabel() + "）";
        }

        @Override
        public String onFpsDisplay(boolean on) {
            settings.setFpsOverlay(on);
            if (fpsOverlay != null) fpsOverlay.setReadout(on);
            return on ? "已开：右上角显示帧率，每 0.5 秒刷新" : "已关：角标隐藏";
        }

        @Override
        public String onRumble(boolean on) {
            settings.setRumble(on);
            return on ? "已开：按下按键震动 15 ms；左摇杆不震" : "已关：按键不再震动";
        }

        @Override
        public String onPadShown(boolean on) {
            settings.setPadShown(on);
            // The ten game buttons only: the gear (settings) and ＋ stay, because they are the way into this panel.
            syncPadHidden();
            return on ? "已开：屏幕上的手柄按键回来了" : "已关：只留齿轮与 ＋，其余按键不画";
        }

        @Override
        public String onPadAlpha(int alpha) {
            settings.setPadAlpha(alpha);
            if (pad != null) pad.setPadAlpha(alpha);
            return null;   // the slider's own percentage is the feedback
        }

        @Override
        public String onTouchTrace(boolean on) {
            settings.setTouchTrace(on);
            if (pad != null) pad.setTraceLog(on);
            return on ? "已开：logcat 里有 [scene]/[touch] 现场行（滑动时才出）" : "已关：诊断日志静默";
        }

        @Override
        public String onSaveExport() {
            return exportSave();
        }

        @Override
        public String onSaveImport() {
            return importSave();
        }

        @Override
        public void onEditLayout() {
            openLayoutEditor();
        }

        @Override
        public void onClose() {
            closeSettings();
        }
    };

    /**
     * 其他 → 导出存档 (t46): zip files/save into /storage/emulated/0/Download/MCD-存档-<stamp>.zip.
     *
     * <p>Download is the folder the player already knows how to reach, so an export needs no picker. The zip keeps the
     * folder's own relative layout, so the import can put every entry back where it came from. An export that runs
     * twice leaves two stamps rather than one file overwriting another.
     */
    private String exportSave() {
        File saveDir = new File(getFilesDir(), "save");
        if (!saveDir.isDirectory()) return "没有存档目录（还没进过游戏？）：" + saveDir;
        File outDir = new File(Environment.getExternalStorageDirectory(), "Download");
        if (!outDir.isDirectory() && !outDir.mkdirs()) return "无法创建下载目录：" + outDir;
        String stamp = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date());
        File zip = new File(outDir, "MCD-存档-" + stamp + ".zip");
        int n = 0;
        try (ZipOutputStream zo = new ZipOutputStream(new BufferedOutputStream(new FileOutputStream(zip)))) {
            n = zipTree(saveDir, saveDir, zo);
        } catch (Throwable t) {
            Log.w(TAG, "export save threw", t);
            return "导出失败：" + t;
        }
        if (n == 0) {
            zip.delete();
            return "存档目录是空的，没有可导出的文件";
        }
        return "已导出 " + n + " 个文件 → " + zip.getAbsolutePath();
    }

    private int zipTree(File root, File dir, ZipOutputStream zo) throws IOException {
        File[] kids = dir.listFiles();
        if (kids == null) return 0;
        int n = 0;
        for (File f : kids) {
            String rel = root.toURI().relativize(f.toURI()).getPath();
            if (f.isDirectory()) {
                n += zipTree(root, f, zo);
                continue;
            }
            zo.putNextEntry(new ZipEntry(rel));
            try (InputStream in = new BufferedInputStream(new FileInputStream(f))) {
                byte[] buf = new byte[64 * 1024];
                int got;
                while ((got = in.read(buf)) > 0) zo.write(buf, 0, got);
            }
            zo.closeEntry();
            n++;
        }
        return n;
    }

    /**
     * 其他 → 导入存档 (t46): unpack the newest MCD-存档-*.zip from Download back into files/save.
     *
     * <p>Newest rather than a picker: the player exports, hands the phone around, imports, and the file they mean is
     * the one just written. Every entry's canonical path is checked against the save folder, so a zip carrying ../ in
     * a name cannot write outside it.
     */
    private String importSave() {
        File outDir = new File(Environment.getExternalStorageDirectory(), "Download");
        File[] zips = outDir.listFiles((d, name) -> name.startsWith("MCD-存档-") && name.endsWith(".zip"));
        if (zips == null || zips.length == 0) return "下载目录里没有 MCD-存档-*.zip";
        Arrays.sort(zips, new Comparator<File>() {
            @Override
            public int compare(File a, File b) {
                return Long.compare(b.lastModified(), a.lastModified());
            }
        });
        File src = zips[0];
        File saveDir = new File(getFilesDir(), "save");
        if (!saveDir.isDirectory() && !saveDir.mkdirs()) return "无法创建存档目录：" + saveDir;
        int n = 0;
        try (ZipInputStream zi = new ZipInputStream(new BufferedInputStream(new FileInputStream(src)))) {
            String base = saveDir.getCanonicalPath() + File.separator;
            ZipEntry e;
            while ((e = zi.getNextEntry()) != null) {
                if (e.isDirectory()) continue;
                File f = new File(saveDir, e.getName());
                if (!f.getCanonicalPath().startsWith(base)) continue;
                File parent = f.getParentFile();
                if (parent != null && !parent.isDirectory() && !parent.mkdirs()) continue;
                try (OutputStream o = new BufferedOutputStream(new FileOutputStream(f))) {
                    byte[] buf = new byte[64 * 1024];
                    int got;
                    while ((got = zi.read(buf)) > 0) o.write(buf, 0, got);
                }
                n++;
            }
        } catch (Throwable t) {
            Log.w(TAG, "import save threw", t);
            return "导入失败：" + t;
        }
        return "已从 " + src.getName() + " 导入 " + n + " 个文件（重开游戏才读得到）";
    }

    /**
     * The gear (PadOverlay's "settings" control) was tapped: show the panel, the game waits.
     *
     * <p>Re-entrancy is refused on purpose: a second tap while the panel is up (or a tap on the gear that the
     * panel's own close chip had already handled) used to open it again, hide the pad again and queue a second
     * hold — harmless-looking, but every extra hold is a host audio suspend, i.e. exactly the call that must
     * not run twice.
     */
    private void openSettings() {
        if (panel == null || !launched || panelOpen) return;
        panelOpen = true;
        pad.cancelAll();                 // nothing stays held while the game is held
        pad.setVisibility(View.INVISIBLE);
        syncSettingsFromHost();          // the gear opens with the host's own values (menuGet(4), perfPinGet())
        panel.open();
        if (legacyEnvNotice != null) panel.setStatus(legacyEnvNotice);
        // t128: the panel pauses the game, so the intro cover's clock stops here too
        if (bootResumeAt > 0) { bootRunMs += android.os.SystemClock.elapsedRealtime() - bootResumeAt; bootResumeAt = 0; }
        queueHold(true, "panel open");
        Log.i(TAG, "settings panel opened");
    }

    private void closeSettings() {
        if (panel == null || !panelOpen) return;
        panelOpen = false;
        panel.close();
        if (pad != null) pad.setVisibility(View.VISIBLE);
        bootResumeAt = android.os.SystemClock.elapsedRealtime();   // t128: the game runs again, so does the cover's clock
        queueHold(false, "panel close");
        Log.i(TAG, "settings panel closed");
    }

    /**
     * {@code Native.hold} on the shell's own thread, reconciling the state the UI asked for with the one the host
     * has.
     *
     * <p>Why not on the UI thread: the host's hold runs the audio suspend, whose stop is
     * {@code while (atomic_load(&u->in_cb)) sched_yield();} (android/compat/audiotoolbox_aaudio.c,
     * AudioOutputUnitStop). When a callback is stuck in the host's buffer path, that spin never ends; called from
     * the gear's ACTION_DOWN it froze the main thread, the system killed the process and the player reported a
     * crash on opening the panel. Here the UI only records the wish.
     *
     * <p>Why a loop and not one call per tap: the worker can be inside a slow hold when the panel closes. If it
     * were a queue of calls, the close's hold(false) would wait behind it, and after a stuck suspend the game
     * would stay held. Reconciling one state instead lets the close's wish win as soon as the worker comes back.
     * A call that takes seconds is written to shell.log: that is the evidence that separates an ANR from a
     * crash (and it names the host-side stop as the suspect).
     */
    /**
     * 切后台 / 回前台 on the shell's own thread, for the same reason as {@link #queueHold}: the host's background
     * path blocks. {@code dm_java_lifecycle(0)} runs {@code go_background} (android/front_player.c:163), which is
     * {@code hold_sync()} plus {@code dm_gfx_suspend(1)}: the audio suspend spins on {@code in_cb}
     * (android/compat/audiotoolbox_aaudio.c, AudioOutputUnitStop) and the graphics suspend waits for every in-flight
     * API call and then drains the Vulkan/GL queues (gfx/nvn/hle_nvn.c:1429-1440). Called on the UI thread while
     * Android is already taking the surface away, that blockage is a background ANR, and a background ANR ends the
     * process without a dialog: the player sees "切后台游戏进程直接死" and the next launch is a cold start.
     *
     * <p>One single-thread executor for both directions, so pause and resume cannot reach the host out of order:
     * a resume queued behind a slow pause waits for it, which is what the host's own state machine expects.
     */
    private void queueLifecycle(int ev, String why) {
        try {
            hostCalls.execute(() -> {
                long t0 = System.nanoTime();
                try {
                    com.nx.android.game.Native.lifecycle(ev);
                } catch (Throwable t) {
                    Log.w(TAG, "lifecycle(" + ev + ") threw", t);
                    ShellLog.append(getFilesDir(), "w", TAG, "lifecycle(" + ev + ") for " + why + " threw " + t);
                    return;
                }
                long ms = (System.nanoTime() - t0) / 1000000L;
                Log.i(TAG, "lifecycle(" + ev + ") for " + why + ": " + ms + " ms");
                if (ms >= 800) {
                    ShellLog.append(getFilesDir(), "w", TAG,
                            "lifecycle(" + ev + ") for " + why + " took " + ms + " ms: the host's background path "
                                    + "(audio suspend spins on in_cb, graphics suspend waits for in-flight calls and "
                                    + "drains the queues) blocked it; on the UI thread this was the background ANR");
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "lifecycle queue threw", t);
        }
    }

    private void queueHold(boolean on, String why) {
        holdWanted.set(on);
        try {
            hostCalls.execute(() -> drainHold(why));
        } catch (Throwable t) {
            Log.w(TAG, "hold queue threw", t);
        }
    }

    private void drainHold(String why) {
        while (true) {
            boolean want = holdWanted.get();
            if (want == hostHeld) return;
            long t0 = System.nanoTime();
            try {
                com.nx.android.game.Native.hold(want);
            } catch (Throwable t) {
                Log.w(TAG, "hold(" + want + ") threw", t);
                ShellLog.append(getFilesDir(), "w", TAG, "hold(" + want + ") for " + why + " threw " + t);
                return;   // an older host without the export: nothing to reconcile
            }
            hostHeld = want;
            long ms = (System.nanoTime() - t0) / 1000000L;
            Log.i(TAG, "hold(" + want + ") for " + why + ": " + ms + " ms");
            if (ms >= 800) {
                ShellLog.append(getFilesDir(), "w", TAG,
                        "hold(" + want + ") for " + why + " took " + ms + " ms: the host's audio suspend "
                                + "(AudioOutputUnitStop spins on in_cb) is the suspect, not a Java crash");
            }
        }
    }

    /** The APK's own install stamp: a reinstall or an update changes it, so every unpacked asset can tell. */
    private String apkStamp() {
        long t = 0;
        try {
            t = getPackageManager().getPackageInfo(getPackageName(), 0).lastUpdateTime;
        } catch (Throwable ignored) {
            // no package info: fall back to "always unpack", the safe side
        }
        return t + "/" + getPackageName();
    }

    private static String readText(File f) {
        try {
            return f != null && f.isFile()
                    ? new String(java.nio.file.Files.readAllBytes(f.toPath()), java.nio.charset.StandardCharsets.UTF_8).trim()
                    : "";
        } catch (Throwable t) {
            return "";
        }
    }

    private static void writeText(File f, String text) {
        try {
            java.nio.file.Files.write(f.toPath(), text.getBytes(java.nio.charset.StandardCharsets.UTF_8));
        } catch (Throwable ignored) {
            // a missing stamp only means the next start unpacks again
        }
    }

    /**
     * The bundled Turnip driver, unpacked once into {@code files/drivers/Turnip_Gen8_V39/} (the path a hand copy
     * used, so a player who had one keeps it: a complete file is left untouched). {@code DM_VK_DRIVER} then
     * points there for the host's adrenotools. On failure the row is simply not set: the host falls back to the
     * system driver, which is what every build before this one did.
     */
    private void prepareDriver() {
        File target = DriverInstaller.target(getFilesDir());
        // t39: a new install must bring the driver with it. The old rule was "unpack when the file is missing or
        // the wrong length", so a build that shipped a different driver of the same length never reached the
        // device (and a hand copy of any length blocked it forever). The APK's install time decides now.
        File stampFile = new File(target.getParentFile(), ".driver_stamp");
        String want = apkStamp();
        boolean fresh = !want.equals(readText(stampFile));
        try {
            if (fresh && target.isFile() && !target.delete()) {
                Log.w(TAG, "cannot replace the old bundled driver: " + target);
            }
            if (!DriverInstaller.ready(target, DriverInstaller.EXPECTED_BYTES)) {
                try (InputStream in = getAssets().open(DriverInstaller.ASSET)) {
                    DriverInstaller.ensure(in, target, DriverInstaller.EXPECTED_BYTES);
                }
            }
            if (DriverInstaller.ready(target, DriverInstaller.EXPECTED_BYTES)) {
                if (fresh) writeText(stampFile, want);
                driverPath = target.getAbsolutePath();
                Log.i(TAG, "bundled driver: " + driverPath + " (" + target.length() + " bytes)");
            } else {
                Log.w(TAG, "no bundled driver at " + DriverInstaller.ASSET + ": the host will use the system one");
            }
        } catch (Throwable t) {
            Log.w(TAG, "driver unpack failed", t);
            ShellLog.append(getFilesDir(), "w", TAG, "driver unpack failed: " + t);
        }
        settings.setVkDriverPath(driverPath);
    }

    /**
     * 「所有文件访问」(MANAGE_EXTERNAL_STORAGE) is not a runtime permission: {@code pm install -g} cannot grant it, so
     * a fresh install reads the public Minecraft Dungeons folder as an empty directory. That is what a porter-side
     * report looked like: the copy said 0 KB, the marker said done, and the loader aborted on a missing RomFS.
     * Ask for it and come back; API 29 and below never needed it (READ_EXTERNAL_STORAGE covered the folder).
     */
    private boolean ensureAllFilesAccess() {
        if (Build.VERSION.SDK_INT < 30) {
            return true;
        }
        try {
            if (Environment.isExternalStorageManager()) {
                return true;
            }
        } catch (Throwable t) {
            Log.w(TAG, "isExternalStorageManager threw", t);
            return true;
        }
        Log.w(TAG, "no all-files access: the asset folder will read as empty");
        permBlocked = true;
        ShellLog.append(getFilesDir(), "w", TAG, "no MANAGE_EXTERNAL_STORAGE: asking for it");
        if (migration != null) {
            migration.setTitleText("需要「所有文件访问」权限");
            migration.setStatus("游戏资产在 /storage/emulated/0/Minecraft Dungeons，\n"
                    + "Android 11 起这个文件夹要单独授权才能读。\n\n"
                    + "点下面的按钮打开设置，找到「使用情况访问」或「所有文件访问」，\n"
                    + "允许后回到这里重新打开游戏。");
            migration.setVisibility(View.VISIBLE);
        }
        Toast.makeText(this, "请允许「所有文件访问」后重新打开游戏", Toast.LENGTH_LONG).show();
        try {
            Intent i = new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                    Uri.parse("package:" + getPackageName()));
            startActivity(i);
        } catch (Throwable t) {
            Log.w(TAG, "cannot open the all-files settings page", t);
            try {
                startActivity(new Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION));
            } catch (Throwable t2) {
                Log.w(TAG, "cannot open the all-files list either", t2);
            }
        }
        return false;
    }

    /**
     * The patch layer the host dies without ({@link ModsInstaller}): {@code assets/mods/} unpacked into
     * {@code <external files>/mods/} before the pack is decided, because the migration copies only what the
     * player's asset directory holds and a fresh install does not have this layer at all.
     *
     * <p>Synchronous on purpose: it is ~55 MB of compressed assets, a second or two on a phone, and the host
     * cannot start without it — a background thread would only mean the first start races the loader.
     */
    private void prepareMods() {
        File target = ModsInstaller.target(getExternalFilesDir(null), getFilesDir());
        File stampFile = new File(target, ".mods_pack_stamp");
        String want = apkStamp();
        boolean fresh = !want.equals(readText(stampFile));
        try {
            int result = ModsInstaller.ensure(getAssets(), target, fresh);
            if (result == 0) {
                Log.i(TAG, "bundled mods already installed: " + target);
            } else if (result > 0) {
                writeText(stampFile, want);
                Log.i(TAG, "bundled mods unpacked: " + target);
                ShellLog.append(getFilesDir(), "w", TAG, "mods unpacked into " + target);
            } else {
                Log.w(TAG, "no bundled mods at assets/" + ModsInstaller.ASSET_DIR
                        + ": the host will stop on the first *.fixups.tsv it looks for");
            }
        } catch (Throwable t) {
            Log.w(TAG, "mods unpack failed", t);
            ShellLog.append(getFilesDir(), "w", TAG, "mods unpack failed: " + t);
        }
    }

    /**
     * A Java crash leaves nothing the player can report (the shell is not debuggable and logcat is not read):
     * put the stack in {@code files/shell.log} first, then let the process die as it would have.
     */
    private void installCrashLog() {
        final Thread.UncaughtExceptionHandler previous = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler((thread, error) -> {
            try {
                ShellLog.append(getFilesDir(), "e", TAG,
                        "uncaught in " + thread.getName() + "\n" + ShellLog.formatStack(error));
            } catch (Throwable ignored) {
                // never hide the crash behind a broken logger
            }
            if (previous != null) previous.uncaughtException(thread, error);
        });
    }

    /** Take the host's own values for the rows that have one: the display mode and the frame rate pin. */
    private void syncSettingsFromHost() {
        try {
            settings.setOpMode(com.nx.android.game.Native.menuGet(4) != 0 ? 1 : 0);
        } catch (Throwable t) {
            Log.w(TAG, "menuGet(4) threw", t);
        }
        try {
            int effective = com.nx.android.game.Native.perfPinGet();
            settings.setFpsEffective(effective);
            // perfPinGet reports the step in force, not the requested one (a shut 120 gate reports 60), so the
            // chips keep the player's own choice and only a shell that never had one adopts the host's value
            if (!settings.hasFpsChoice()) settings.setFpsPin(ShellSettings.normalizePin(effective));
        } catch (Throwable t) {
            Log.w(TAG, "perfPinGet threw", t);
        }
    }


    private static void copyFile(File src, File dst) throws Exception {
        try (InputStream in = new FileInputStream(src);
             OutputStream out = new FileOutputStream(dst)) {
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
        }
        dst.setReadable(true, false);
        dst.setExecutable(true, false);
    }

    // ---- the assets: 迁移 / 跳过 / 回退 ----

    /** The first candidate that is a readable directory, or null when the player has none of them. */
    private static File findSource() {
        for (String path : PACK_CANDIDATES) {
            File f = new File(path);
            if (f.isDirectory() && f.canRead()) return f;
        }
        return null;
    }

    /** "A 或 B": which folders were looked for, for the messages. */
    private static String candidateText() {
        StringBuilder sb = new StringBuilder();
        for (String path : PACK_CANDIDATES) {
            if (sb.length() > 0) sb.append(" 或 ");
            sb.append(path);
        }
        return sb.toString();
    }

    /**
     * The first-run copy carries the porter's {@code env.txt} over as it is, and that file may name the player's
     * folder with an absolute path ({@code DM_ROMFS=/storage/emulated/0/汉化/Minecraft Dungeons/RomFS}): the host
     * reads the file after the launch array and with overwrite, so such a row keeps the game reading the old
     * folder even though the pack itself now lives in Android/data.
     *
     * <p>The shell does not rewrite the player's own file — a row that is right for their layout would break —
     * it reports the rows instead: log, {@code shell.log}, and the panel's footer on the next open.
     */
    private void warnLegacyEnvRows(File dir) {
        File env = new File(dir, "env.txt");
        try {
            if (!env.isFile() || env.length() > (1 << 20)) return;
            String text = new String(Files.readAllBytes(env.toPath()), StandardCharsets.UTF_8);
            List<String> hits = EnvFile.rowsNaming(text, PACK_CANDIDATES);
            if (hits.isEmpty()) return;
            String joined = String.join("\n", hits);
            Log.w(TAG, "env.txt still names an absolute pack path (" + hits.size() + " row(s)):\n" + joined);
            ShellLog.append(getFilesDir(), "w", TAG,
                    "env.txt in " + dir + " still names an absolute pack path (" + hits.size() + " row(s)); the "
                            + "host reads those rows after the launch array and with overwrite, so the game reads "
                            + "that folder instead of the pack:\n" + joined);
            legacyEnvNotice = "env.txt 有 " + hits.size() + " 行绝对路径仍指向外部目录";
        } catch (Throwable t) {
            Log.w(TAG, "reading env.txt for legacy rows threw", t);
        }
    }

    /**
     * Decides where the host runs from. Three outcomes, in this order:
     * <ol>
     *   <li><b>跳过</b> — the marker in {@code Android/data/<package>/files} says the copy finished and its
     *       top-level entries still exist: use it, touch nothing (no traversal of 6.6 GB of RomFS);</li>
     *   <li><b>迁移</b> — no finished copy yet: copy the old pack in on a background thread with a progress
     *       overlay, resuming whatever a previous interrupted run left behind;</li>
     *   <li><b>回退</b> — the copy cannot run (no source, no space) or fails: keep playing from whichever
     *       candidate {@link #findSource()} can read, and try again on the next start. With no candidate at
     *       all, say so on screen instead of launching into a missing RomFS.</li>
     * </ol>
     */
    private void preparePack() {
        String extra = getIntent() != null ? getIntent().getStringExtra("pack") : null;
        if (extra != null && !extra.isEmpty()) {
            Log.i(TAG, "pack from the Intent extra: " + extra);
            pack = extra;
            packReady = true;
            maybeLaunch();
            return;
        }
        File external = getExternalFilesDir(null);
        final File target = external != null ? external : new File(getFilesDir(), "pack");
        if (external == null) {
            // 回退 (storage): no external volume at all — keep the pack inside the app's private files
            Log.w(TAG, "getExternalFilesDir(null) is null: using " + target);
        }
        if (PackInstaller.isComplete(target)) {
            Log.i(TAG, "pack installed already: " + target + " (" + PackInstaller.describe(target) + ")");
            adoptPack(target);
            return;
        }
        // No usable marker, but the pack may still be sitting in Android/data (an older copy, a migrated install,
        // or a marker we cannot read): if RomFS + nx2a-data.json are there, play from it. A fresh install first
        // reaches here with an empty target, so it still copies from the root folder exactly once.
        if (PackInstaller.hasPlayableAssets(target)) {
            Log.i(TAG, "pack already in Android/data (no usable marker), using it: " + target);
            adoptPack(target);
            return;
        }
        final File source = findSource();
        if (source == null) {
            fallbackOrStop(target, "资产源目录不存在：" + candidateText());
            return;
        }
        Log.i(TAG, "pack source: " + source);
        startCopy(source, target);
    }

    /** Uses {@code dir} as the pack for this run: sets it, checks the env's absolute rows, and launches. */
    private void adoptPack(File dir) {
        pack = dir.getPath();
        packReady = true;
        warnLegacyEnvRows(dir);
        maybeLaunch();
    }

    private void startCopy(final File source, final File target) {
        migration.setTitleText("正在准备游戏资产");
        migration.setStatus("首次启动：把资产复制到应用目录，之后不再复制");
        migration.setVisibility(View.VISIBLE);
        new Thread(new Runnable() {
            @Override
            public void run() {
                PackInstaller.Listener listener = new PackInstaller.Listener() {
                    @Override
                    public void onMessage(final String text) {
                        Log.i(TAG, "pack: " + text);
                        runOnUiThread(new Runnable() {
                            @Override
                            public void run() {
                                migration.setStatus(text);
                            }
                        });
                    }

                    @Override
                    public void onProgress(final long done, final long total, final String current) {
                        runOnUiThread(new Runnable() {
                            @Override
                            public void run() {
                                migration.setProgress(done, total, current);
                            }
                        });
                    }
                };
                PackInstaller.Result result = new PackInstaller(source, target, listener).install();
                Log.i(TAG, "pack install -> " + result + " (" + PackInstaller.describe(target) + ")");
                final PackInstaller.Result settled = result;
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        onPackResult(settled, target);
                    }
                });
            }
        }, "pack-install").start();
    }

    private void onPackResult(PackInstaller.Result result, File target) {
        switch (result) {
            case DONE:
            case SKIPPED:
                pack = target.getPath();
                packReady = true;
                warnLegacyEnvRows(target);
                maybeLaunch();
                return;
            case NO_SPACE:
                fallbackOrStop(target, "手机空间不足，资产未能复制");
                return;
            case SOURCE_MISSING:
                fallbackOrStop(target, "资产源目录不可读");
                return;
            case SOURCE_EMPTY:
                fallbackOrStop(target, "资产目录是空的（0 KB）");
                return;
            default:
                fallbackOrStop(target, "资产复制失败（已保留进度，下次启动继续）");
        }
    }

    /**
     * 回退: the old pack still works, so the player can play now and the copy is retried next start. Only
     * when that pack is gone too does the shell stop and explain, because a launch would fail anyway.
     */
    private void fallbackOrStop(File target, String why) {
        Log.w(TAG, why);
        File old = findSource();
        // An empty candidate is not a pack: it would launch into a missing RomFS and abort in the loader, which is
        // exactly the "0 KB then a crash" the panel used to allow.
        if (old != null && new File(old, "RomFS").isDirectory() && !old.getAbsolutePath().equals(target.getAbsolutePath())) {
            Toast.makeText(this, why + "，暂用 " + old.getPath() + " 启动", Toast.LENGTH_LONG).show();
            pack = old.getAbsolutePath();
            packReady = true;
            warnLegacyEnvRows(old);
            maybeLaunch();
            return;
        }
        migration.setTitleText("找不到游戏资产");
        migration.setStatus(why + "\n请把 Minecraft Dungeons 目录放回 " + DEFAULT_PACK + " 后重新打开");
        migration.setVisibility(View.VISIBLE);
    }

    /** Both gates: the surface exists and the pack is decided. Either arriving second starts the host. */
    private void maybeLaunch() {
        if (launched || !surfaceReady || !packReady) {
            return;
        }
        launch();
    }

    @Override
    public void surfaceCreated(SurfaceHolder holder) {
        com.nx.android.game.Native.setSurface(holder.getSurface());
        surfaceReady = true;
        maybeLaunch();
    }

    @Override
    public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {
        com.nx.android.game.Native.setSurface(holder.getSurface());
    }

    @Override
    public void surfaceDestroyed(SurfaceHolder holder) {
        com.nx.android.game.Native.setSurface(null);
    }

    /**
     * Unpack the shell's bundled {@code assets/env.txt} over the pack's own file.
     *
     * <p>Why over the pack's file rather than the launch array: the host reads the pack's env.txt after the array
     * and with overwrite, so the file is the one that decides. A fresh install then needs no one to edit anything;
     * the panel's own block ({@code settings.writeEnvFile}) is appended right after this call and keeps the last
     * word for the rows the player sets in the panel.
     */
    private void installBundledEnv(File dir) {
        if (dir == null || !dir.isDirectory()) return;
        File env = new File(dir, "env.txt");
        java.util.List<String> lines = readLines(getAssets(), "env.txt");
        if (lines.isEmpty()) return;
        StringBuilder sb = new StringBuilder();
        for (String line : lines) sb.append(line).append('\n');
        byte[] data = sb.toString().getBytes(java.nio.charset.StandardCharsets.UTF_8);
        File part = new File(env.getPath() + ".partial");
        try (java.io.FileOutputStream fo = new java.io.FileOutputStream(part)) {
            fo.write(data);
        } catch (java.io.IOException e) {
            Log.w(TAG, "cannot write the bundled env.txt", e);
            //noinspection ResultOfMethodCallIgnored
            part.delete();
            return;
        }
        if (!part.renameTo(env)) {
            //noinspection ResultOfMethodCallIgnored
            env.delete();
            if (!part.renameTo(env)) {
                //noinspection ResultOfMethodCallIgnored
                part.delete();
                Log.w(TAG, "cannot put the bundled env.txt in place");
                return;
            }
        }
        Log.i(TAG, "bundled env.txt written over " + env + " (" + data.length + " bytes)");
    }

    /** The lines of an {@code assets/} text file; empty when the APK has no such asset. */
    private static java.util.List<String> readLines(android.content.res.AssetManager assets, String name) {
        java.util.List<String> out = new java.util.ArrayList<>();
        try (java.io.InputStream in = assets.open(name)) {
            java.io.BufferedReader r = new java.io.BufferedReader(new java.io.InputStreamReader(in, java.nio.charset.StandardCharsets.UTF_8));
            String line;
            while ((line = r.readLine()) != null) out.add(line);
        } catch (java.io.IOException ignored) {
            // no asset: the pack's own file stays
        }
        return out;
    }

    private void launch() {
        if (launched) {
            return;
        }
        launched = true;
        // AUDIT_T150 H3: the intro cover counts from the moment the game is actually handed to the host, not from when the process came
        // up. On a first install the asset copy can take a minute, and that minute used to eat the whole thirty seconds.
        bootRunMs = 0;
        bootResumeAt = android.os.SystemClock.elapsedRealtime();
        if (migration != null) {
            migration.setVisibility(View.GONE);
        }
        packDir = new File(pack);
        installBundledEnv(packDir);   // t38: the shell's own env.txt, so a fresh install runs without hand-editing
        int dpi = getResources().getDisplayMetrics().densityDpi;
        // The panel's rows reach the host twice over: as the launch array (set with setenv before the host
        // boots, jni_android.c:27-40) and in the pack's env.txt, which the host reads after it and which
        // therefore wins where the porter's own rows and the panel disagree. Both are needed: DM_PRESENT_HZ,
        // DM_VSYNC_HZ and DM_FPS_ALLOW_120 are read once at startup, so a later setenv would not reach them.
        settings.writeEnvFile(packDir);
        String[] env = settings.envRows();
        Log.i(TAG, "settings env: " + settings.describe() + (driverPath == null ? "" : " driver=" + driverPath));
        boolean ok;
        try {
            ok = com.nx.android.game.Native.start(pack, getFilesDir().getPath(), TITLE_ID, dpi, env, this);
        } catch (Throwable t) {
            Log.e(TAG, "Native.start threw", t);
            ok = false;
        }
        Log.i(TAG, "Native.start(" + pack + ") -> " + ok);
        if (!ok) {
            finish();
            return;
        }
        com.nx.android.game.Native.lifecycle(1);
    }

    @Override
    protected void onResume() {
        // AUDIT_T150 H6: only start the clock if the game is actually running. Coming back from the background with the panel (or its
        // editor) still up used to restart the clock while the host was still held, so thirty seconds spent reading the panel would
        // burn the whole intro cover and the pad would appear over the menus.
        if (!panelOpen && !(pad != null && pad.editMode())) bootResumeAt = android.os.SystemClock.elapsedRealtime();
        super.onResume();
        Log.i(TAG, "onResume pid=" + android.os.Process.myPid() + " launched=" + launched + " surfaceReady=" + surfaceReady);
        if (launched) {
            queueLifecycle(1, "onResume");
            return;
        }
        // Back from the all-files settings page: the player granted it, so run the copy now instead of making them
        // close and reopen the app (the porter-side report of "granted it, still had to restart").
        if (permBlocked && !packReady && ensureAllFilesAccess()) {
            permBlocked = false;
            Log.i(TAG, "all-files access granted while away: retrying the pack");
            if (migration != null) {
                migration.setVisibility(View.GONE);
            }
            preparePack();
        }
    }

    @Override
    protected void onPause() {
        if (bootResumeAt > 0) { bootRunMs += android.os.SystemClock.elapsedRealtime() - bootResumeAt; bootResumeAt = 0; }
        super.onPause();
        Log.i(TAG, "onPause pid=" + android.os.Process.myPid() + " launched=" + launched + " finishing=" + isFinishing());
        // 系统一般会补一个 ACTION_CANCEL，但那不是保证：没有的话回前台时 held 还是锁存值（AUDIT4 L4）。
        // cancelAll 同时清掉手势与手势摇杆的轴，比只清 held 干净。
        if (pad != null) pad.cancelAll();
        if (launched) {
            queueLifecycle(0, "onPause");
        }
    }

    @Override
    protected void onStart() {
        super.onStart();
        Log.i(TAG, "onStart pid=" + android.os.Process.myPid());
    }

    @Override
    protected void onStop() {
        Log.i(TAG, "onStop pid=" + android.os.Process.myPid() + " finishing=" + isFinishing());
        super.onStop();
    }

    // ---- the system back key ----

    /**
     * 返回键: the game's own back is the pad's B or its menu, so the system back key belongs to the shell.
     * <ul>
     *   <li>the layout editor is up → cancel it (same as the 取消 button) and go back to the panel;</li>
     *   <li>the panel is up → close it and keep playing;</li>
     *   <li>nothing is up → send the game's own back (the pad's B) as a press-and-release: out of a menu, a
     *       bag or a dialog, back to what the player was looking at before.</li>
     * </ul>
     *
     * <p>No {@code OnBackInvokedCallback}: the manifest opts out of predictive back (mkapk.py writes
     * {@code enableOnBackInvokedCallback=false} for exactly this reason), so with target SDK 36 the system still
     * dispatches the gesture as KEYCODE_BACK and this method runs.
     */
    @Override
    public void onBackPressed() {
        if (editor != null && editor.getVisibility() == View.VISIBLE) {
            Log.i(TAG, "back: cancelling the layout editor");
            editorHost.onCancel();
            return;
        }
        if (panelOpen) {
            Log.i(TAG, "back: closing the panel");
            closeSettings();
            return;
        }
        // Every press is the game's own back, as the pad's B would send it: out of a menu or a screen, back to
        // what the player was looking at before. The panel has its own gear button, so the system back key never
        // has to stand in for it, and there is no double-press exit to trip over.
        // One gesture, one B. The system can hand a single swipe over more than once (and the pad used to eat the
        // first one), which sent two B presses: in the bag the first cancels the selection and the second leaves the
        // bag, so a plain back jumped out of it. A repeat inside 500 ms is the same gesture and is dropped.
        long now = SystemClock.uptimeMillis();
        if (now - lastBackAt < 500) {
            Log.i(TAG, "back: the same gesture (dropped)");
            return;
        }
        lastBackAt = now;
        Log.i(TAG, "back: sending the game's own back (pad B)");
        pad.tapGameButton(PadOverlay.BTN_B);
    }

    @Override
    protected void onDestroy() {
        try {
            if (inputManager != null && controllerListener != null) inputManager.unregisterInputDeviceListener(controllerListener);
            controllerHandler.removeCallbacks(controllerRescan);
        } catch (Throwable ignored) { }
        if (bootTimer != null) { bootTimer.removeCallbacks(bootTick); bootTimer = null; }
        Log.i(TAG, "onDestroy pid=" + android.os.Process.myPid() + " finishing=" + isFinishing());
        hostCalls.shutdownNow();
        super.onDestroy();
    }
}
