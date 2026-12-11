package com.ghjicb.mcd;

import android.app.AlertDialog.Builder;
import android.content.Context;
import android.content.DialogInterface;
import android.content.DialogInterface.OnClickListener;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Paint.Style;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.text.InputFilter;
import android.text.InputFilter.LengthFilter;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.widget.EditText;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

final class SettingsPanel extends View implements OnClickListener {
    private static final int KIND_CONTROLLER_INPUT = 17;
    private static final int KIND_FPS = 3;
    private static final int KIND_FPS_DISPLAY = 4;
    private static final int KIND_LAYOUT = 6;
    private static final int KIND_OPMODE = 1;
    private static final int KIND_PAD_ALPHA = 7;
    private static final int KIND_PAD_SHOWN = 13;
    private static final int KIND_PLAYER_NAME = 18;
    private static final int KIND_RUMBLE = 5;
    private static final int KIND_SAVE_EXPORT = 15;
    private static final int KIND_SAVE_IMPORT = 16;
    private static final int KIND_TOUCH_TRACE = 12;
    private static final int MAX_ROWS = 6;
    static final int SECTION_CONTROLS = 1;
    private static final String[] SECTION_LABELS = null;
    static final int SECTION_OTHER = 2;
    static final int SECTION_SCREEN = 0;
    private static final String TAG = "McdSettingsPanel";
    private boolean alphaDragging;
    private final RectF alphaTrack;
    private int alphaValue;
    private final Paint bgPaint;
    private final Paint borderPaint;
    private final RectF card;
    private float cardPad;
    private final Paint cardPaint;
    private final Paint chipPaint;
    private final Paint chipText;
    private final Paint chipTextOff;
    private final Paint chipTextOn;
    private final List chips;
    private final RectF closeRect;
    private float dragStartScroll;
    private float dragStartY;
    private float footerH;
    private final RectF footerRect;
    private int h;
    private final Paint headPaint;
    private float headerH;
    private final Listener listener;
    private float maxScroll;
    private final Paint notePaint;
    private EditText playerNameInput;
    private float rowHeight;
    private final List rows;
    private float scrollY;
    private boolean scrolling;
    private int section;
    private final ShellSettings settings;
    private String status;
    private final RectF[] tabRect;
    private float tabsH;
    private final Paint titlePaint;
    private int w;

    static interface Listener {

        public abstract void onClose();

        public abstract String onControllerInput(boolean z);

        public abstract void onEditLayout();

        public abstract String onFpsDisplay(boolean z);

        public abstract String onFpsPin(int i);

        public abstract String onOpMode(int i);

        public abstract String onPadAlpha(int i);

        public abstract String onPadShown(boolean z);

        public abstract String onPlayerName(String str);

        public abstract String onRumble(boolean z);

        public abstract String onSaveExport();

        public abstract String onSaveImport();

        public abstract String onTouchTrace(boolean z);
    }

    private static final class Chip {
        boolean enabled;
        int index;
        final RectF rect;
        int row;

        private Chip() {
            super();
            this.rect = new RectF();
        }

        Chip(D8$$SyntheticClass syntheticClass) {
            this();
        }
    }

    private static final class Row {
        int current;
        final boolean[] enabled;
        final int kind;
        final String note;
        final String[] opts;
        final String title;

        Row(int i, String str, String[] strArr, boolean[] zArr, int i2, String str2) {
            super();
            this.kind = i;
            this.title = str;
            this.opts = strArr;
            this.enabled = zArr;
            this.current = i2;
            this.note = str2;
        }
    }

    static {
        String str;
        String str2;
        String str3;
        String[] strArr = new String[3];
        if (I18n.sChinese) {
            str = "\u753b\u9762";
        } else {
            str = "Display";
        }
        strArr[0] = str;
        if (I18n.sChinese) {
            str2 = "\u64cd\u63a7";
        } else {
            str2 = "Controls";
        }
        strArr[1] = str2;
        if (I18n.sChinese) {
            str3 = "\u5176\u4ed6";
        } else {
            str3 = "Other";
        }
        strArr[2] = str3;
        SECTION_LABELS = strArr;
    }

    SettingsPanel(Context context, ShellSettings shellSettings, Listener listener) {
        super(context);
        this.bgPaint = new Paint(1);
        this.cardPaint = new Paint(1);
        this.borderPaint = new Paint(1);
        this.titlePaint = new Paint(1);
        this.headPaint = new Paint(1);
        this.notePaint = new Paint(1);
        this.chipPaint = new Paint(1);
        this.chipText = new Paint(1);
        this.chipTextOn = new Paint(1);
        this.chipTextOff = new Paint(1);
        this.rows = new ArrayList();
        this.chips = new ArrayList();
        this.card = new RectF();
        this.closeRect = new RectF();
        this.footerRect = new RectF();
        this.cardPad = 22.0f;
        this.headerH = 52.0f;
        this.footerH = 46.0f;
        this.rowHeight = 76.0f;
        this.tabsH = 40.0f;
        this.alphaTrack = new RectF();
        this.alphaValue = 153;
        RectF[] rectFArr = new RectF[3];
        RectF rectF = new RectF();
        rectFArr[0] = rectF;
        rectFArr[1] = new RectF();
        rectFArr[2] = new RectF();
        this.tabRect = rectFArr;
        this.section = 0;
        this.settings = shellSettings;
        this.listener = listener;
        this.alphaValue = shellSettings.padAlpha();
        setClickable(true);
        setFocusable(true);
        setBackgroundColor(0);
        paintSetup();
        rebuild();
    }

    /* renamed from: dp */
    private float mdp(float f) {
        return f * getResources().getDisplayMetrics().density;
    }

