# MCD Shell — Minecraft Dungeons 安卓启动器修改版

这个仓库**只包含启动器外壳的源码修改**（Java / smali / 打包脚本），
不包含、也不分发《Minecraft Dungeons》的任何游戏内容。

> A modified launcher shell for the Android port of Minecraft Dungeons.
> This repository contains **only the shell changes** (Java / smali / build scripts).
> No game content is included or distributed.

---

## 这是什么

《我的世界地下城》在安卓上靠一个社区启动器（壳子）加载游戏本体：
壳子负责解包资源、设置环境变量、启动 Vulkan 渲染、提供屏幕虚拟按键、
读取手柄输入。本仓库是我们对这一层所做的修改。

修改集中在四件事：

| 功能 | 说明 |
|---|---|
| 单键隐藏 | 在按键布局编辑窗口里选中一个键点「隐藏」，它只从屏幕上消失，其余键不动；再点一次恢复 |
| 恢复默认布局 | 一键把 12 个键的坐标恢复成内置的默认布局（`assets/pad_layout.txt`） |
| 自定义 Vulkan 驱动 | 设置里可选「系统驱动 / 内置驱动 / 用户导入」，导入走系统文件选择器，支持 .so 与 .zip |
| 跟随系统语言 | 面板文案按系统语言切换中文 / 繁中 / 英文，取代原来写死的中文 |

更细的逐条改动见 [docs/CHANGES.md](docs/CHANGES.md)。

## 目录结构

```
src/smali/    实际汇编进 APK 的 smali 源码（60 个文件）
src/java/     同一份代码的反编译等价 Java（仅供阅读，不参与构建）
assets/       env.txt、mods/*.tsv（补丁定义）、pad_layout.txt、overlay、内置 Turnip 驱动
tools/        make.sh（一键构建）、pack.py（重打包 + v2 签名）、apksign.py
docs/         CHANGES.md（改动清单）、BUILD.md（构建说明）、SO_PATCHES.md（so 补丁）
legacy/       d1shell：自研 Java 版启动器（历史分支，非当前发布包，见其 README）
```

### 仓库里有什么、没有什么

| 内容 | 是否入库 | 说明 |
|---|---|---|
| 壳子 smali / Java 源码 | 是 | 我们改的部分 |
| `lib/*.so` 运行时 | **否** | 来自上游（GPL-3.0）与共创者，版权不在本项目，见「so 从哪来」 |
| `assets/mods/*.tsv` | 是 | 补丁**定义**（地址、寄存器、指令对），不含游戏代码 |
| `assets/env.txt`、`pad_layout.txt`、overlay | 是 | 壳的配置与资源。**`env.txt` 必须随包保留**：缺了它游戏会出现大量问题（环境变量、渲染模式、字体/音频路径都靠它） |
| `assets/drivers/Turnip_Gen8_V39/` | 是 | **开源驱动**（Turnip / Mesa，MIT），实际为 v26.3.0-20261004-A8xx，目录名是历史遗留 |
| `assets/mods/*.patched.bin` | **否** | 游戏模块的改写产物，属于游戏代码 |
| `assets/embedded_pack.bundle.zst` | **否** | 游戏本体资源（GB 级） |
| `assets/skin/*.png` | **否** | 按键贴图，著作权属 Microsoft / Mojang；需自备，缺失时按钮画成纯色圆兜底 |
| 签名密钥 | **否** | 任何人自己生成 |

## 底包（必须自备）

这个仓库**不含任何游戏字节**：没有 `assets/mods/*.patched.bin`（游戏模块改写产物）、
没有游戏资源、没有皮肤、没有游戏模块的改写产物。这些都属于游戏或上游运行时，不能随本仓库分发。

构建时需要你自备一份**能直接安装运行的启动器底包**，放在 `base/base.apk`：

- 底包里必须存在 `assets/mods/main.patched.bin` 与 `lib/arm64-v8a/libdmplay.so`
  （`tools/make.sh` 会检查这两项，缺一就报错退出）
- 底包由游戏本体与上游运行时组成，请通过你自己的合法途径获得
- 底包不入库：`base/` 与 `keys/` 都已写进 `.gitignore`

## so 从哪来、怎么改

**本仓库不再包含任何运行时 so。** 构建时它们从底包（`base/base.apk`）原样继承。

