# RedMagic 10S Pro (NX789J) Interactive WebUI Debloater

A root module for the RedMagic 10S Pro (NX789J) with an interactive WebUI to review and manage selected Android packages, system services, and native init daemons.

> **Status: testing.** This project is intended for the global NX789J firmware. Test carefully and keep a full backup before applying changes.

## Device compatibility

- **Target device:** RedMagic 10S Pro, global model NX789J.
- Root access through a KernelSU-compatible module manager is required.
- Package names and services can vary between firmware versions.
- NX789S/Chinese firmware and other RedMagic models are not confirmed as compatible.

## Features

- Curated package catalog with explanations of what each item does.
- Presets for different debloating levels.
- Browsing tools for additional apps, services, and init daemons.
- WebUI controls for selecting items and applying configuration.
- Persistent configuration across reboots.

## Important safety notes

- Disabling system packages or stopping init daemons can break features, cause instability, or prevent normal boot.
- Make a full backup and keep a working recovery/EDL restore method before testing.
- Be especially careful with Android core components, telephony, setup, launcher, thermal, charging, fan, Game Space, and input components.
- Keep Remote Key Provisioning (`com.android.rkpdapp`) enabled unless you have specifically tested otherwise on your firmware.
- An item appearing in the catalog does not mean it is safe to disable on every ROM.
- This module has not been confirmed safe on every NX789J firmware build. Test changes gradually.

## Installation

1. Confirm that your phone is the **RedMagic 10S Pro (NX789J)** and that root is working.
2. Download the latest installable module ZIP from the repository's **Releases** or the maintainer-provided build.
3. Open your KernelSU-compatible root manager.
4. Go to **Modules** and choose **Install from storage** (wording may vary by manager).
5. Select the downloaded ZIP and wait for installation to finish.
6. Reboot the phone if the manager requests it.
7. Return to the Modules page and open the debloater's **WebUI**.

Do not install a source-code ZIP or a GitHub repository archive unless it has been packaged as a flashable module. The correct module ZIP must have `module.prop` and `customize.sh` at its top level.

## How to use and apply changes

1. Open the module's **WebUI** from your root manager's Modules page.
2. Review the package/service descriptions before changing anything.
3. Choose a preset if you want to start from a predefined configuration, or select individual entries manually.
4. Check the selected items carefully. Disabling an app or stopping a daemon can affect related phone features.
5. Tap the WebUI's **Apply** / **Apply Changes** control to save and apply the selected configuration.
6. Follow any reboot instruction shown by the WebUI or root manager.
7. After reboot, test calls, mobile data, Wi-Fi, Bluetooth, notifications, camera, charging, cooling/fan controls, triggers, Game Space, and your usual apps.

**Important:** Selecting items in the WebUI is not the same as applying them. Use the WebUI's apply control to commit your choices. If a change causes problems, use the module's restore/uninstall option where available, or restore your backup.

## Troubleshooting

- **WebUI does not appear:** Confirm that the installed root manager supports module WebUI and that the module installed successfully. Check the manager's module page after reboot.
- **Installation is rejected:** Verify the device model and ensure you selected the flashable module ZIP, not the source archive.
- **A feature stops working:** Reopen the WebUI and restore the affected package/service if possible. Reboot and test again. If the phone cannot boot normally, use your prepared recovery method.
- **Reporting a problem:** Include your exact device model, ROM/build number, Android version, module version, the changes or preset applied, and relevant module logs. Remove personal information before sharing logs.

## Legacy archive warning

`RM10SPro_Debloat_WebUI_v8.2.zip` is an older archive and should not be treated as the current build. Use only a newly packaged and reviewed release for installation.