    private void drawAlphaSlider(Canvas canvas, float f) {
        if (this.alphaTrack.isEmpty()) {
            return;
        } else {
            float f2 = Math.max(0.0f, Math.min(1.0f, (float) this.alphaValue / 255.0f));
            float f3 = this.alphaTrack.left + ((this.alphaTrack.right - this.alphaTrack.left) * f2);
            this.chipPaint.setColor(-14474456);
            RectF rectF = this.alphaTrack;
            canvas.drawRoundRect(rectF, mdp(4.0f), mdp(4.0f), this.chipPaint);
            RectF rectF2 = new RectF(this.alphaTrack.left, this.alphaTrack.top, f3, this.alphaTrack.bottom);
            this.chipPaint.setColor(-9449613);
            canvas.drawRoundRect(rectF2, mdp(4.0f), mdp(4.0f), this.chipPaint);
            this.chipPaint.setColor(-1184275);
            canvas.drawCircle(f3, f, mdp(11.0f), this.chipPaint);
            int i2 = Math.round(f2 * 100.0f);
            String str = new StringBuilder().append(i2).append("%").toString();
            this.chipText.measureText(str);
            canvas.drawText(str, this.alphaTrack.right + mdp(18.0f), f + mdp(5.0f), this.chipText);
            return;
        }
    }

    private void drawWrapped(Canvas canvas, String str, float f, float f2, float f3, Paint paint, float f4, int i) {
        int i3;
        int i5;
        int i6;
        if (paint.measureText(str) <= f3) {
            canvas.drawText(str, f, f2, paint);
            return;
        } else {
            i5 = 0;
            i6 = i5;
            while (i6 < str.length() && i5 < i) {
                i3 = i6;
                while (i3 < str.length()) {
                    int i2 = i3 + 1;
                    if (paint.measureText(str, i6, i2) <= f3) {
                        i3 = i2;
                        continue;
                    }
                    break;
                }
                if (i3 == i6) {
                    i3 = i6 + 1;
                }
                int i4 = i3;
                canvas.drawText(str, i6, i4, f, f2 + ((float) i5 * f4), paint);
                i5++;
                i6 = i4;
            }
            return;
        }
    }

    private void layoutCard() {
        Row row;
        float f3;
        float f4;
        float f5;
        int i5;
        float f12;
        float f17;
        int i9;
        int i14;
        float f24;
        int i16;
        float f25;
        float f26;
        int i17;
        float f27;
        SettingsPanel settingsPanel = this;
        settingsPanel.chips.clear();
        if (settingsPanel.w != 0) {
            settingsPanel.cardPad = settingsPanel.mdp(22.0f);
            settingsPanel.headerH = settingsPanel.mdp(52.0f);
            settingsPanel.tabsH = settingsPanel.mdp(38.0f);
            settingsPanel.footerH = settingsPanel.mdp(46.0f);
            settingsPanel.rowHeight = settingsPanel.mdp(76.0f);
            f27 = 8.0f;
            float f = settingsPanel.mdp(f27);
            float f2 = settingsPanel.mdp(15.0f);
            Iterator iterator = settingsPanel.rows.iterator();
            f4 = 0.0f;
            while (true) {
                boolean z = iterator.hasNext();
                i17 = 0;
                f25 = 2.0f;
                if (z) {
                    row = (Row) iterator.next();
                    f3 = settingsPanel.titlePaint.measureText(row.title) + settingsPanel.mdp(14.0f);
                    String[] strArr = row.opts;
                    int i2 = strArr.length;
                    while (i17 < i2) {
                        String str = strArr[i17];
                        f3 += (settingsPanel.chipText.measureText(str) + (f2 * f25)) + f;
                        i17++;
                    }
                    f4 = Math.max(f4, f3);
                    continue;
                }
                break;
            }
            String[] strArr2 = SECTION_LABELS;
            int i3 = strArr2.length;
            f5 = 0.0f;
            i5 = i17;
            while (i5 < i3) {
                String str2 = strArr2[i5];
                f5 += Math.max(settingsPanel.chipText.measureText(str2) + (f2 * f25), settingsPanel.mdp(84.0f)) + f;
                i5++;
            }
            float f6 = Math.max(f4, f5);
            int i6 = settingsPanel.w;
            float f7 = Math.min((float) i6 * 0.9399999976158142f, Math.max((float) i6 * 0.7400000095367432f, f6 + (settingsPanel.cardPad * f25)));
            float f8 = Math.min((float) settingsPanel.h * 0.8999999761581421f, ((settingsPanel.headerH + settingsPanel.tabsH) + (settingsPanel.rowHeight * 5.0f)) + settingsPanel.footerH);
            float f9 = ((settingsPanel.card.top + settingsPanel.headerH) + settingsPanel.tabsH) + settingsPanel.mdp(4.0f);
            float f10 = settingsPanel.card.top + f8;
            float f11 = settingsPanel.footerH;
            f12 = Math.max(0.0f, (settingsPanel.rowHeight * (float) settingsPanel.rows.size()) - Math.max(0.0f, (f10 - f11) - f9));
            int i7 = settingsPanel.section;
            if (i7 == 2) {
                f12 += settingsPanel.mdp(28.0f);
            }
            settingsPanel.maxScroll = f12;
            float f13 = ((float) settingsPanel.w - f7) / f25;
            float f14 = ((float) settingsPanel.h - f8) / f25;
            settingsPanel.card.set(f13, f14, f7 + f13, f8 + f14);
            settingsPanel.closeRect.set((settingsPanel.card.right - settingsPanel.cardPad) - settingsPanel.mdp(58.0f), settingsPanel.card.top + (settingsPanel.headerH * 0.2199999988079071f), settingsPanel.card.right - settingsPanel.cardPad, settingsPanel.card.top + (settingsPanel.headerH * 0.7799999713897705f));
            settingsPanel.footerRect.set(settingsPanel.card.left + settingsPanel.cardPad, settingsPanel.card.bottom - settingsPanel.footerH, settingsPanel.card.right - settingsPanel.cardPad, settingsPanel.card.bottom - settingsPanel.mdp(2.802596928649634e-45f));
            f17 = settingsPanel.card.left + settingsPanel.cardPad;
            float f15 = (settingsPanel.card.top + settingsPanel.headerH) + settingsPanel.mdp(f25);
            i9 = i17;
            while (true) {
                String[] strArr3 = SECTION_LABELS;
                if (i9 < strArr3.length) {
                    float f16 = Math.max(settingsPanel.chipText.measureText(strArr3[i9]) + (f2 * f25), settingsPanel.mdp(84.0f));
                    settingsPanel.tabRect[i9].set(f17, f15, f17 + f16, settingsPanel.mdp(28.0f) + f15);
                    f17 += f16 + f;
                    i9++;
                    continue;
                }
                break;
            }
            f26 = ((settingsPanel.card.top + settingsPanel.headerH) + settingsPanel.tabsH) + settingsPanel.mdp(2.802596928649634e-45f);
            i14 = i17;
            while (i17 < settingsPanel.rows.size()) {
                Row row2 = (Row) settingsPanel.rows.get(i17);
                float f18 = (settingsPanel.rowHeight * 0.4000000059604645f) + f26;
                int i10 = row2.kind;
                if (i10 == 7) {
                    float f19 = settingsPanel.titlePaint.measureText(row2.title) + settingsPanel.mdp(18.0f);
                    float f20 = settingsPanel.mdp(11.0f);
                    RectF rectF = settingsPanel.alphaTrack;
                    float f21 = (settingsPanel.card.left + settingsPanel.cardPad) + f19;
                    rectF.set(f21, f18 - settingsPanel.mdp(3.0f), ((settingsPanel.card.right - settingsPanel.cardPad) - (f20 * f25)) - settingsPanel.mdp(f27), f18 + settingsPanel.mdp(3.0f));
                    f26 += settingsPanel.rowHeight;
                    i14 = 1;
                } else {
                    f24 = settingsPanel.card.right - settingsPanel.cardPad;
                    i16 = row2.opts.length - 1;
                    while (i16 >= 0) {
                        float f22 = settingsPanel.chipText.measureText(row2.opts[i16]) + (f2 * f25);
                        Chip chip = new Chip(null);
                        chip.row = i17;
                        chip.index = i16;
                        chip.enabled = row2.enabled[i16];
                        RectF rectF2 = chip.rect;
                        float f23 = f24 - f22;
                        rectF2.set(f23, f18 - settingsPanel.mdp(16.0f), f24, settingsPanel.mdp(16.0f) + f18);
                        settingsPanel.chips.add(chip);
                        f24 -= f22 + f;
                        i16--;
                        f25 = 2.0f;
                    }
                    f26 += settingsPanel.rowHeight;
                }
                i17++;
                f27 = 8.0f;
                f25 = 2.0f;
            }
            if (i14 == 0) {
                settingsPanel.alphaTrack.setEmpty();
            }
        }
    }

