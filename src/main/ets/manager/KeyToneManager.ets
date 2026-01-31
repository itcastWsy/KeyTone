import { common } from '@kit.AbilityKit';
import { media } from '@kit.MediaKit';
import { BusinessError } from '@kit.BasicServicesKit';

/**
 * 按键音管理器（单例模式）
 * 
 * @class
 * @description 负责音频资源的加载、播放管理及状态持久化
 * 
 * @features
 * - 单例模式，全局唯一实例
 * - 使用 AVPlayer 播放音频
 * - 支持防抖机制，防止快速点击导致音频重叠
 * - 状态持久化，保存用户设置
 * - 自动资源预加载
 * 
 * @example
 * // 初始化
 * let context = getContext(this) as common.UIAbilityContext;
 * KeyToneManager.getInstance().init(context);
 * 
 * // 播放按键音
 * KeyToneManager.getInstance().play();
 * 
 * // 获取/设置状态
 * let enabled = KeyToneManager.getInstance().isEnabled();
 * KeyToneManager.getInstance().setEnabled(false);
 * 
 * // 释放资源
 * KeyToneManager.getInstance().release();
 * 
 * @since 1.0.0
 */
export class KeyToneManager {
  private static instance: KeyToneManager;
  private avPlayer: media.AVPlayer | undefined;
  private context: common.UIAbilityContext | undefined;
  private isPlayerPrepared: boolean = false;
  private isPlaying: boolean = false; // 播放锁，防止重复播放

  private constructor() {
    // 初始化持久化配置，默认为开启
    PersistentStorage.persistProp('KeyToneEnabled', true);
  }

  public static getInstance(): KeyToneManager {
    if (!KeyToneManager.instance) {
      KeyToneManager.instance = new KeyToneManager();
    }
    return KeyToneManager.instance;
  }

  /**
   * 初始化管理器，预加载音频资源
   * @param context UIAbilityContext
   */
  async init(context: common.UIAbilityContext) {
    this.context = context;
    if (!this.avPlayer) {
      try {
        this.avPlayer = await media.createAVPlayer();
        this.setupAVPlayer();
        await this.loadResource();
      } catch (error) {
        console.error(`KeyToneManager init failed: ${JSON.stringify(error)}`);
      }
    }
  }

  /**
   * 播放按键音
   * 包含防抖机制，防止快速连续点击导致音频重叠
   */
  play() {
    const isEnabled = AppStorage.get<boolean>('KeyToneEnabled');
    if (!isEnabled) {
      return;
    }

    // 防抖：如果正在播放，则跳过
    if (this.isPlaying) {
      console.info('KeyToneManager: 音频正在播放，跳过本次播放');
      return;
    }

    if (this.avPlayer && this.isPlayerPrepared) {
      try {
        this.isPlaying = true; // 设置播放锁
        this.avPlayer.play();
      } catch (error) {
        this.isPlaying = false; // 播放失败，重置锁
        console.error(`KeyToneManager play failed: ${JSON.stringify(error)}`);
      }
    } else {
      // 如果播放器未准备好，尝试重新初始化资源（容错处理）
      if (this.context && (!this.avPlayer || this.avPlayer.state === 'error')) {
        try {
          this.avPlayer?.reset();
          this.loadResource();
        } catch (error) {
          console.error(`KeyToneManager reset failed: ${JSON.stringify(error)}`);
        }
      }
    }
  }

  /**
   * 获取当前开关状态
   */
  isEnabled(): boolean {
    return AppStorage.get<boolean>('KeyToneEnabled') ?? true;
  }

  /**
   * 设置开关状态
   */
  setEnabled(enable: boolean) {
    AppStorage.setOrCreate('KeyToneEnabled', enable);
  }

  /**
   * 设置 AVPlayer 事件监听
   * 处理播放器状态变化和错误
   */
  private setupAVPlayer() {
    if (!this.avPlayer) {
      return;
    }

    this.avPlayer.on('stateChange', async (state: media.AVPlayerState) => {
      switch (state) {
        case 'initialized':
          this.isPlayerPrepared = false;
          await this.avPlayer?.prepare();
          break;
        case 'prepared':
          this.isPlayerPrepared = true;
          break;
        case 'completed':
          // 播放结束后，重置播放锁和prepared状态
          this.isPlaying = false;
          this.isPlayerPrepared = false;
          // 为了快速响应，尝试 stop -> prepare
          await this.avPlayer?.stop();
          break;
        case 'stopped':
          // stopped 后可以直接 prepare
          await this.avPlayer?.prepare();
          break;
        case 'error':
          // 错误时重置播放锁
          this.isPlaying = false;
          this.isPlayerPrepared = false;
          console.error('KeyToneManager AVPlayer error');
          break;
      }
    });

    this.avPlayer.on('error', (err: BusinessError) => {
      this.isPlaying = false; // 错误时重置播放锁
      console.error(`KeyToneManager AVPlayer error: ${JSON.stringify(err)}`);
    });
  }

  /**
   * 加载音频资源
   * 从 rawfile 目录加载 keytone_26key_1.mp3
   */
  private async loadResource() {
    if (!this.avPlayer || !this.context) {
      return;
    }
    try {
      // 尝试加载 rawfile 资源
      // 注意：由于是模块中的资源，直接通过 context.resourceManager 获取
      // 假设资源在 hap 的 rawfile 中或者 har 的 rawfile 能够被合并
      let fileDescriptor = await this.context.resourceManager.getRawFd('keytone_26key_1.mp3');
      this.avPlayer.fdSrc = fileDescriptor;
    } catch (error) {
      console.error(`KeyToneManager loadResource failed: ${JSON.stringify(error)}`);
    }
  }

  /**
   * 释放资源
   * 释放 AVPlayer 实例并重置状态
   */
  release(): void {
    if (this.avPlayer) {
      try {
        this.avPlayer.release();
        this.avPlayer = undefined;
        this.isPlayerPrepared = false;
        this.isPlaying = false;
      } catch (error) {
        console.error(`KeyToneManager release failed: ${JSON.stringify(error)}`);
      }
    }
  }
}