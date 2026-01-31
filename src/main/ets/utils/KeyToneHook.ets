import { KeyToneManager } from '../manager/KeyToneManager';

/**
 * 按键音Hook
 * 提供一个统一的按键音处理函数，可以应用到任何组件的onClick事件
 * 支持传递 ClickEvent 参数，不会丢失事件信息
 *
 * 使用场景：
 * 当你需要为多个组件的onClick事件添加按键音，但不想每个都手动调用KeyToneManager
 *
 * 使用示例：
 * .onClick(withKeyTone((event: ClickEvent) => {
 *   // 你的业务逻辑，可以访问 event 参数
 *   console.log('点击位置:', event.screenX, event.screenY);
 * }))
 */
export function withKeyTone(callback: (event: ClickEvent) => void): (event: ClickEvent) => void {
  return (event: ClickEvent) => {
    // 先播放按键音
    KeyToneManager.getInstance().play();
    // 再执行业务逻辑，传递事件参数
    callback(event);
  };
}

/**
 * 按键音Hook（带条件判断）
 * 提供一个带条件判断的按键音处理函数
 * 支持传递 ClickEvent 参数
 *
 * 使用示例：
 * .onClick(withKeyToneConditional(
 *   () => true, // 条件函数，返回true才播放按键音
 *   (event: ClickEvent) => {
 *     // 你的业务逻辑，可以访问 event 参数
 *     console.log('点击位置:', event.screenX, event.screenY);
 *   }
 * ))
 */
export function withKeyToneConditional(
  shouldPlay: () => boolean,
  callback: (event: ClickEvent) => void
): (event: ClickEvent) => void {
  return (event: ClickEvent) => {
    if (shouldPlay()) {
      KeyToneManager.getInstance().play();
    }
    callback(event);
  };
}

/**
 * 按键音配置接口
 */
export interface KeyToneConfig {
  /** 是否启用按键音 */
  enabled?: boolean;
  /** 是否异步播放 */
  async?: boolean;
  /** 播放前的回调 */
  beforePlay?: (event?: ClickEvent) => void;
  /** 播放后的回调 */
  afterPlay?: (event?: ClickEvent) => void;
  /** 回调函数 */
  callback: (event: ClickEvent) => void;
}

/**
 * 按键音Hook（带配置）
 * 提供一个可配置的按键音处理函数
 * 支持传递 ClickEvent 参数
 *
 * 使用示例：
 * let config: KeyToneConfig = {
 *   enabled: true,
 *   async: false,
 *   beforePlay: (event) => console.log('准备播放按键音'),
 *   afterPlay: (event) => console.log('按键音播放完成'),
 *   callback: (event: ClickEvent) => {
 *     // 你的业务逻辑，可以访问 event 参数
 *     console.log('点击位置:', event.screenX, event.screenY);
 *   }
 * };
 * .onClick(withKeyToneConfig(config))
 */
export function withKeyToneConfig(config: KeyToneConfig): (event: ClickEvent) => void {
  return (event: ClickEvent) => {
    let enabled = config.enabled ?? true;
    let async = config.async ?? false;

    if (!enabled) {
      config.callback(event);
      return;
    }

    if (config.beforePlay) {
      config.beforePlay(event);
    }

    if (async) {
      // 异步播放按键音
      setTimeout(() => {
        KeyToneManager.getInstance().play();
        if (config.afterPlay) {
          config.afterPlay(event);
        }
      }, 0);
      config.callback(event);
    } else {
      // 同步播放按键音
      KeyToneManager.getInstance().play();
      if (config.afterPlay) {
        config.afterPlay(event);
      }
      config.callback(event);
    }
  };
}