    private void paintSetup() {
        float f = getResources().getDisplayMetrics().density;
        this.bgPaint.setColor(-1275068416);
        this.cardPaint.setColor(-266724834);
        this.borderPaint.setColor(-12829626);
        this.borderPaint.setStyle(Style.STROKE);
        this.borderPaint.setStrokeWidth(1.5f * f);
        Paint paint = this.headPaint;
        paint.setColor(-855307);
        this.headPaint.setTextSize(22.0f * f);
        this.headPaint.setTypeface(Typeface.DEFAULT_BOLD);
        this.titlePaint.setColor(-855307);
        this.titlePaint.setTextSize(16.0f * f);
        this.notePaint.setColor(-6645084);
        this.notePaint.setTextSize(12.0f * f);
        this.notePaint.setAntiAlias(true);
        Paint paint2 = this.chipText;
        float f2 = f * 14.0f;
        paint2.setTextSize(f2);
        this.chipText.setColor(-1644822);
        this.chipTextOn.setTextSize(f2);
        this.chipTextOn.setColor(-15719409);
        this.chipTextOn.setTypeface(Typeface.DEFAULT_BOLD);
        this.chipTextOff.setTextSize(f2);
        this.chipTextOff.setColor(-10592666);
        this.chipPaint.setStyle(Style.FILL);
    }

    private void rebuild() {
        this.rows.clear();
        int i = this.section;
        if (i == 1) {
            rebuildControls();
        } else {
            if (i == 2) {
                rebuildOther();
            } else {
                rebuildScreen();
            }
        }
        this.status = null;
        if (this.w > 0) {
            layoutCard();
            return;
        } else {
            this.chips.clear();
            return;
        }
    }

