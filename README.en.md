# MCD Shell — Minecraft Dungeons Android launcher (modified)

**English** · [中文](README.md)

> **Read these three first (saves us both time)**
>
> 1. **No game, no installable APK here** — this repo is shell source and patch definitions only.
> 2. **Base package and runtime .so are yours to provide** (obtain game files through your own legal means).
> 3. **To add a feature or fix something**: edit `src/smali/`, run `tools/make.sh` — see "Build" below.


This repository contains **only the launcher shell changes** for the Android port of
Minecraft Dungeons (Java / smali / build scripts). It does **not** include or
distribute any game content.

---

## What this is

Minecraft Dungeons on Android is loaded by a community launcher (the "shell"):
it unpacks resources, sets environment variables, starts the Vulkan renderer,
draws on-screen buttons and reads gamepad input. This repository is our set of
modifications to that layer.

Four areas:

| Feature | Summary |
|---|---|
| Per-key hide | Select one key in the layout editor and hide it — only that key disappears; tap again to restore |
| Restore default layout | One tap resets all 12 keys to the built-in default layout (`assets/pad_layout.txt`) |
| Custom Vulkan driver | Settings offers system / built-in / user-imported; import goes through the system file picker (.so or .zip) |
| Follow system language | Panel text follows the system language (zh-CN / zh-TW / English) instead of hard-coded Chinese |


## Repository layout

```
src/smali/    smali actually assembled into the APK (60 files)
src/java/     equivalent decompiled Java for reading only (not built)
lib/          (removed) runtime .so now comes from your base package — see below
assets/       env.txt, mods/*.tsv (patch definitions), pad_layout.txt, overlay, bundled Turnip driver
tools/        make.sh (one-shot build), pack.py (repack + v2 signing), apksign.py, patch_dmplay.py
docs/         BUILD.md, SO_PATCHES.md
legacy/       d1shell: our own Java implementation (historical branch, see its README)
```

### What is and is not included

| Item | Included | Note |
|---|---|---|
| Shell smali / Java | yes | what we changed |
| `lib/*.so` runtime | **no** | **bring your own** (comes with your base package); no runtime .so is included |
| `assets/mods/*.tsv` | yes | patch **definitions** (offsets, registers, instruction pairs); no game code |
| `assets/env.txt`, `pad_layout.txt`, overlay | yes | shell config and resources. **`env.txt` must stay in the package**: without it the game shows many problems (env vars, render mode, font/audio paths) |
| `assets/drivers/Turnip_Gen8_V39/` | yes | open-source driver (Turnip / Mesa, MIT), actually v26.3.0-20261004-A8xx; directory name is legacy |
| `assets/mods/*.patched.bin` | **no** | rewritten game modules; game code |
| `assets/embedded_pack.bundle.zst` | **no** | game assets (GB-scale) |
| `assets/skin/*.png` | **no** | button textures, rights belong to Microsoft / Mojang; bring your own |
| signing keys | **no** | generate your own |

## Base package (bring your own)

This repository contains **no game bytes**: no `assets/mods/*.patched.bin`, no game
assets, no skins. All of that belongs to the game or the upstream runtime and cannot
be redistributed here.

To build you need a **launcher base package that installs and runs**, placed at `base/base.apk`:

- it must contain `assets/mods/main.patched.bin` and `lib/arm64-v8a/libdmplay.so`
  (`tools/make.sh` checks both and aborts otherwise)
- obtain it through your own legitimate means
- `base/` and `keys/` are gitignored

## Where to change what

| Goal | File |
|---|---|
| Default key positions | `assets/pad_layout.txt` (`v1;name,x,y,scale,size;...`) |
| Add / remove keys | `<clinit>` of `src/smali/com/ghjicb/mcd/PadOverlay.smali` (`CTLS` array, 7-tuples) |
| Key textures | `assets/skin/btn_*.png` (bring your own) |
| Hide logic | `src/smali/.../PadHider.smali` |
| Editor buttons and interaction | `src/smali/.../LayoutEditor.smali` |
| Gamepad mapping | `controllerButtonFor` in `src/smali/.../GameActivity.smali` |
| Driver selection / import | `src/smali/.../DriverPicker.smali` |
| Language switching | `src/smali/.../GameLang.smali` + `SettingsPanel.smali` |
| Launch env vars | `assets/env.txt` (`DM_*`) |
| Packing and signing | `tools/pack.py`, `tools/make.sh` |

Then `./tools/make.sh base/base.apk out.apk`. `src/java/` is read-only reference.

## Builder and dedicated build pack (important)

The `lib/*.so` and `assets/mods/*.tsv` here are **not** something a public builder
produces directly.

The builder itself ([zFitness/nx2arm](https://github.com/zFitness/nx2arm)) is only a
framework; each game also needs a **dedicated build pack** — download the Minecraft
Dungeons one from the in-app "community" of the builder app, then use it with this repo.

The builder alone, without the dedicated pack, produces packages that cannot start the game.

## Build

```bash
mkdir -p base keys
cp /path/to/your-base.apk base/base.apk
cp /path/to/your-signing-key.json keys/key.json

./tools/make.sh base/base.apk out.apk
```

`make.sh` does four steps: validate the base → assemble `src/smali` into `classes.dex`
→ `tools/pack.py` swaps in `classes.dex` / `assets/pad_layout.txt` and signs v2 →
`apksigner verify`. All other entries (game modules, .so, assets) are inherited
unchanged, never recompressed.

Equivalent manual steps:

```bash
cd src/smali && smali assemble -o /tmp/classes.dex com && cd ../..
MCD_BASE=base/base.apk MCD_KEY=keys/key.json \
  python3 tools/pack.py /tmp/classes.dex out.apk
```

## Legal

**Not affiliated with Mojang Studios, Microsoft or Xbox Game Studios.**

1. **No game content.** No textures, models, audio, level data, game executables or
   packed game files are included. Those rights belong to Mojang Studios / Microsoft.
2. **Own the game.** This is only a modified shell for a launcher that needs the real
   game. Obtain game files legally yourself; we neither provide nor point to them.
3. **Runtime not distributed.** The Android Switch runtime comes from the independent
   upstream project [zFitness/nx2arm](https://github.com/zFitness/nx2arm) (**GPL-3.0**).
   This repository contains **neither its binary nor its source**; the .so files used
   for building come from the user's own base package. If you modify the runtime, get
   its source upstream and comply with GPL-3.0.
4. **No keys.** No APK signing keys, game decryption keys or credentials are included.
5. **License.** The parts **we wrote** are released under [MIT](LICENSE). The decompiled
   reference Java (`src/java/`) is for explaining changes only; original rights remain
   with the original authors.

## Credits

- zFitness/nx2arm — upstream Android Switch runtime
- Co-author: Bilibili [Minecraft江山](https://b23.tv/IDjQS4f)
- Turnip / Mesa — bundled Vulkan driver
