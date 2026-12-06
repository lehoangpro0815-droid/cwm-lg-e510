# CWM 5.0.2.8 for LG Optimus Hub (E510)

Builds ClockworkMod Recovery 5.0.2.8 from the CyanogenMod 7.2
(`gb-release-7.2`) source tree for the LG Optimus Hub E510 (`univa`/`e510`,
MSM7x27, Linux 2.6 kernel).

## Build

GitHub Actions runs `.github/workflows/build-cwm-e510.yml`.

- Source: `CyanogenMod/android` branch `gb-release-7.2`
- Device tree: `CyanogenMod/android_device_lge_e510` branch `gb-release-7.2`
- Recovery source: `CyanogenMod/android_bootable_recovery` branch `gb-release-7.2`
- Kernel: prebuilt 2.6 `zImage` from the device tree
- Build container: Ubuntu 12.04 with OpenJDK 6 and GCC 4.4

The workflow prunes two manifest projects whose `gb-release-7.2` branches no
longer exist (`external/svox`, `hardware/ti/wpan`); neither is needed for
recovery.

## Output

Download the `cwm-5.0.2.8-e510` artifact from the workflow run. It contains:

- `recovery.img` (about 5 MB)
- `recovery.img.sha256`

Flashing replaces the stock recovery. The bootloader must already be unlocked
or the device must support flashing a recovery image through the stock LG
recovery/ROM Manager. Verify the SHA-256 before flashing.

## Manual reproduction

```bash
repo init --depth=1 -u https://github.com/CyanogenMod/android.git -b gb-release-7.2
repo sync -c -j4 --force-sync
git clone --depth=1 -b gb-release-7.2 \
  https://github.com/CyanogenMod/android_device_lge_e510.git device/lge/e510
# run scripts/build-in-container.sh inside ubuntu:12.04
```
