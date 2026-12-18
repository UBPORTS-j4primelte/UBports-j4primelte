# Port build helpers

These scripts are called by `../build.sh` and use the device settings from
`../deviceinfo-j4primelte`.

- `build.sh` downloads the required tools and kernel source, builds the kernel
  and boot image, then creates the device tarball.
- `build-kernel.sh` configures and compiles the kernel. For this port it uses
  the ARM32 `j4primelte_caf_defconfig`, merges the kernel's `halium.config`
  fragment, and produces `zImage-dtb`.
- `make-bootimage.sh` packages the kernel and Halium ramdisk.
- `build-tarball-mainline.sh` copies the contents of `../overlay/system/`
  into the root filesystem before creating the device tarball.
- `setup_repositories.sh` downloads the kernel toolchain, build tools and
  source repositories into the selected work directory.

Run the build from the repository root. See `../README.md` for the J4+
configuration, build command and the hardware details that still need to be
verified before flashing.
