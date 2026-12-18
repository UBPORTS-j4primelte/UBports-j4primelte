# Device root filesystem overlay

Place device-specific root filesystem files under `overlay/system/` using
their final paths. For example, a file installed at `/etc/example.conf` goes
in `overlay/system/etc/example.conf`.

The build copies the contents of `overlay/system/` into the generated system
tree. Keep Android init files and vendor-specific configuration here only
when the device requires an override; prefer the upstream Halium overlay and
the kernel's existing device configuration for everything else.

This directory is intentionally a scaffold until the required J4+ runtime
overrides have been confirmed on a booting image.
