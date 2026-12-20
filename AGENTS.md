# How To Use Smart Gestures

HarmonyOS smart watch codelab for smart gestures (wrist gestures that move focus and click without touching the screen). The single page activates the focus controller on appear, shows two buttons (`<` and `>`) with the left one focused by default, and logs "Left" or "Right" when a button is clicked, by touch or by gesture. Focus is deactivated again when the page goes away. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page |
| SDK | HarmonyOS 6.1.1(24), target and compatible (`build-profile.json5`) |
| Kits | ArkUI (`UIContext.getFocusController()`); no `@kit.*` imports in the page |
| Permissions | None |
| Third-party packages | None |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | `getFocusController().activate(true, false)` in `aboutToAppear`, `activate(false)` in `aboutToDisappear`; two buttons, left one `defaultFocus(true)` |
| `entry/src/main/module.json5` | Module config, wearable only |
| `screenshots/1.png` | README preview |

## How focus works here

- `activate(true, false)` turns on the focus-active state (visible focus frame) so gestures can move it; keep the matching `activate(false)` on exit.
- Gesture navigation only reaches focusable components; give new controls `focusable(true)` where needed and set one `defaultFocus`.
- Clicks only log to the console; there is no on-screen feedback.
- The gesture itself must be enabled in the watch's system settings; the app does not configure it.

## Build and run

1. Open the repository root in DevEco Studio 6.1 or later (README: 6.1.1.280).
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default`.
4. Run on a watch (gestures need real hardware). Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) 2026 Explore-In-HMOS`.
