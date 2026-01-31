/**
 * KeyTone - HarmonyOS 按键音管理库
 * 
 * @module keytone
 * @description 提供按键音播放、状态管理和 UI 组件
 * @version 1.0.0
 * @author 万少
 * 
 * @example
 * // 初始化
 * KeyToneManager.getInstance().init(context);
 * 
 * // 使用 Hook
 * Button('点击').onClick(withKeyTone(() => {}));
 * 
 * // 使用组件
 * ToneButton({ text: '1' }).onClick(withKeyTone(() => {}));
 * 
 * // 使用开关
 * KeyToneSwitch()
 * 
 * @exports
 * - KeyToneManager: 按键音管理器
 * - ToneButton: 带按键音的按钮组件
 * - KeyToneSwitch: 按键音开关组件
 * - withKeyTone: 按键音 Hook
 * - withKeyToneConditional: 带条件判断的按键音 Hook
 * - withKeyToneConfig: 可配置的按键音 Hook
 */

export { KeyToneSwitch } from './src/main/ets/components/KeyToneSwitch';
export { ToneButton } from './src/main/ets/components/ToneButton';
export { KeyToneManager } from './src/main/ets/manager/KeyToneManager';
export { withKeyTone, withKeyToneConditional, withKeyToneConfig, KeyToneConfig } from './src/main/ets/utils/KeyToneHook';