原因：运行时 `libdmplay.so` 是 [zFitness/nx2arm](https://github.com/zFitness/nx2arm) 的编译产物，
该上游采用 **GPL-3.0**。按 GPL 分发二进制必须同时提供对应源码，我们不掌握完整源码，
因此不在这里分发——需要时请到上游获取源码自行编译，或用构建器产出的底包。

| so | 来源 | 说明 |
|---|---|---|
| `libdmplay.so` | [zFitness/nx2arm](https://github.com/zFitness/nx2arm)（GPL-3.0） | 源码在上游；本仓库不提供二进制 |
| `libadrenotools.so` 等 | adrenotools / 共创者 | 随底包提供 |
| `assets/drivers/Turnip_Gen8_V39/` | Turnip / Mesa（MIT） | 开源驱动，保留在 `assets/` 下 |

| so | 来源 | 怎么改 |
|---|---|---|
| `libdmplay.so` | [zFitness/nx2arm](https://github.com/zFitness/nx2arm)（上游，安卓端 Switch 兼容运行时） | 去上游改 C 源码后编译替换；或对本仓库的 so 做二进制补丁 |
| `libadrenotools.so` | adrenotools（上游开源） | 同上 |
| `libhook_impl.so` `libmain_hook.so` `libgsl_alloc_hook.so` `libfile_redirect_hook.so` | 共创者 / 上游 | 二进制补丁 |
| `libmcdzstd.so` | 项目内构建 | 二进制补丁 |

> 注：以下补丁记录针对底包里的 `libdmplay.so`，本仓库不再附带该二进制，只记录改法。（Mali GPU 方向的 fd 选择与缓存维护），
> 逐条记录与复现脚本见 [docs/SO_PATCHES.md](docs/SO_PATCHES.md) 与 `tools/patch_dmplay.py`。
>
> 除上述可复现的 4 处之外，早期的 host 层（音频链路、输入、场景识别等）还改动过不少地方，
> 那些改动当时没有纳入版本管理，**具体清单已不可考**；`libdmplay.so` 就是这些改动的产物。
> 因此 so 只提供二进制，不声称与上游等价。

## 想改哪里，看这张表

| 想改的东西 | 改这个文件 |
|---|---|
| 默认按键坐标 | `assets/pad_layout.txt`（`v1;名称,x,y,缩放,尺寸;...`） |
| 加/删按键 | `src/smali/com/ghjicb/mcd/PadOverlay.smali` 的 `<clinit>`（`CTLS` 数组，7 元组：名称/位/纵/横/类型/图片/缩放） |
| 按键贴图 | `assets/skin/btn_*.png`（自备，仓库不含） |
| 隐藏逻辑（存哪、怎么生效） | `src/smali/.../PadHider.smali` |
| 编辑窗口按钮与交互 | `src/smali/.../LayoutEditor.smali`（`onDraw` / `onTouchEvent` / `onHideClicked` / `onResetClicked`） |
| 手柄按键映射 | `src/smali/.../GameActivity.smali` 的 `controllerButtonFor` |
| 驱动选择与导入 | `src/smali/.../DriverPicker.smali` |
| 语言切换 | `src/smali/.../GameLang.smali` + `src/smali/.../SettingsPanel.smali` |
| 启动环境变量 | `assets/env.txt`（`DM_*`，启动器也会按设置覆盖部分项） |
| 打包与签名 | `tools/pack.py`、`tools/make.sh` |

改完 `./tools/make.sh base/base.apk out.apk` 即可出包；`src/java/` 只是方便阅读的等价源码，不参与构建。

## 构建器与专属构建包（重要）

本仓库的 `lib/*.so` 与 `assets/mods/*.tsv` **不是**拿到公开构建器就能直接产出的。

构建器本身（[zFitness/nx2arm](https://github.com/zFitness/nx2arm)）只提供框架；
每个游戏还需要一份**专属构建包**——请在构建器 App 内的「社区」里下载
《Minecraft Dungeons》对应的那一份，再配合本仓库使用。

只克隆构建器、不装专属构建包，构建出来的包无法启动游戏。

## 构建

```bash
mkdir -p base keys
cp /path/to/你的底包.apk base/base.apk
cp /path/to/你的签名密钥.json keys/key.json

./tools/make.sh base/base.apk out.apk
```

`make.sh` 四步：校验底包 → 汇编 `src/smali` 成 `classes.dex` → 用 `tools/pack.py`
替换 `classes.dex` / `assets/pad_layout.txt` 并做 v2 签名 → `apksigner verify`。
其余条目（游戏模块、so、资源）从底包**原样继承、不重压缩**。

手动分步等价于：

```bash
cd src/smali && smali assemble -o /tmp/classes.dex com && cd ../..
MCD_BASE=base/base.apk MCD_KEY=keys/key.json \
  python3 tools/pack.py /tmp/classes.dex out.apk
```

## 法律与免责声明 / Legal

**本项目与 Mojang Studios、Microsoft、Xbox Game Studios 无任何关联。**

1. **不含游戏内容。** 仓库内没有任何《Minecraft Dungeons》的纹理、模型、
   音频、关卡数据、游戏可执行代码或其打包文件。这些内容的著作权归
   Mojang Studios / Microsoft 所有。
2. **需要正版游戏。** 本项目只是修改一个需要游戏本体才能运行的启动器外壳。
   使用者必须自行合法获得游戏文件，本项目不提供、不引导获取任何游戏文件。
3. **运行时不随仓库分发。** 安卓端的 Switch 兼容运行时来自独立的上游项目
   （[zFitness/nx2arm](https://github.com/zFitness/nx2arm)，**GPL-3.0**）。本仓库
   **不包含**其二进制或源码；构建时所需 so 由使用者自备的底包提供。需要修改运行时
   本身请到上游获取源码，并按 GPL-3.0 履行相应义务。
4. **不含密钥。** 仓库内不含 APK 签名私钥、游戏解密密钥或任何凭据。
5. **代码许可。** 本仓库中**我们自己编写**的部分按 [MIT](LICENSE) 发布。
   反编译得到的参考 Java（`src/java/`）仅用于说明改动，其原始权利归原作者。
6. **无担保。** 按「现状」提供，不附带任何明示或暗示担保。使用本代码导致的
   存档损坏、设备异常、账号风险，由使用者自行承担。
7. **不用于商业用途。** 请勿将本仓库内容用于售卖、付费分发或任何商业目的。

如果你是该启动器外壳的原作者并认为本仓库的某部分不应公开，请提 issue，我们会移除。

## 致谢

- zFitness/nx2arm —— 安卓端运行时的上游项目
- Turnip / Mesa —— 内置 Vulkan 驱动
