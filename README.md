# RedMagic 10S Pro (NX789J) Interactive WebUI Debloater

KernelSU module with an interactive WebUI for reviewing and managing curated RedMagic/Android packages, Android services, and native init daemons.

> **Status: testing / not yet release-ready.** Do not install on a daily-use device until the ZIP layout, shell behavior, package list, and uninstall restoration have been validated on the exact ROM/build.

## Device and compatibility

- Target: RedMagic 10S Pro, global model NX789J.
- Android/RedMagic OS builds may differ in package names and service availability.
- Compatibility with NX789S/Chinese firmware or other RedMagic models is not guaranteed.
- Root access is required (KernelSU-compatible module environment).

## Features

- Curated package catalog with explanations for disabling and keeping each item.
- Built-in presets/templates (Default, Max RAM, Light Safe, Stock All).
- All Apps & Services browser for additional package/service inspection.
- Persistent configuration managed through the WebUI.
- Native init daemon controls.

Templates are presets within one module, not separate module builds. Review the catalog and preset behavior before each release.

## Important safety notes

- Disabling system packages or stopping init daemons can break device features, cause instability, or prevent normal boot.
- Keep a working recovery/EDL path and a full backup before testing.
- Do not disable core Android, telephony, setup, launcher, thermal, charging, fan, Game Space, or input components unless their behavior is understood and tested.
- Keep Remote Key Provisioning (com.android.rkpdapp) enabled unless a specific ROM-level test proves it is safe to disable. Disabling it may affect key provisioning or attestation-related functionality.
- Package and daemon names must be verified on the target ROM; catalog presence is not proof of safety.
- Uninstall behavior and original-state restoration must be tested before public release.

## Repository layout

The installable ZIP must contain module files at its root, including:

```text
module.prop
customize.sh
service.sh
uninstall.sh
default_config.sh
webroot/
  index.html
```

The review copy of index.html may be stored at repository root for convenient editing, but the final module archive must place it at webroot/index.html. Do not ZIP the repository in a way that adds an extra enclosing folder or puts the WebUI in the wrong location.

> **Legacy archive warning:** `RM10SPro_Debloat_WebUI_v8.2.zip` is an older archive and does not contain the current v8.2.1 source fixes. Do not install or redistribute it as the current build. Replace it only after the final ZIP has been assembled and inspected.

## Build / package the ZIP

1. Start from the reviewed module source files.
2. Create a staging folder with the exact layout shown above.
3. Put the reviewed WebUI file at webroot/index.html.
4. Keep executable permissions on customize.sh, service.sh, and uninstall.sh.
5. ZIP the contents of the staging folder, not the staging folder itself.
6. Inspect the archive listing and confirm module.prop is at the ZIP root and webroot/index.html exists.
7. Upload the ZIP as the final release candidate artifact only after the checks below pass.

## Validation before release

- [ ] JavaScript parses without syntax errors.
- [ ] Shell scripts pass sh -n on a compatible shell.
- [ ] ZIP has the correct root layout and executable script permissions.
- [ ] Device guard prevents accidental installation on unsupported models.
- [ ] Every curated package and daemon is verified against the target firmware.
- [ ] Presets apply the intended package/daemon states.
- [ ] Reboot persistence is verified.
- [ ] Uninstall restores pre-install package and daemon states rather than blindly enabling everything.
- [ ] Tested on a spare/test device and on the exact supported firmware.
- [ ] Logs are checked after install, preset application, reboot, and uninstall.

## Reporting issues

Include the exact device model, ROM/build number, Android version, module version, selected preset, and /data/local/tmp/rm10spro_debloat.log. Remove personal data before sharing logs.
