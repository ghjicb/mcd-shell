#!/usr/bin/env python3
"""把本地对 libdmplay.so 的补丁应用到上游原版 so。

原版: zFitness/nx2androidX 编出的 libdmplay.so
      md5 996a7d4c780329d43717b9657916504a  (2,651,456 字节)
产物: md5 68080a6c886b7e847e59cde483c35e09

用法: python3 tools/patch_dmplay.py <原版.so> <输出.so>
"""
import hashlib, sys

ORIG_MD5 = "996a7d4c780329d43717b9657916504a"
PATCHED_MD5 = "68080a6c886b7e847e59cde483c35e09"

# (文件偏移, 对应虚拟地址, 新字节)
PATCHES = [
    (0x18ef58, 0x192f58, "abfdff54e0230091e103132a7fec01941f0400b100fdff5428008052880200b9060000141f2003d51f2003d51f2003d51f2003d5"),
    (0x198e70, 0x19ce70, "36c50114"),
    (0x20a160, 0x20e160, "fd7bbda9f35301a9f51300f9f61700f9fd030091f303012af40300aa7f060071400800540009001001008052efa40194e006003415008052bf02136b4a050054000080d2010082d26200805223008052845a75b8050080d296a401941f0400b1a1000054805a75b832a40194b5060011f2ffff17e007baa9e20f01a9e41702a9e61f03a9e82300f960060010e103132ae203152aaf1bfc97e00740a9e20f41a9e41742a9e61f43a9e82340f9ff830191010082d283a4019416008052df02136bea000054df02156b60000054805a76b818a40194d6060011f9ffff17805a75b814000014e007baa9e20f01a940040010e103132a971bfc97e20f41a9e00740a9ff830191000080120a00001435008052bf02136baa000054805a75b805a40194b5060011fbffff17800240b901000014f35341a9f51340f9f61740f9fd7bc3a8c0035fd62f7379732f636c6173732f6b67736c007069636b5f66643a20666420636f756e742025642c2063686f736520256400007069636b5f66643a20666420636f756e742025642c206e6f6e65206d61707065642c20706f6f6c65642066616c6c6261636b0000"),
    (0x20a320, 0x20e320, "010100b402e47a920300018b5f0003eb82000054227e0bd542000191fcffff179f3b03d5c0035fd6e90300aa680240f9e21340f9e31740f90001028be10303aaf0ffff97e00309aaf659c7b4c23afe17"),
]

NOTE = {
    0x192f58: "ahb buffer 取 fd：原为逐个 close(fd)，改为调用 injectfd 选一个可用 fd",
    0x19ce70: "cache 维护入口：原 cbz 判空，改为跳转到 dc_civac 辅助函数",
    0x20e160: "新增 injectfd：多 fd 中挑一个能 mmap 的（Mali 同一 buffer 可能有多个 fd）",
    0x20e320: "新增 dc_civac：按 64 字节对齐对区间做 DC CIVAC（CPU 写后对 GPU 可见）",
}

def main():
    if len(sys.argv) < 3:
        print(__doc__); return 2
    src, dst = sys.argv[1], sys.argv[2]
    data = bytearray(open(src, "rb").read())
    got = hashlib.md5(data).hexdigest()
    if got != ORIG_MD5:
        print(f"输入不是上游原版: md5 {got} != {ORIG_MD5}", file=sys.stderr)
        return 1
    for off, va, hexs in PATCHES:
        b = bytes.fromhex(hexs)
        data[off:off+len(b)] = b
        print(f"patch 0x{off:x} (VA 0x{va:x}) {len(b)} B  {NOTE.get(va,'')}")
    open(dst, "wb").write(data)
    out = hashlib.md5(data).hexdigest()
    print("输出 md5:", out, "OK" if out == PATCHED_MD5 else "MISMATCH")
    return 0 if out == PATCHED_MD5 else 3

if __name__ == "__main__":
    sys.exit(main())
