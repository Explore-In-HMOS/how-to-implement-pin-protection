# How To Implement PIN Protection

HarmonyOS smart watch codelab for an app lock based on the device PIN: the content screen has a "Lock" switch; when the lock is on and the app goes to the background or becomes inactive, it locks, and the next time it shows an "Unlock" button that opens the system user authentication widget (`userAuth`, PIN, trust level ATL3) with a random 16-byte challenge. A successful result unlocks the content. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page, `AppStorage` and `PersistentStorage` |
| SDK | HarmonyOS 6.1.1(24), target and compatible (`build-profile.json5`); hvigor model 6.1.1 |
| Kits | User Authentication Kit (`userAuth`), Crypto Architecture Kit (`cryptoFramework.createRandom`), ArkUI (`window` stage events) |
| Permissions | `ohos.permission.ACCESS_BIOMETRIC` |
| Third-party packages | None |
| Tested on | Huawei Watch 5 (README) |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | Lock switch, Unlock screen, `pinAvailable()` (`getAvailableStatus` for PIN/ATL3), `tryUnlock()` (`getUserAuthInstance`, `on('result')`, `start()`) |
| `entry/src/main/ets/entryability/EntryAbility.ets` | Sets `lockLocked` on `PAUSED`/`INACTIVE` window stage events when `lockActive`; persists `lockActive` with `PersistentStorage.persistProp` |

## How the lock works

- State lives in two `AppStorage` keys: `lockActive` (the switch, persisted) and `lockLocked` (current state, not persisted).
- The Unlock screen only shows when `lockActive`, `lockLocked` and a device PIN are all true; with no PIN set on the watch the content stays visible.
- The challenge is only random input to the widget; nothing verifies the auth token afterwards. For server-backed protection, verify the token on the server.

## Before it runs

- Set a lock screen PIN on the watch; without it `pinAvailable()` returns false and the lock never shows.

## Build and run

1. Open the repository root in DevEco Studio 6.1 or later (README: 6.1.1.280); the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a physical watch with a PIN set. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
