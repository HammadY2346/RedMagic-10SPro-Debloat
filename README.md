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
- Ready-made templates/presets for different debloating levels.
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

## How to install the module

1. Confirm that your phone is the **RedMagic 10S Pro (NX789J)** and that root access is working.
2. Download the **flashable module ZIP** provided by the project maintainer or from the project's Releases page.
3. Open your KernelSU-compatible root manager.
4. Open **Modules** and choose **Install from storage** (the wording may differ between manager versions).
5. Select the flashable debloater ZIP and wait for installation to complete.
6. Reboot if the manager asks you to.
7. After reboot, open the installed module's **WebUI** from its module entry in the root manager.

**Important:** Do not install GitHub's automatically generated **Source code** ZIP. That archive is not necessarily a flashable module. The correct module ZIP must contain `module.prop` and `customize.sh` at its top level.

## How to apply a template after installing

1. Open the debloater's **WebUI** from the module entry in your root manager.
2. Find the **Templates** or **Presets** section in the WebUI.
3. Choose the template/preset you want to use. Read its description so you understand which apps or services it selects.
4. Load or select that template using the control shown in the WebUI. Review the resulting selections before continuing.
5. Make any changes you want manually. Do not assume every selected item is safe for every firmware version.
6. Tap **Apply** / **Apply Changes** in the WebUI to save and apply the selected configuration.
7. Reboot if the WebUI or root manager asks you to.
8. After reboot, check that the phone and the features you rely on are working normally.

**Template vs. applying changes:** Choosing a template/preset prepares a selection. Make sure you also use the WebUI's **Apply** / **Apply Changes** action to commit that selection. Simply choosing a template or ticking items may not apply anything.

## After applying a template

Test the functions you use, especially calls, mobile data, Wi-Fi, Bluetooth, notifications, camera, charging, cooling/fan controls, shoulder triggers, Game Space, and your usual apps. If something stops working, reopen the WebUI and restore the affected item if possible. If the phone becomes unstable or cannot boot, use your prepared recovery method or restore your backup.

## Troubleshooting

- **WebUI does not appear:** Confirm that your root manager supports module WebUI and that the module installed successfully. Check the module entry after reboot.
- **Installation is rejected:** Verify the device model and make sure you selected the flashable module ZIP, not the GitHub source archive.
- **A feature stops working:** Reopen the WebUI and restore the affected package/service if possible, then reboot and test again.
- **Reporting a problem:** Include your exact device model, ROM/build number, Android version, module version, the template/preset used, the changes applied, and relevant module logs. Remove personal information before sharing logs.

## Legacy archive warning

`RM10SPro_Debloat_WebUI_v8.2.zip` is an older archive and should not be treated as the current build. Use only a newly packaged and reviewed release for installation.
