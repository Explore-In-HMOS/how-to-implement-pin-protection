> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/how-to-implement-pin-protection/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How To Implement PIN Protection

This app shows how to implement PIN protection.

# Preview

<div>
  <img src="screenshots/1.png" width="25%">
  <img src="screenshots/2.png" width="25%">
</div>

# Use Cases

- Protect app content with device PIN.
- Automatically lock when app is closed or moved to background.

# Technology

## Stack

- **Languages**: ArkTS, ArkUI
- **Frameworks**: HarmonyOS SDK 6.1.1(24)
- **Tools**: DevEco Studio Version 6.1.1.280
- **Libraries**:
    - `@kit.UserAuthenticationKit`
    - `@kit.CryptoArchitectureKit`

## Required Permissions

- `ohos.permission.ACCESS_BIOMETRIC`
  > To use device PIN

# Directory Structure

```
entry/src/main/ets/
├───entryability
│       EntryAbility.ets
├───entrybackupability
│       EntryBackupAbility.ets
└───pages
        Index.ets
```

# Constraints and Restrictions

## Supported Device

* Huawei Watch 5

# License

**How To Implement PIN Protection** is distributed under the terms of the MIT License.
See the [LICENSE](./LICENSE) for more information.
