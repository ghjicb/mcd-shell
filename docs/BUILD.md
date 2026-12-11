# 构建说明

## 依赖

- `smali` / `baksmali` 2.5.2（apt 或 jar）
- Python 3.8+
- 一份能直接运行的启动器底包 APK（放 `base/base.apk`，本仓库不提供）
- 你自己的签名密钥（放 `keys/key.json`，字段 n/e/d/cert，均为十进制字符串，cert 为 DER hex）

## 步骤

```bash
# 一键
./tools/make.sh base/base.apk out.apk

# 或分步
cd src/smali && smali assemble -o /tmp/classes.dex com && cd ../..
MCD_BASE=base/base.apk MCD_KEY=keys/key.json python3 tools/pack.py /tmp/classes.dex out.apk

# 验证
apksigner verify --print-certs out.apk
```

`tools/pack.py` 顶部的 `SRC` 是底包路径、`KEY` 是你的签名密钥路径，按需修改。
它按原包条目流式复制（`Stored` 条目保持原字节，不重压缩），再自行构造 v2 签名块。

## 签名

v2 签名块的 `chunked_sha256` 要**按 section 分别**切 1 MB 块
（zip 条目区 / 中央目录 / EOCD 各起一次），把所有字节当一个流切开会算出错误摘要，
表现为 `content doesn't match its signed digest`。

## 自定义驱动

`assets/drivers/` 下放驱动 so，启动器会把它作为 `DM_VK_DRIVER` 传给运行时。
用户导入的驱动落在应用私有目录 `files/drivers/user/libvulkan_freedreno.so`。
