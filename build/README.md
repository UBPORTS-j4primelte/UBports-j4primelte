# build_xenial — Ubuntu Touch 16.04 (xenial) fork

This directory is a fork of `../build` (halium-generic-adaptation-build-tools)
that downloads and builds Ubuntu Touch **16.04 (xenial)** images by default.
The device definition is still `../deviceinfo`; only the release selection and
xenial-specific handling differ.

## What changed compared to `../build`

- `prepare-fake-ota.sh` defaults to `xenial` and has a xenial case:
  - `arm64`: `ubuntu-touch-hybris-xenial-arm64-rootfs.tar.gz` from
    `ci.ubports.com/job/xenial-hybris-rootfs-arm64/lastSuccessfulBuild/artifact/out/`
    and channel `16.04/arm64/android9/stable`.
  - `armhf`: `ubports-touch.rootfs-xenial-armhf.tar.gz` from
    `ci.ubports.com/job/xenial-rootfs-armhf/lastSuccessfulBuild/artifact/out/`
    and channel `16.04/armhf/android9/devel`.
  - `ROOTFS_URL` / `OTA_CHANNEL` still override either URL/channel.
- `build.sh` and `build-tarball-mainline.sh` default to `xenial`.
- Because 16.04 predates usrmerge (`/lib` is a real directory, not a symlink
  to `/usr/lib`), `build.sh` builds the device tarball in `normal` mode and
  skips the `_usrmerge` alias. Focal and newer still use `usrmerge`.
- `UBUNTU_TOUCH_RELEASE` overrides the default in all scripts, e.g.
  `UBUNTU_TOUCH_RELEASE=focal ./build_xenial/prepare-fake-ota.sh ...`.

The same xenial support was also added to `../build` (without changing its
default release), so either tree can produce a xenial rootfs.

## Usage (from the repository root)

```bash
# Kernel, boot/recovery and device tarball (writes out_xenial/ and images_xenial/)
./build_xenial.sh

# Download the xenial rootfs + Halium GSI and assemble a fake OTA
./build_xenial/prepare-fake-ota.sh out_xenial/device_gta7litewifi.tar.xz ota_xenial

# Build the flashable sparse system image (requires root for loop mounts)
./build_xenial/system-image-from-ota.sh ota_xenial/ubuntu_command images_xenial
```

`build_xenial.sh` shares the `workdir/` download cache with `build.sh`, but
writes its outputs to `out_xenial/` and `images_xenial/` so focal artifacts in
`out/` and `images/` are not overwritten.

## Notes and caveats

- Ubuntu Touch 16.04 is end-of-life. The arm64 xenial rootfs is the last
  successful CI build of the legacy hybris rootfs job (the newer
  `xenial-rootfs-arm64` job no longer exists); the armhf job is still served.
- The xenial rootfs was built for the older Halium/hybris stack. This port's
  `../deviceinfo` targets Halium 12; a xenial rootfs is not expected to boot
  unchanged with the Halium 12 system image. Treat this fork as a download /
  build path for xenial, not as a verified boot combination.
- The generated `images_xenial/system.img` is an Android sparse image; see the
  root `README.md` flash guide for the `simg2img`/size checks before writing it.
