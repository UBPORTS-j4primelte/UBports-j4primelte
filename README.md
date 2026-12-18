# Ubuntu Touch port for Samsung Galaxy J4+

This repository contains the Halium 9 port build tree for the Samsung Galaxy
J4+ (`j4primelte`). The current device configuration selects the South-East
Asia open device-tree variant from the `rr` kernel source.

## Source repositories

| Component | Repository | Branch |
| --- | --- | --- |
| Port build tree | [UBports-j4primelte](https://github.com/UBPORTS-j4primelte/UBports-j4primelte) | `master` |
| Android device tree reference | [android_device_samsung_j4primelte](https://github.com/UBPORTS-j4primelte/android_device_samsung_j4primelte) | `lineage-18.1-arm64-wip` |
| Kernel | [android_kernel_samsung_j4primelte](https://github.com/UBPORTS-j4primelte/android_kernel_samsung_j4primelte) | `rr` |
| Proprietary vendor reference | [vendor_samsung_j4primelte](https://github.com/UBPORTS-j4primelte/vendor_samsung_j4primelte) | `j4primeltecis-user-9-PPR1.180610.011-J415FNXXU2BSDL-release-keys` |

The build helper downloads the kernel into `workdir/downloads/` when it is
not already present. The Android device and vendor repositories are reference
trees; their files are not copied into this port automatically.

## Build

Run from this directory:

```sh
JOBS=2 ./build.sh -d j4primelte -b /tmp/j4primelte-work -o /tmp/j4primelte-out
```

The temporary build directory is outside this checkout because the legacy
3.18 kernel makefiles split source paths containing spaces. Keeping the
kernel worktree under `/tmp` also avoids that issue when this checkout lives
inside a directory such as `Dự án`.

The port targets an `armhf` Ubuntu Touch root filesystem and an ARM32 kernel.
The kernel uses `j4primelte_caf_defconfig`, then merges the kernel tree's
`arch/arm/configs/halium.config` and builds `zImage-dtb`. The selected J4+
SEA-open device-tree revisions are compiled by the kernel's Samsung MSM8917
DTS Makefile and appended by the kernel build as part of `zImage-dtb`.

Device-specific root filesystem overrides belong under `overlay/system/`.
The overlay is currently a scaffold; add files only after confirming that
the running port requires them.

## Current validation limits

- The kernel configuration and DTB build have not yet been compiled here.
- Boot image header v0 offsets and page size were read from the supplied
  `boot_stock_u2.img`: base `0x80000000`, kernel `0x00008000`, ramdisk
  `0x02000000`, second `0x00f00000`, tags `0x01e00000`, pagesize `2048`.
  The image contains six appended SEA-open DTBs (board-id 8, revisions
  0/1/2/3/4/6); the kernel DTS Makefile already builds and appends those
  variants to `zImage-dtb`. The stock boot header's standalone `dt_size` is 0.
- Boot partition size remains unverified and is intentionally unset.
- The public vendor branch identifies a J415FN firmware build. Confirm that
  its blobs and the selected SEA-open DTS are compatible with the target
  J415GN handset before attempting to boot an image.
- Ubuntu Touch Xenial is end-of-life. The selected Halium 9 rootfs path is
  retained for this legacy port and is not a statement of current support.

Do not flash generated images until the boot image parameters and device
variant have been verified against the handset's stock firmware.