    private void rebuildControls() {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String str7;
        String str9;
        String str10;
        String str11;
        String str12;
        String str13;
        String str14;
        String str15;
        String str16;
        String str17;
        List list = this.rows;
        String[] strArr = new String[2];
        if (I18n.sChinese) {
            str = "\u5173";
        } else {
            str = "Off";
        }
        strArr[0] = str;
        if (I18n.sChinese) {
            str2 = "\u5f00";
        } else {
            str2 = "On";
        }
        strArr[1] = str2;
        boolean[] zArr = new boolean[]{true, true};
        boolean z = this.settings.fpsOverlay();
        if (I18n.sChinese) {
            str3 = "\u53f3\u4e0a\u89d2\u53e0\u52a0\u5e27\u7387\uff1b\u6570\u636e\u6765\u81ea perfSample\uff0c\u6bcf 0.5 \u79d2\u5237\u65b0\uff0c\u4e0d\u6321\u6309\u952e";
        } else {
            str3 = "FPS overlay at the top-right; data from perfSample, refreshed every 0.5 s, does not block keys";
        }
        if (I18n.sChinese) {
            str4 = "\u663e\u793a FPS";
        } else {
            str4 = "Show FPS";
        }
        Row row = new Row(4, str4, strArr, zArr, z, str3);
        list.add(row);
        List list2 = this.rows;
        String[] strArr2 = new String[1];
        if (I18n.sChinese) {
            str5 = "\u8c03\u6574\u2026";
        } else {
            str5 = "Adjust\u2026";
        }
        strArr2[0] = str5;
        boolean[] zArr2 = new boolean[1];
        zArr2[0] = true;
        String str6 = this.settings.layoutLabel();
        if (I18n.sChinese) {
            str7 = "\u8fdb\u5165\u7f16\u8f91\uff1a\u62d6\u52a8\u6309\u952e\u6539\u4f4d\u7f6e\uff0c\u62d6\u7a97\u53e3\u53ef\u79fb\u5f00\uff1b";
        } else {
            str7 = "Edit mode: drag a key to move it, drag the window to move it aside;";
        }
        StringBuilder stringBuilder = new StringBuilder(str7);
        String str8 = stringBuilder.append(str6).toString();
        if (I18n.sChinese) {
            str9 = "\u6309\u952e\u5e03\u5c40";
        } else {
            str9 = "Key layout";
        }
        Row row2 = new Row(6, str9, strArr2, zArr2, 0, str8);
        list2.add(row2);
        List list3 = this.rows;
        String[] strArr3 = new String[2];
        strArr3[0] = str;
        strArr3[1] = str2;
        boolean[] zArr3 = new boolean[]{true, true};
        boolean z2 = this.settings.rumble();
        if (I18n.sChinese) {
            str10 = "\u6309\u4e0b\u6309\u952e\u77ed\u9707 15 ms\uff1b\u5de6\u6447\u6746\u4e0d\u89e6\u53d1";
        } else {
            str10 = "Short 15 ms vibration on key press; the left stick does not trigger";
        }
        if (I18n.sChinese) {
            str11 = "\u6309\u952e\u9707\u52a8";
        } else {
            str11 = "Key vibration";
        }
        Row row3 = new Row(5, str11, strArr3, zArr3, z2, str10);
        list3.add(row3);
        List list4 = this.rows;
        String[] strArr4 = new String[2];
        strArr4[0] = str;
        strArr4[1] = str2;
        boolean[] zArr4 = new boolean[]{true, true};
        boolean z3 = this.settings.padShown();
        if (I18n.sChinese) {
            str12 = "\u5173\u95ed\u540e\u5c4f\u5e55\u865a\u62df\u6309\u952e\u548c + \u4e00\u8d77\u9690\u85cf\uff1b\u8fde\u63a5\u5b9e\u4f53\u624b\u67c4\u65f6\u53ef\u6309 ZR \u6253\u5f00\u8bbe\u7f6e";
        } else {
            str12 = "When off, on-screen touch keys and + are hidden together; with a physical controller connected, press ZR to open settings";
        }
        if (I18n.sChinese) {
            str13 = "\u865a\u62df\u89e6\u5c4f\u6309\u952e";
        } else {
            str13 = "On-screen touch keys";
        }
        Row row4 = new Row(13, str13, strArr4, zArr4, z3, str12);
        list4.add(row4);
        List list5 = this.rows;
        String[] strArr5 = new String[2];
        strArr5[0] = str;
        strArr5[1] = str2;
        boolean[] zArr5 = new boolean[]{true, true};
        boolean z4 = this.settings.controllerInput();
        if (I18n.sChinese) {
            str14 = "\u5173\u95ed\u540e\u62e6\u622a\u5b9e\u4f53\u624b\u67c4\u6309\u952e\u4e0e\u6447\u6746\uff1b\u865a\u62df\u89e6\u5c4f\u6309\u952e\u3001\u8fd4\u56de\u952e\u548c\u97f3\u91cf\u952e\u4e0d\u53d7\u5f71\u54cd";
        } else {
            str14 = "When off, physical controller buttons and sticks are blocked; on-screen touch keys, Back and volume keys are unaffected";
        }
        if (I18n.sChinese) {
            str15 = "\u5b9e\u4f53\u624b\u67c4";
        } else {
            str15 = "Physical controller";
        }
        Row row5 = new Row(17, str15, strArr5, zArr5, z4, str14);
        list5.add(row5);
        List list6 = this.rows;
        String[] strArr6 = new String[1];
        strArr6[0] = "";
        boolean[] zArr6 = new boolean[1];
        zArr6[0] = true;
        if (I18n.sChinese) {
            str16 = "\u62d6\u52a8\u6ed1\u5757\u8c03\u8282\u5168\u5c40\u6309\u952e\u900f\u660e\u5ea6\uff1b0% \u5b8c\u5168\u770b\u4e0d\u89c1\uff0c\u4f46\u6309\u4f4d\u7f6e\u4ecd\u6709\u6548";
        } else {
            str16 = "Drag the slider to set global key opacity; at 0% they are invisible but still work by position";
        }
        if (I18n.sChinese) {
            str17 = "\u6309\u952e\u4e0d\u900f\u660e\u5ea6";
        } else {
            str17 = "Key opacity";
        }
        Row row6 = new Row(7, str17, strArr6, zArr6, 0, str16);
        list6.add(row6);
    }

