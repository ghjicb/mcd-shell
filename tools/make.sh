#!/usr/bin/env bash
# 一键构建：从底包出可安装 APK
# 用法: ./tools/make.sh <底包.apk> [输出.apk]
set -euo pipefail
cd "$(dirname "$0")/.."

BASE="${1:-}"
OUT="${2:-out.apk}"

if [ -z "$BASE" ] || [ ! -f "$BASE" ]; then
  cat <<'TXT'
用法: ./tools/make.sh <底包.apk> [输出.apk]

底包必须包含:
  assets/mods/main.patched.bin        游戏主模块的改写产物（游戏代码，本仓库不提供）
  assets/embedded_pack.bundle.zst     游戏本体资源（可选，底包有则原样继承）
  lib/arm64-v8a/libdmplay.so          运行时（来自底包；本仓库不分发）

请通过你自己的合法途径取得底包，放到 base/base.apk。
TXT
  exit 2
fi

TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT

echo "[1/4] 校验底包"
unzip -l "$BASE" > "$TMP/list.txt" || { echo "无法读取底包 $BASE" >&2; exit 1; }
for need in 'assets/mods/main.patched.bin' 'lib/arm64-v8a/libdmplay.so'; do
  grep -q -- "$need" "$TMP/list.txt" || { echo "底包缺少 $need" >&2; exit 1; }
done

echo "[2/4] 汇编 smali"
command -v smali >/dev/null || { echo "缺少 smali（apt install smali 或用 smali.jar）" >&2; exit 1; }
( cd src/smali && smali assemble -o "$TMP/classes.dex" com )

echo "[3/4] 重打包 + v2 签名"
[ -f keys/key.json ] || { echo "缺少 keys/key.json（你自己的签名密钥）" >&2; exit 1; }
MCD_BASE="$BASE" MCD_KEY="${MCD_KEY:-keys/key.json}" python3 tools/pack.py "$TMP/classes.dex" "$OUT"

echo "[4/4] 校验签名"
command -v apksigner >/dev/null && apksigner verify --print-certs "$OUT" | head -5 || echo "（跳过验签）"
echo "完成: $OUT"
