# OnePlus Nord 2T 5G (karen) Device Tree

Device tree for the OnePlus Nord 2T 5G (codename: `karen`) targeting
LineageOS 23.2 (Android 16). The tree is a thin device-specific layer on
top of `device/oplus/mt6893-common`, following the same structure as the
sister `denniz` (Nord 2) tree.

## Device specifications

| Property | Value |
|----------|-------|
| Codename | `karen` (OP557AL1) |
| Variants | CPH2399 (global/EEA, prjname 20831), CPH2401 (India, prjname 20827) |
| SoC | MediaTek MT6893 (Dimensity 1300, 6 nm) |
| CPU | 1× Cortex-A78 @3.0 GHz + 3× Cortex-A78 @2.6 GHz + 4× Cortex-A55 @2.0 GHz |
| GPU | Mali-G77 MC9 |
| Memory | 8 GB / 12 GB LPDDR4X |
| Storage | 128 GB / 256 GB UFS 3.1 |
| Shipped OS | Android 12 (API 31, OxygenOS 12.1); stock updates to Android 13 |
| Battery | 4500 mAh, 80 W charging |
| Display | 6.43" AMOLED, 1080×2400, 90 Hz, HDR10+ |
| Rear camera | 50 MP (IMX766, OIS) + 8 MP (IMX355 ultrawide) + 2 MP (GC02M1B mono) |
| Front camera | 32 MP (IMX615) |
| Fingerprint | Under-display optical (UDFPS) |
| Alert slider | 3-position hardware slider |

## Source dependencies

The device tree is meant to be used with `lineage.dependencies`
(roomservice picks these up automatically with `breakfast karen`):

| Repository | Path | Branch |
|------------|------|--------|
| `mt6893-development/android_device_oplus_mt6893-common` | `device/oplus/mt6893-common` | `lineage-22.2` ⚠ |
| `mt6893-development/android_kernel_oplus_mt6893` | `kernel/oplus/mt6893` | `lineage-23.2` |
| `mt6893-development/proprietary_vendor_oplus_mt6893-common` | `vendor/oplus/mt6893-common` | `lineage-22.2` ⚠ |
| `LineageOS/android_hardware_mediatek` | `hardware/mediatek` | `lineage-23.2` |
| `LineageOS/android_device_mediatek_sepolicy_vndr` | `device/mediatek/sepolicy_vndr` | `lineage-23.2` |

> ⚠ **Upstream gap:** `mt6893-common` (device and vendor) has no
> `lineage-23.2` branch at time of writing; the latest available is
> `lineage-22.2`. This tree is adapted to build against the 22.2 common
> tree on LineageOS 23.2, but the common tree itself still needs a proper
> 23.2 rebase upstream (kernel clang pin, removed HIDL utility packages,
> sepolicy neverallows). Expect to fix build errors inside
> `device/oplus/mt6893-common` until that rebase exists.

`hardware/oplus` and `packages/apps/PocketMode` come from the LineageOS
manifest.

### karen vendor blobs

There is no hosted `vendor/oneplus/karen` repository. Generate it from
stock firmware (Android 13, `CPH2401_11_C.26` or newer) before building:

```bash
source build/envsetup.sh
breakfast karen
cd device/oneplus/karen
./extract-files.sh <path-to-stock-dump-or-device>
```

`proprietary-files.txt` is pinned by SHA1 against that stock build;
entries already provided by `vendor/oplus/mt6893-common` are omitted.
Use `--kang` when extracting from a different firmware revision.

## Building

```bash
repo init -u https://github.com/LineageOS/android.git -b lineage-23.2
repo sync
source build/envsetup.sh
breakfast karen   # pulls lineage.dependencies via roomservice
# generate vendor/oneplus/karen as described above
brunch karen
```

Output images land in `out/target/product/karen/`.

A GitHub Actions workflow (`.github/workflows/build-karen.yml`) builds on
a **self-hosted** runner (labels `self-hosted, linux, x64,
lineageos-build`); it needs `vendor/oneplus/karen` to already exist in the
source tree (it cannot be extracted in CI) and will fail with instructions
if it is missing.

## Implementation notes

- **BoardConfig** includes `BoardConfigCommon.mk` and only overrides
  karen-specific values (boot/DTBO sizes, super partition sizes from
  stock `lpdump`, CPU variants, recovery-as-boot, kernel config/clang).
- **Kernel** is the upstream 4.19 `kernel/oplus/mt6893`
  (`mt6893_defconfig`, clang from the LineageOS 23.2 default toolchain).
  `BOARD_PREBUILT_DTBOIMAGE` is the DTBO from stock firmware (10 entries,
  karen hardware revisions).
- **Fingerprint**: common tree's HIDL `@2.3` wrapper
  (`android.hardware.biometrics.fingerprint@2.3-service.mt6893`) around
  the stock OPlus fingerprint service from mt6893-common vendor blobs;
  the framework HIDL→AIDL adapter is still present in Android 16.
- **Lights**: stock AIDL service
  (`android.hardware.lights-service.mediatek`) pulled as a blob
  (the framework only supports AIDL lights since Android 12).
- **Touch gestures**: source-built AIDL service
  (`vendor.lineage.touch-service.karen`) writing `/proc/touchpanel/*`.
- **Alert slider**: source daemon (system_ext) using the common tree's
  SELinux policy.
- **Variants**: `libinit` selects CPH2399/CPH2401 model, product name and
  stock fingerprint by `ro.boot.prjname` (20831/20827).
- **OTA**: regular A/B OTA with dynamic partitions. Stock uses virtual
  A/B compression, but the 4.19 kernel config has no dm-snapshot, so
  virtual A/B is not enabled.
- **Pocket mode**: provided by LineageOS `packages/apps/PocketMode`
  (inherited via mt6893-common), not a device-local app.

## Known limitations

- Widevine level depends on the stock vendor blobs extracted.
- The `lineage-22.2` mt6893-common fallback (see above) is the main
  blocker for a clean 23.2 build; it needs an upstream rebase.

## License

```
Copyright (C) 2024-2026 The LineageOS Project

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
```