    private void rebuildOther() {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        String str11;
        String str12;
        String str13;
        String str14;
        String str15;
        String str16;
        String str17;
        String str18;
        String str19;
        List list = this.rows;
        String[] strArr = new String[1];
        if (I18n.sChinese) {
            str = "\u9009\u62e9\u2026";
        } else {
            str = "Select\u2026";
        }
        strArr[0] = str;
        boolean[] zArr = new boolean[1];
        zArr[0] = true;
        if (I18n.sChinese) {
            str2 = "\u81ea\u5b9a\u4e49\u9a71\u52a8";
        } else {
            str2 = "Custom driver";
        }
        if (I18n.sChinese) {
            str3 = "\u9009\u62e9\u7cfb\u7edf / \u5185\u7f6e / \u7528\u6237\u5bfc\u5165\u7684 Vulkan \u9a71\u52a8\uff1b\u6362\u9a71\u52a8\u9700\u91cd\u5f00\u6e38\u620f\u751f\u6548";
        } else {
            str3 = "Choose the system / built-in / user-imported Vulkan driver; switching takes effect after a restart";
        }
        Row row = new Row(19, str2, strArr, zArr, 0, str3);
        list.add(row);
        String[] strArr2 = new String[1];
        if (I18n.sChinese) {
            str4 = "\u5bfc\u51fa";
        } else {
            str4 = "Export";
        }
        strArr2[0] = str4;
        boolean[] zArr2 = new boolean[1];
        zArr2[0] = true;
        if (I18n.sChinese) {
            str5 = "\u4e00\u952e\u5bfc\u51fa\u65e5\u5fd7";
        } else {
            str5 = "Export logs";
        }
        if (I18n.sChinese) {
            str6 = "\u628a shell.log / log.txt / env.txt \u5bfc\u51fa\u5230 Download";
        } else {
            str6 = "Export shell.log / log.txt / env.txt into Download";
        }
        Row row2 = new Row(20, str5, strArr2, zArr2, 0, str6);
        this.rows.add(row2);
        str7 = this.settings.playerName();
        if (str7.isEmpty()) {
            if (I18n.sChinese) {
                str7 = "\u672a\u8bbe\u7f6e";
            } else {
                str7 = "Not set";
            }
        }
        List list2 = this.rows;
        String[] strArr3 = new String[1];
        strArr3[0] = str7;
        boolean[] zArr3 = new boolean[1];
        zArr3[0] = true;
        if (I18n.sChinese) {
            str8 = "\u4fdd\u5b58\u5230 env.txt \u7684 DM_NICK\uff0c\u91cd\u65b0\u5f00\u59cb\u6e38\u620f\u540e\u5237\u65b0";
        } else {
            str8 = "Saved to DM_NICK in env.txt, refreshed after restarting the game";
        }
        if (I18n.sChinese) {
            str9 = "\u73a9\u5bb6\u540d\u79f0";
        } else {
            str9 = "Player name";
        }
        Row row3 = new Row(18, str9, strArr3, zArr3, 0, str8);
        list2.add(row3);
        List list3 = this.rows;
        String[] strArr4 = new String[1];
        if (I18n.sChinese) {
            str10 = "\u5bfc\u51fa";
        } else {
            str10 = "Export";
        }
        strArr4[0] = str10;
        boolean[] zArr4 = new boolean[1];
        zArr4[0] = true;
        if (I18n.sChinese) {
            str11 = "\u628a files/save \u538b\u6210\u4e00\u4e2a zip \u653e\u8fdb\u300c\u4e0b\u8f7d\u300d\uff1b\u6587\u4ef6\u540d\u5e26\u65f6\u95f4\u6233";
        } else {
            str11 = "Compresses files/save into a zip in \"Downloads\"; the file name carries a timestamp";
        }
        if (I18n.sChinese) {
            str12 = "\u5bfc\u51fa\u5b58\u6863";
        } else {
            str12 = "Export save";
        }
        Row row4 = new Row(15, str12, strArr4, zArr4, 0, str11);
        list3.add(row4);
        List list4 = this.rows;
        String[] strArr5 = new String[1];
        if (I18n.sChinese) {
            str13 = "\u5bfc\u5165";
        } else {
            str13 = "Import";
        }
        strArr5[0] = str13;
        boolean[] zArr5 = new boolean[1];
        zArr5[0] = true;
        if (I18n.sChinese) {
            str14 = "\u4ece\u300c\u4e0b\u8f7d\u300d\u91cc\u53d6\u6700\u65b0\u7684 MCD-\u5b58\u6863-*.zip \u89e3\u56de files/save\uff1b\u540c\u540d\u6587\u4ef6\u4f1a\u88ab\u8986\u76d6";
        } else {
            str14 = "Takes the latest MCD-\u5b58\u6863-*.zip from \"Downloads\" and extracts it back to files/save; files with the same name are overwritten";
        }
        if (I18n.sChinese) {
            str15 = "\u5bfc\u5165\u5b58\u6863";
        } else {
            str15 = "Import save";
        }
        Row row5 = new Row(16, str15, strArr5, zArr5, 0, str14);
        list4.add(row5);
        List list5 = this.rows;
        String[] strArr6 = new String[2];
        if (I18n.sChinese) {
            str16 = "\u5173";
        } else {
            str16 = "Off";
        }
        strArr6[0] = str16;
        if (I18n.sChinese) {
            str17 = "\u5f00";
        } else {
            str17 = "On";
        }
        strArr6[1] = str17;
        boolean[] zArr6 = new boolean[]{true, true};
        boolean z = this.settings.touchTrace();
        if (I18n.sChinese) {
            str18 = "\u5728 logcat \u6253 [scene]/[touch] \u73b0\u573a\u884c\uff08\u6ed1\u52a8\u65f6\u624d\u6709\uff09\uff1b\u6447\u6746\u6216\u6309\u952e\u53d1\u75af\u65f6\u6253\u5f00\u6765\u5b9a\u4f4d";
        } else {
            str18 = "Prints [scene]/[touch] trace lines to logcat (only while swiping); turn on to debug a runaway stick or key";
        }
        if (I18n.sChinese) {
            str19 = "\u8bca\u65ad\u65e5\u5fd7";
        } else {
            str19 = "Diagnostic log";
        }
        Row row6 = new Row(12, str19, strArr6, zArr6, z, str18);
        list5.add(row6);
    }

    private void rebuildScreen() {
        String str;
        String str2;
        int i2;
        String str3;
        String str4;
        String str6;
        String str7;
        String str9;
        List list = this.rows;
        String[] strArr = new String[2];
        if (I18n.sChinese) {
            str = "\u5e95\u5ea7 1080p";
        } else {
            str = "Docked 1080p";
        }
        strArr[0] = str;
        if (I18n.sChinese) {
            str2 = "\u638c\u673a 720p";
        } else {
            str2 = "Handheld 720p";
        }
        i2 = 1;
        strArr[i2] = str2;
        boolean[] zArr = new boolean[]{true, true};
        if (this.settings.opMode() == i2) {
            i2 = 0;
        }
        if (I18n.sChinese) {
            str3 = "\u5e95\u5ea7 1080p / \u638c\u673a 720p\uff1b\u753b\u9762\u5c3a\u5bf8\u6ca1\u53d8\u5c31\u91cd\u5f00\u6e38\u620f";
        } else {
            str3 = "Docked 1080p / handheld 720p; if the picture size does not change, restart the game";
        }
        boolean[] zArr2 = zArr;
        if (I18n.sChinese) {
            str4 = "\u5206\u8fa8\u7387";
        } else {
            str4 = "Resolution";
        }
        Row row = new Row(1, str4, strArr, zArr2, i2, str3);
        list.add(row);
        List list2 = this.rows;
        String[] strArr2 = ShellSettings.FPS_LABELS;
        boolean[] zArr3 = new boolean[]{true, true, true, true};
        int i4 = this.settings.fpsIndex();
        String str5 = this.settings.fpsEffectiveLabel();
        if (I18n.sChinese) {
            str6 = "host \u751f\u6548\uff1a";
        } else {
            str6 = "host active: ";
        }
        StringBuilder stringBuilder = new StringBuilder(str6);
        StringBuilder stringBuilder2 = stringBuilder.append(str5);
        if (I18n.sChinese) {
            str7 = "\uff1b120 \u5b9e\u9a8c\u6863\u9700\u91cd\u5f00\u6e38\u620f";
        } else {
            str7 = "; the 120 experimental tier needs a game restart";
        }
        String str8 = stringBuilder2.append(str7).toString();
        if (I18n.sChinese) {
            str9 = "\u5e27\u7387";
        } else {
            str9 = "Frame rate";
        }
        Row row2 = new Row(3, str9, strArr2, zArr3, i4, str8);
        list2.add(row2);
    }

