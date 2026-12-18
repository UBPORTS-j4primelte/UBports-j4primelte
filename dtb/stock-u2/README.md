# Stock U2 DTBs — Samsung Galaxy J4+ (j4primelte)

Extracted directly from `boot_stock_u2.img` in the user's local `~/Ảnh động/work/` directory.

These are the six FDT blobs embedded in the boot image's kernel payload (`zImage-dtb`). They are reference binaries; the kernel source already contains matching SEA-open DTS sources and its MSM8917 DTS Makefile lists all six revisions for `CONFIG_MACH_J4PRIMELTE_SEA_OPEN=y`.

| Revision | File | Offset in boot image | Size (bytes) |
|---:|---|---:|---:|
| 00 | `msm8917-sec-j4primelte-sea-open-r00.dtb` | `0x00ad4afe` | 233329 |
| 01 | `msm8917-sec-j4primelte-sea-open-r01.dtb` | `0x00a62734` | 233957 |
| 02 | `msm8917-sec-j4primelte-sea-open-r02.dtb` | `0x00a9b919` | 233957 |
| 03 | `msm8917-sec-j4primelte-sea-open-r03.dtb` | `0x00a272e8` | 242764 |
| 04 | `msm8917-sec-j4primelte-sea-open-r04.dtb` | `0x00b0da6f` | 241937 |
| 06 | `msm8917-sec-j4primelte-sea-open-r06.dtb` | `0x009ec3c8` | 241440 |

## Boot image header v0

- Page size: `2048` (`0x800`)
- Base: `0x80000000`
- Kernel load address: `0x80008000` → kernel offset `0x00008000`
- Ramdisk load address: `0x82000000` → ramdisk offset `0x02000000`
- Second load address: `0x80f00000` → second offset `0x00f00000` (second image size is zero)
- Tags address: `0x81e00000` → tags offset `0x01e00000`
- Header `dt_size`: `0`; the DTBs are appended inside the kernel payload, not stored in a separate boot-image DTB area.

The corresponding `deviceinfo_flash_*` values are recorded in `deviceinfo-j4primelte`. Do not add `deviceinfo_flash_offset_dtb` for this v0 image: there is no separate DTB region described by its header.

## SHA-256

Hashes are recorded below to identify the exact extracted blobs:

a3824cf9e843dd1b020b7334b7de26ba5a95c3032a3f6b7307f1ca4bdb97912f  dtb/stock-u2/msm8917-sec-j4primelte-sea-open-r00.dtb
08ed6c7756e3dc4459a959ca4bc1a2b4e42122e79eb78be3cc3447e12c0bfc8c  dtb/stock-u2/msm8917-sec-j4primelte-sea-open-r01.dtb
a36109d92725386d31e0d574fb21c98ebbb469e249dd1604e73f1b947f4efdec  dtb/stock-u2/msm8917-sec-j4primelte-sea-open-r02.dtb
b844ecec27316c1e5bdf9a888f46c8be727430d5ca6dbaa0ce6f33073086231e  dtb/stock-u2/msm8917-sec-j4primelte-sea-open-r03.dtb
620dbf9e80f19f5c8f4bfb048041482fe326e01104172ac540dc7e305bd58266  dtb/stock-u2/msm8917-sec-j4primelte-sea-open-r04.dtb
58defdf2a478c3adda8dd932aa6a03f387517f749d2bdd884775ca98d2913e8b  dtb/stock-u2/msm8917-sec-j4primelte-sea-open-r06.dtb
