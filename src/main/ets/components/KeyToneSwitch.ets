import { KeyToneManager } from '../manager/KeyToneManager';

/**
 * 按键音开关组件
 * 
 * @component
 * @description 提供 Toggle 开关 UI，用于控制按键音的开启/关闭
 * 
 * @example
 * @Entry
 * @Component
 * struct SettingsPage {
 *   build() {
 *     Column() {
 *       KeyToneSwitch()
 *     }
 *   }
 * }
 * 
 * @features
 * - 自动同步 AppStorage 状态
 * - 自动更新 KeyToneManager
 * - 使用 V2 状态管理
 * 
 * @since 1.0.0
 */
@ComponentV2
export struct KeyToneSwitch {
  // 使用 @Consumer 从 AppStorage 中读取 'KeyToneEnabled'
  @Consumer('KeyToneEnabled') keyToneEnabled: boolean = true;

  build() {
    Row() {
      Text('按键音')
        .fontSize(16)
        .fontColor('#182431')
        .fontWeight(FontWeight.Medium)

      Blank()

      Toggle({ type: ToggleType.Switch, isOn: this.keyToneEnabled })
        .onChange((isOn: boolean) => {
          // 更新 AppStorage 中的状态
          AppStorage.setOrCreate('KeyToneEnabled', isOn);
          // 确保 Manager 内部逻辑也能感知（虽然 Manager 也是读 AppStorage）
          KeyToneManager.getInstance().setEnabled(isOn);
        })
    }
    .width('100%')
    .height(56)
    .padding({ left: 12, right: 12 })
    .backgroundColor(Color.White)
    .borderRadius(16)
    .alignItems(VerticalAlign.Center)
  }
}