    private void showPlayerNameDialog() {
        String str;
        String str2;
        String str3;
        String str4;
        Builder builder = new Builder(getContext());
        if (I18n.sChinese) {
            str = "\u73a9\u5bb6\u540d\u79f0";
        } else {
            str = "Player name";
        }
        builder.setTitle(str);
        EditText editText = new EditText(getContext());
        editText.setSingleLine(true);
        if (I18n.sChinese) {
            str2 = "\u672a\u8bbe\u7f6e";
        } else {
            str2 = "Not set";
        }
        editText.setHint(str2);
        LengthFilter lengthFilter = new LengthFilter(16);
        InputFilter[] inputFilterArr = new InputFilter[1];
        inputFilterArr[0] = lengthFilter;
        editText.setFilters(inputFilterArr);
        editText.setText(this.settings.playerName());
        editText.selectAll();
        this.playerNameInput = editText;
        builder.setView(editText);
        if (I18n.sChinese) {
            str3 = "\u4fdd\u5b58";
        } else {
            str3 = "Save";
        }
        builder.setPositiveButton(str3, this);
        if (I18n.sChinese) {
            str4 = "\u53d6\u6d88";
        } else {
            str4 = "Cancel";
        }
        builder.setNegativeButton(str4, null);
        builder.show();
    }

    void close() {
        setVisibility(8);
        this.status = null;
    }

    public void onClick(DialogInterface dialogInterface, int i) {
        EditText editText = this.playerNameInput;
        if (editText == null) {
            return;
        } else {
            String str = editText.getText().toString();
            String str2 = this.listener.onPlayerName(str);
            rebuild();
            this.status = str2;
            if (this.w > 0) {
                layoutCard();
            }
            invalidate();
            return;
        }
    }

