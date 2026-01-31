import { KeyToneManager } from '../manager/KeyToneManager';

/**
 * 带按键音的Button组件
 * 提供与原生 Button 相同的样式属性，但不自动播放按键音
 * 用户需要通过 withKeyTone Hook 来启用按键音
 * 
 * @component
 * @description 提供可自定义样式的按钮组件，支持按键音播放（通过 withKeyTone）
 * 
 * @example
 * // 使用按键音
 * ToneButton({
 *   text: '1',
 *   btnWidth: 72,
 *   btnHeight: 72
 * })
 * .onClick(withKeyTone((event: ClickEvent) => {
 *   console.log('业务逻辑，按键音已自动播放');
 * }))
 * 
 * // 不使用按键音
 * ToneButton({
 *   text: 'Cancel',
 *   btnWidth: 120,
 *   btnHeight: 40
 * })
 * .onClick((event: ClickEvent) => {
 *   console.log('业务逻辑，不播放按键音');
 * }))
 * 
 * @since 1.0.0
 */
@ComponentV2
export struct ToneButton {
  /** 按钮文本内容 */
  @Param text: string | ResourceStr = '';
  /** 自定义内容构建器，可替换默认的 Text */
  @BuilderParam content: () => void = this.defaultContent;
  /** 是否启用状态效果 */
  @Param stateEffect: boolean = true;
  /** 按钮类型 */
  @Param type: ButtonType = ButtonType.Normal;
  /** 字体颜色 */
  @Param fontColor: ResourceColor = Color.White;
  /** 字体大小 */
  @Param fontSize: number | string | Resource = 16;
  /** 字体粗细 */
  @Param fontWeight: FontWeight | number | string = FontWeight.Normal;
  /** 字体样式 */
  @Param fontStyle: FontStyle = FontStyle.Normal;
  /** 字体家族 */
  @Param fontFamily: string | Resource = '';
  /** 按钮宽度 */
  @Param btnWidth: Length = '100%';
  /** 按钮高度 */
  @Param btnHeight: Length = 48;
  /** 按钮背景颜色 */
  @Param btnBackgroundColor: ResourceColor = $r('sys.color.ohos_id_color_primary');
  /** 按钮圆角半径 */
  @Param btnBorderRadius: Length = 8;
  /** 阴影选项（未使用，保留以备将来扩展） */
  @Param shadowOptions: ShadowOptions | undefined = undefined;
  /** 按钮是否可用 */
  @Param btnEnabled: boolean = true;

  /**
   * 默认内容构建器
   * 如果提供了 text 属性，则显示文本
   */
  @Builder
  defaultContent() {
    if (this.text !== '') {
      Text(this.text)
        .fontSize(this.fontSize)
        .fontColor(this.fontColor)
        .fontWeight(this.fontWeight)
        .fontStyle(this.fontStyle)
        .fontFamily(this.fontFamily)
    }
  }

  build() {
    Button() {
      this.content()
    }
    .type(this.type)
    .stateEffect(this.stateEffect)
    .fontSize(this.fontSize)
    .fontColor(this.fontColor)
    .fontWeight(this.fontWeight)
    .fontStyle(this.fontStyle)
    .fontFamily(this.fontFamily)
    .width(this.btnWidth)
    .height(this.btnHeight)
    .backgroundColor(this.btnBackgroundColor)
    .borderRadius(this.btnBorderRadius)
    .enabled(this.btnEnabled)
    // 注意：不在这里拦截 onClick，让用户通过 withKeyTone 自行处理
  }
}