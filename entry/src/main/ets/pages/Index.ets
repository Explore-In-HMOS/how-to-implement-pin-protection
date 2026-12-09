import { userAuth } from '@kit.UserAuthenticationKit';
import { cryptoFramework } from '@kit.CryptoArchitectureKit';

@Entry
@Component
struct Index {
  @StorageLink('lockActive') private lockActive: boolean = false;
  @StorageLink('lockLocked') private lockLocked: boolean = this.lockActive;

  build() {
    Column() {
      if (this.lockActive && this.lockLocked && this.pinAvailable()) {
        Column() {
          Button('Unlock')
            .onClick(() => {
              this.tryUnlock()
            })
        }
        .size({ width: '100%', height: '100%' })
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
      } else {
        Column() {
          Text('App Content')

          Row() {
            Text('Lock:')
            Toggle({ type: ToggleType.Switch, isOn: this.lockActive!! })
              .onChange((isOn: boolean) => {
                AppStorage.set('lockActive', isOn)
              })
          }
        }
        .size({ width: '100%', height: '100%' })
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
      }
    }.size({ width: '100%', height: '100%' })
  }

  pinAvailable() {
    try {
      // check if PIN is available
      userAuth.getAvailableStatus(
        userAuth.UserAuthType.PIN,
        userAuth.AuthTrustLevel.ATL3
      );
    } catch (e) {
      console.error(`No PIN: ${JSON.stringify(e)}`)
      return false
    }

    return true
  }

  tryUnlock() {
    try {
      const rand = cryptoFramework.createRandom();
      const randData: Uint8Array = rand.generateRandomSync(16)?.data;

      const authParam: userAuth.AuthParam = {
        challenge: randData,
        authType: [
          userAuth.UserAuthType.PIN
        ],
        authTrustLevel: userAuth.AuthTrustLevel.ATL3
      };

      let widgetParam: userAuth.WidgetParam = {
        title: 'Lock 🔒'
      };

      let authInstance = userAuth.getUserAuthInstance(authParam, widgetParam);

      authInstance.on('result', {
        onResult(result: userAuth.UserAuthResult) {
          if (result.result === userAuth.UserAuthResultCode.SUCCESS) {
            AppStorage.set('lockLocked', false)
          } else { // Failure or user cancellation
            console.warn(`[Lock] Authentication failed, error code: ${result.result}`);
          }
        }
      });

      authInstance.start();
    } catch (err) {
      console.error(`[Lock] Failed to start authentication. Code: ${err.code}, message: ${err.message}`);
    }
  }
}