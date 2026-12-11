# 相对共创原版的改动清单

基线：社区共创版启动器（`com.ghjicb.mcd` 1.17.0）。
下面每一条都能在 `src/smali/` 里找到对应代码。

## 新增类

| 类 | 作用 |
|---|---|
| `PadHider` | 单键隐藏的持久化与生效：prefs 键 `pad_hidden`（逗号分隔），`toggle/load/save/list/apply`，另有 `defaultLayout` 读内置布局、`readAssetLayout` 读 `assets/pad_layout.txt` |
| `DriverPicker` | 自定义 Vulkan 驱动：三选一（系统/内置/用户），导入走 `ACTION_OPEN_DOCUMENT`，按文件头 `PK\3\4` 区分 zip 与裸 .so |
| `GameLang` | 系统语言到游戏语言的映射（zh-Hans/zh-Hant/en 等） |
| `LogExporter` | 把启动器日志打包成可分享文件（排查用） |

## 修改（关键点）

### `LayoutEditor`
- 新增字段 `hideBtn` / `resetBtn` / `hider`，构造开头创建两个 `RectF`
- `layoutCard` 之后由 `onDraw` 调 `layoutExtraButtons()` 定位两按钮（不能在构造函数里 layout，见下）
- `onDraw` 画「隐藏 / 恢复」两按钮，隐藏按钮文案随当前键是否已隐藏变化
- `onTouchEvent` 先判两按钮再走原有逻辑
- 新增 `onHideClicked()`：取 `selected` → `PadHider.toggle` → `apply` → `clearSelection` → `syncPadHidden` → Toast
- 新增 `onResetClicked()`：`PadHider.clear` → `apply` → `PadOverlay.setLayout(defaultLayout)` → Toast

### `PadOverlay`
- `CTLS` 维持 12 键（曾试过加第 13 个 `left` 键，后按需求删除）
- 新增包可见 `clearSelection()`：把 `selected` 置空，避免隐藏后高亮框残留
- `hidden` / `hiddenNow` / `setHiddenControls` 为共创版已有机制，未改语义

### `GameActivity`
- `syncPadHidden()` 从 `private` 改为包可见（供 `LayoutEditor` 调用），类内 4 处调用与
  `-$$Nest$msyncPadHidden` bridge 同步改为 `invoke-virtual`
- 新增 `onActivityResult`：把驱动导入的文件选择结果交给 `DriverPicker.handleResult`
- `controllerButtonFor(int)`：`KEYCODE_DPAD_UP`(0x13) 返回 0，屏蔽手柄十字键上；其余原样

### `SettingsPanel`
- 「其他」分组新增「自定义驱动」行（kind 0x13），点击调 `DriverPicker.showDialog`
- 新增「语言」行，调 `GameLang`

### `EnvFile`
- `merge` 跳过块外的 `DM_VK_DRIVER=` / `DM_LANG=` 静态行，避免 env.txt 覆盖面板选择

### `ShellSettings`
- `blockRows()` 把面板选中的驱动 / 语言作为 `DM_VK_DRIVER=` / `DM_LANG=` 写进启动参数

## 踩过的坑（留给后来者）

1. `LayoutEditor.<init>` 里 `const p0, -0xefdbf1` 之后 `p0` 变成 int，任何 `iput-object v0, p0, ...`
   都会 VerifyError。新增字段的初始化必须放在构造函数最开头。
2. `layoutCard` 结束时 `p0` 已被当成 float 参数传给 `RectF.set`，之后不能再对它调实例方法。
   按钮定位只能放到 `onDraw` / `onTouchEvent`。
3. smali 的 `if-eqz` 是「等于 0 跳」，`if-nez` 是「不等于 0 跳」，`if-gtz` 是「大于 0 跳」。
   这一处写反会让整条链路静默失效（隐藏写了 prefs 却不生效、恢复默认永远走空表）。
4. 跨类访问 `private` 字段 smali 能汇编，但 ART 运行期抛 `IllegalAccessError`。要访问就加包可见方法。
5. 打包时 `classes.dex` 必须来自当前 smali，源码改了 dex 没重编，会出现「改了半天没反应」。
