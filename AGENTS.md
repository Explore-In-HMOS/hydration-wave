# HydrationWave

HarmonyOS smart watch app for tracking water intake. One screen shows a water drop image, a `current / 2000 ml` counter and a celebration text: each tap on the drop adds 250 ml with a counting animation (5 ml every 16 ms) until the 2000 ml goal, then shows "Goal Achieved!". The count lives in page state only: nothing is persisted, and there is no progress ring or history in the code. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, one page |
| SDK | HarmonyOS 5.1.0(18), compatible only (`build-profile.json5` has no `targetSdkVersion`) |
| Kits | ArkUI, Ability Kit, Performance Analysis Kit, Core File Kit (template backup ability) |
| Permissions | None |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/HydrationWave.ets` | The app screen: `onDropTap`, `animateProgress`, goal check |
| `entry/src/main/ets/entryability/EntryAbility.ets` | Template ability; calls `loadContent('pages/Index')` |
| `entry/src/main/ets/entryability/test.ets` | Stray `@Entry` text input demo (`Scene2`), not listed in `main_pages.json` |
| `entry/src/main/resources/base/profile/main_pages.json` | Registers only `pages/HydrationWave` |
| `entry/src/main/resources/base/media/drop.png` | Drop image |

## Before it runs

- `EntryAbility.ets` loads `pages/Index`, which does not exist; the registered page is `pages/HydrationWave`. Change the `loadContent` path (or rename the page and `main_pages.json` together) or the window stays empty.
- `dropScale` is a plain field, not `@State`, so the tap scale effect does not re-render.
- `dailyGoal` (2000) and the 250 ml step are hard-coded in `HydrationWave.ets`.

## Build and run

1. Open the repository root in DevEco Studio 5.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch or the emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Keep the page path in `EntryAbility.loadContent` and `main_pages.json` in sync.
- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
