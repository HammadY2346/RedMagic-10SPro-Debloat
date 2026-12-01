# Release checklist — v8.2.x

This checklist is for the maintainer. A ZIP upload is the final packaging step, not a substitute for testing.

## Source checks
- [ ] Review the complete catalog and all default preset selections.
- [ ] Run a JavaScript syntax check on webroot/index.html.
- [ ] Run sh -n on customize.sh, service.sh, uninstall.sh, and default_config.sh.
- [ ] Verify all generated config values are valid shell data.
- [ ] Confirm package commands quote package names and never evaluate untrusted shell input.
- [ ] Confirm unsupported device models are rejected before persistent changes are made.

## Safety checks
- [ ] Capture pre-module package enabled/disabled states.
- [ ] Capture native init daemon states before changing them.
- [ ] On uninstall, restore each component to its captured original state.
- [ ] Never blindly enable every catalog package during uninstall.
- [ ] Never blindly disable or stop a component solely because its name appears in the catalog.
- [ ] Keep key provisioning, thermal, charging, fan, Game Space, launcher, telephony, and core system components protected unless individually validated.
- [ ] Remove unmeasured cache-clearing or other performance tweaks.

## Device tests
- [ ] Fresh install on a test NX789J.
- [ ] Open WebUI and confirm all tabs render.
- [ ] Apply each preset and verify live state.
- [ ] Change one package and one daemon, reboot, and verify persistence.
- [ ] Test custom package and custom daemon entries.
- [ ] Uninstall and verify exact original state restoration.
- [ ] Check boot, calls/data/Wi-Fi, camera, charging, cooling/fan, Game Space, PUBG, and Play Integrity/Play Protect behavior.

## ZIP final step
- [ ] Stage module files at archive root.
- [ ] Put UI at webroot/index.html.
- [ ] Preserve executable permissions on shell scripts.
- [ ] Inspect archive listing; no extra enclosing folder.
- [ ] Upload the ZIP to the repository as the release candidate.
- [ ] Attach release notes and state supported firmware clearly.