    protected void onDraw(Canvas canvas) {
        int i8;
        int i9;
        Paint paint3;
        int i10;
        String str;
        int i13;
        int i14;
        Paint paint6;
        int i16;
        int i17;
        float f13;
        int i18;
        String str2;
        Paint paint9;
        String str3;
        SettingsPanel settingsPanel = this;
        int i = settingsPanel.w;
        if (i == 0) {
            return;
        } else {
            float f = (float) i;
            float f2 = (float) settingsPanel.h;
            Paint paint = settingsPanel.bgPaint;
            Canvas canvas2 = canvas;
            canvas2.drawRect(0.0f, 0.0f, f, f2, paint);
            float f3 = settingsPanel.cardPad;
            float f4 = settingsPanel.mdp(16.0f);
            canvas2.drawRoundRect(settingsPanel.card, f4, f4, settingsPanel.cardPaint);
            canvas2.drawRoundRect(settingsPanel.card, f4, f4, settingsPanel.borderPaint);
            canvas2.drawText(SECTION_LABELS[settingsPanel.section], settingsPanel.card.left + f3, settingsPanel.card.top + (settingsPanel.headerH * 0.6800000071525574f), settingsPanel.headPaint);
            i10 = 0;
            while (true) {
                String[] strArr = SECTION_LABELS;
                int i4 = strArr.length;
                i16 = 1073741824;
                if (i10 < i4) {
                    if (i10 == settingsPanel.section) {
                        i8 = 1;
                    } else {
                        i8 = 0;
                    }
                    Paint paint2 = settingsPanel.chipPaint;
                    if (i8 != 0) {
                        i9 = -9449613;
                    } else {
                        i9 = -13750730;
                    }
                    paint2.setColor(i9);
                    canvas2.drawRoundRect(settingsPanel.tabRect[i10], settingsPanel.mdp(9.0f), settingsPanel.mdp(9.0f), settingsPanel.chipPaint);
                    if (i8 != 0) {
                        paint3 = settingsPanel.chipTextOn;
                    } else {
                        paint3 = settingsPanel.chipText;
                    }
                    float f5 = paint3.measureText(strArr[i10]);
                    canvas2.drawText(strArr[i10], settingsPanel.tabRect[i10].centerX() - (f5 / i16), settingsPanel.tabRect[i10].centerY() + settingsPanel.mdp(5.0f), paint3);
                    i10++;
                    continue;
                }
                break;
            }
            settingsPanel.chipPaint.setColor(-13750730);
            canvas2.drawRoundRect(settingsPanel.closeRect, settingsPanel.mdp(9.0f), settingsPanel.mdp(9.0f), settingsPanel.chipPaint);
            Paint paint4 = settingsPanel.chipText;
            if (I18n.sChinese) {
                str = "\u5173\u95ed";
            } else {
                str = "Close";
            }
            float f6 = paint4.measureText(str);
            canvas2.drawText(str, settingsPanel.closeRect.centerX() - (f6 / i16), settingsPanel.closeRect.centerY() + settingsPanel.mdp(5.0f), settingsPanel.chipText);
            settingsPanel.borderPaint.setColor(872415231);
            float f7 = settingsPanel.card.left + f3;
            float f8 = settingsPanel.card.top + settingsPanel.headerH;
            canvas2.drawLine(f7, f8 - settingsPanel.mdp(4.0f), settingsPanel.card.right - f3, (settingsPanel.card.top + settingsPanel.headerH) - settingsPanel.mdp(4.0f), settingsPanel.borderPaint);
            settingsPanel.borderPaint.setColor(-12829626);
            f13 = ((settingsPanel.card.top + settingsPanel.headerH) + settingsPanel.tabsH) + settingsPanel.mdp(4.0f);
            int i12 = canvas2.save();
            canvas2.clipRect(settingsPanel.card.left + settingsPanel.mdp(4.0f), f13, settingsPanel.card.right - settingsPanel.mdp(4.0f), settingsPanel.footerRect.top);
            canvas2.translate(0.0f, -settingsPanel.scrollY);
            i18 = 0;
            while (i18 < settingsPanel.rows.size()) {
                Row row = (Row) settingsPanel.rows.get(i18);
                float f9 = (settingsPanel.rowHeight * 0.4000000059604645f) + f13;
                canvas2.drawText(row.title, settingsPanel.card.left + f3, f9 + settingsPanel.mdp(5.0f), settingsPanel.titlePaint);
                canvas2.save();
                canvas2.clipRect(settingsPanel.card.left + f3, (settingsPanel.rowHeight * 0.6000000238418579f) + f13, settingsPanel.card.right - f3, (settingsPanel.rowHeight * 0.9900000095367432f) + f13);
                canvas2.drawText(row.note, settingsPanel.card.left + f3, (settingsPanel.rowHeight * 0.8600000143051147f) + f13, settingsPanel.notePaint);
                canvas2.restore();
                if (row.kind == 7) {
                    settingsPanel.drawAlphaSlider(canvas2, f9);
                    f13 += settingsPanel.rowHeight;
                    i17 = i16;
                } else {
                    Iterator iterator = settingsPanel.chips.iterator();
                    while (iterator.hasNext()) {
                        Chip chip = (Chip) iterator.next();
                        if (chip.row == i18 && chip.index >= 0 && chip.index < row.opts.length) {
                            if (chip.index == row.current) {
                                i13 = 1;
                            } else {
                                i13 = 0;
                            }
                            Paint paint5 = settingsPanel.chipPaint;
                            if (!chip.enabled) {
                                i14 = -14474456;
                            } else {
                                if (i13 != 0) {
                                    i14 = -9449613;
                                } else {
                                    i14 = -13750730;
                                }
                            }
                            paint5.setColor(i14);
                            RectF rectF = chip.rect;
                            float f10 = settingsPanel.mdp(9.0f);
                            float f11 = settingsPanel.mdp(9.0f);
                            int i15 = i16;
                            canvas2.drawRoundRect(rectF, f10, f11, settingsPanel.chipPaint);
                            if (!chip.enabled) {
                                paint6 = settingsPanel.chipTextOff;
                            } else {
                                if (i13 != 0) {
                                    paint6 = settingsPanel.chipTextOn;
                                } else {
                                    paint6 = settingsPanel.chipText;
                                }
                            }
                            float f12 = paint6.measureText(row.opts[chip.index]);
                            canvas2.drawText(row.opts[chip.index], chip.rect.centerX() - (f12 / i15), chip.rect.centerY() + settingsPanel.mdp(5.0f), paint6);
                            i16 = i15;
                        }
                    }
                    i17 = i16;
                    f13 += settingsPanel.rowHeight;
                }
                i18++;
                i16 = i17;
            }
            int i19 = i16;
            if (settingsPanel.section == 2) {
                if (I18n.sChinese) {
                    str2 = "\u514d\u8d39\u8d44\u6e90,\u5012\u5356\u8005\u53f8\u51e4";
                } else {
                    str2 = "Free resources, reseller's mother is dead";
                }
                Paint paint7 = settingsPanel.notePaint;
                canvas2.drawText(str2, settingsPanel.card.left + settingsPanel.cardPad, settingsPanel.mdp(18.0f) + f13, paint7);
            }
            canvas2.restoreToCount(i12);
            settingsPanel.borderPaint.setColor(654311423);
            float f14 = settingsPanel.card.left + f3;
            float f15 = settingsPanel.footerRect.top;
            float f16 = settingsPanel.card.right - f3;
            float f17 = settingsPanel.footerRect.top;
            Paint paint8 = settingsPanel.borderPaint;
            canvas2.drawLine(f14, f15, f16, f17, paint8);
            settingsPanel.borderPaint.setColor(-12829626);
            str3 = settingsPanel.status;
            if (str3 != null) {
                paint9 = settingsPanel.chipText;
            } else {
                paint9 = settingsPanel.notePaint;
            }
            Paint paint10 = paint9;
            if (str3 == null) {
                if (I18n.sChinese) {
                    str3 = "\u6539\u52a8\u5df2\u4fdd\u5b58\uff1b\u6807 120 \u5b9e\u9a8c / \u5206\u8fa8\u7387 \u7684\u9879\u76ee\u53ef\u80fd\u8981\u91cd\u5f00\u6e38\u620f\u3002";
                } else {
                    str3 = "Changes saved; items marked 120 experimental / resolution may need a game restart.";
                }
            }
            String str4 = str3;
            float f18 = settingsPanel.card.left + f3;
            float f19 = settingsPanel.footerRect.top;
            settingsPanel.drawWrapped(canvas, str4, f18, settingsPanel.mdp(18.0f) + f19, (settingsPanel.card.right - settingsPanel.card.left) - (f3 * i19), paint10, settingsPanel.mdp(15.0f), 2);
            return;
        }
    }

    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        this.w = i;
        this.h = i2;
        layoutCard();
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        Listener listener;
        boolean z2;
        Chip chip;
        boolean z4;
        String str2;
        String str3;
        int i = motionEvent.getActionMasked();
        int i2 = this.w;
        if (i2 == 0) {
            return true;
        } else {
            float f = motionEvent.getX();
            float f2 = motionEvent.getY();
            z4 = false;
            if (i == 0) {
                this.dragStartY = f2;
                this.dragStartScroll = this.scrollY;
                this.scrolling = z4;
            }
            float f3 = this.scrollY + f2;
            if (!this.alphaTrack.isEmpty() && !this.alphaDragging && i == 0) {
                float f4 = this.alphaTrack.top;
                if (f3 >= f4 - mdp(26.0f) && f3 <= this.alphaTrack.bottom + mdp(26.0f) && f >= this.alphaTrack.left - mdp(22.0f) && f <= this.alphaTrack.right + mdp(52.0f)) {
                    this.alphaDragging = true;
                }
            }
            boolean z = this.alphaDragging;
            if (z) {
                if (i != 2 && i != 0) {
                    if (i == 1 || i == 3) {
                        this.alphaDragging = z4;
                        this.listener.onPadAlpha(this.alphaValue);
                        invalidate();
                        return true;
                    }
                } else {
                    float f5 = f - this.alphaTrack.left;
                    float f6 = this.alphaTrack.right - this.alphaTrack.left;
                    int i9 = Math.round(Math.max(0.0f, Math.min(1.0f, f5 / Math.max(1.0f, f6))) * 255.0f);
                    if (i9 != this.alphaValue) {
                        this.alphaValue = i9;
                        this.listener.onPadAlpha(i9);
                        invalidate();
                    }
                    return true;
                }
            }
            if (i == 2 && !z && this.maxScroll > 0) {
                float f7 = f2 - this.dragStartY;
                if (!this.scrolling && Math.abs(f7) > mdp(8.0f)) {
                    this.scrolling = true;
                }
                if (this.scrolling) {
                    this.scrollY = Math.max(0.0f, Math.min(this.maxScroll, this.dragStartScroll - f7));
                    invalidate();
                    return true;
                }
            }
            if (i == 1 || i == 3) {
                this.scrolling = z4;
            }
            if (i != 0) {
                return true;
            } else {
                if (this.closeRect.contains(f, f2)) {
                    this.listener.onClose();
                    return true;
                } else {
                    z2 = z4;
                    while (true) {
                        RectF[] rectFArr = this.tabRect;
                        if (z2 < rectFArr.length) {
                            if (rectFArr[z2].contains(f, f2)) {
                                break;
                            } else {
                                z2++;
                                continue;
                            }
                        } else {
                            Iterator iterator = this.chips.iterator();
                            while (true) {
                                boolean z3 = iterator.hasNext();
                                str3 = null;
                                if (z3) {
                                    chip = (Chip) iterator.next();
                                    if (!chip.enabled || !chip.rect.contains(f, f3)) {
                                        continue;
                                    }
                                } else {
                                    chip = str3;
                                }
                                break;
                            }
                            if (chip == null) {
                                return true;
                            } else {
                                if (chip.row >= 0 && chip.row < this.rows.size()) {
                                    Row row = (Row) this.rows.get(chip.row);
                                    if (chip.index >= 0 && chip.index < row.opts.length) {
                                        try {
                                            int i10 = row.kind;
                                            if (i10 != 19) {
                                                if (i10 != 20) {
                                                    if (i10 != 1) {
                                                        if (i10 != 3) {
                                                            if (i10 != 4) {
                                                                if (i10 != 5) {
                                                                    if (i10 != 6) {
                                                                        if (i10 != 12) {
                                                                            if (i10 != 13) {
                                                                                if (i10 != 18) {
                                                                                    if (i10 != 17) {
                                                                                        if (i10 != 15) {
                                                                                            if (i10 == 16) {
                                                                                                str3 = this.listener.onSaveImport();
                                                                                            }
                                                                                        } else {
                                                                                            str3 = this.listener.onSaveExport();
                                                                                        }
                                                                                    } else {
                                                                                        str3 = this.listener.onControllerInput(chip.index);
                                                                                    }
                                                                                } else {
                                                                                    showPlayerNameDialog();
                                                                                    return true;
                                                                                }
                                                                            } else {
                                                                                str3 = this.listener.onPadShown(chip.index);
                                                                            }
                                                                        } else {
                                                                            listener = this.listener;
                                                                            if (chip.index == 1) {
                                                                                z4 = true;
                                                                            }
                                                                            str3 = listener.onTouchTrace(z4);
                                                                        }
                                                                    } else {
                                                                        this.listener.onEditLayout();
                                                                        return true;
                                                                    }
                                                                } else {
                                                                    Listener listener2 = this.listener;
                                                                    if (chip.index == 1) {
                                                                        z4 = true;
                                                                    }
                                                                    str3 = listener2.onRumble(z4);
                                                                }
                                                            } else {
                                                                Listener listener3 = this.listener;
                                                                if (chip.index == 1) {
                                                                    z4 = true;
                                                                }
                                                                str3 = listener3.onFpsDisplay(z4);
                                                            }
                                                        } else {
                                                            str3 = this.listener.onFpsPin(ShellSettings.FPS_STEPS[chip.index]);
                                                        }
                                                    } else {
                                                        Listener listener4 = this.listener;
                                                        if (chip.index != 1) {
                                                            z4 = true;
                                                        }
                                                        str3 = listener4.onOpMode(z4);
                                                    }
                                                } else {
                                                    LogExporter.export(getContext());
                                                    return true;
                                                }
                                            } else {
                                                DriverPicker.showDialog(getContext());
                                                return true;
                                            }
                                        } catch (Throwable throwable) {
                                            int i11 = row.kind;
                                            Log.w("McdSettingsPanel", new StringBuilder("row ").append(i11).append(" threw").toString(), throwable);
                                            String str = String.valueOf(throwable);
                                            if (I18n.sChinese) {
                                                str2 = "\u64cd\u4f5c\u5931\u8d25\uff1a";
                                            } else {
                                                str2 = "Operation failed: ";
                                            }
                                            StringBuilder stringBuilder = new StringBuilder(str2);
                                            str3 = stringBuilder.append(str).toString();
                                        }
                                        rebuild();
                                        if (str3 != null) {
                                            this.status = str3;
                                        }
                                        invalidate();
                                    }
                                }
                                return true;
                            }
                        }
                    }
                    if (this.section != z2) {
                        this.section = z2;
                        this.scrollY = 0.0f;
                        rebuild();
                        layoutCard();
                        invalidate();
                    }
                    return true;
                }
            }
        }
    }

    void open() {
        this.scrollY = 0.0f;
        rebuild();
        layoutCard();
        setVisibility(0);
        invalidate();
    }

    void setStatus(String str) {
        this.status = str;
        invalidate();
    }

    void showSection(int i) {
        int i2;
        i2 = 1;
        if (i != i2) {
            i2 = 2;
            if (i != i2) {
                i2 = 0;
            }
        }
        this.section = i2;
        this.scrollY = 0.0f;
    }
}
