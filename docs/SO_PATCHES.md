# libdmplay.so 的本地二进制补丁

本仓库 `lib/arm64-v8a/libdmplay.so` 不是上游原版，含 4 处本地补丁，全部为
Mali GPU（天玑 / 麒麟）方向。上游原版可从
[zFitness/nx2androidX](https://github.com/zFitness/nx2androidX) 编译得到。

| 版本 | md5 | 大小 |
|---|---|---|
| 上游原版 | `996a7d4c780329d43717b9657916504a` | 2,651,456 |
| 本仓库补丁版 | `68080a6c886b7e847e59cde483c35e09` | 2,651,456 |

`.text` 段映射：文件偏移 `0xd0b40` ↔ 虚拟地址 `0xd4b40`（相差 `0x4000`）。

## 四处补丁

| 文件偏移 | 虚拟地址 | 长度 | 作用 |
|---|---|---|---|
| `0x18ef58` | `0x192f58` | 52 B | ahb buffer 取 fd：原为逐个 `close(fd)`，改为调用新增的 `injectfd` 选一个可用 fd |
| `0x198e70` | `0x19ce70` | 4 B | cache 维护入口：原 `cbz` 判空，改为跳转到 `dc_civac` 辅助函数 |
| `0x20a160` | `0x20e160` | 424 B | 新增 `injectfd`：在同一个 buffer 的多个 fd 里挑一个能 `mmap` 的 |
| `0x20a320` | `0x20e320` | 80 B | 新增 `dc_civac`：按 64 字节对齐对区间做 `DC CIVAC`，让 CPU 写的数据对 GPU 可见 |

## 为什么要这些

- **多份 fd**：Mali 驱动下同一个图形 buffer 会同时存在多个 fd，原实现只取一个并关掉其余，
  导致后续 `mmap` 失败、部分数据读不到。
- **缓存维护**：CPU 写过的内存，在 Mali 上必须做 `DC CIVAC`（clean + invalidate）才对 GPU 可见；
  原实现依赖的是 Adreno / 高通路径上的行为，Mali 上缺这一步会出现部分顶点或纹理不更新。

## 复现

```bash
python3 tools/patch_dmplay.py 原版-libdmplay.so 输出.so
# 输出 md5 应等于 68080a6c886b7e847e59cde483c35e09
```

脚本会先校验输入 md5 是不是上游原版，不匹配直接拒绝，避免在错误的基线上打补丁。

## 当前状态（重要）

这四处补丁**不足以让 Mali 设备完整运行**。实测 Mali 上仍存在角色只渲染一条腿的
问题，根因尚未定位到具体一层（可能是拾取 fd 的时机、缓存维护范围，或 Mali 对
某些格式的支持差异）。请勿把它当作"已支持 Mali"的结论。

补丁保留在仓库里，是因为它们是可复现的最小改动集，便于后来者在此基础上继续查。
