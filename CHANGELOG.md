# 更新日志 (Changelog)

本项目的所有重要更改都将记录在此文件中。

## [1.1.0] - 2026-01-31

### ✨ 新增特性 (Added)

- **新增 ToneButton 组件**：提供可自定义样式的按钮组件，支持通过 `withKeyTone` Hook 启用按键音
- **新增 Hook 工具函数**：
  - `withKeyTone()` - 基础按键音包装函数，支持事件参数传递
  - `withKeyToneConditional()` - 带条件判断的按键音包装函数
  - `withKeyToneConfig()` - 可配置的按键音包装函数，支持异步播放和回调
- **新增 KeyToneConfig 接口**：提供完整的按键音配置选项

### 🔧 优化改进 (Changed)

- **升级到 V2 状态管理**：所有组件使用 `@ComponentV2`、`@ObservedV2`、`@Trace` 装饰器
- **优化事件参数处理**：所有 Hook 函数支持 `ClickEvent` 参数传递，不会丢失事件信息
- **添加防抖机制**：`KeyToneManager` 添加播放锁，防止快速点击导致音频重叠
- **添加资源释放方法**：`KeyToneManager` 新增 `release()` 方法，支持资源释放

### 🐛 问题修复 (Fixed)

- **修复 ToneButton onClick 冲突**：移除内部 onClick 拦截，让用户自主控制按键音播放
- **修复事件参数丢失**：所有 Hook 函数正确传递 `ClickEvent` 参数
- **修复 BusinessError 导入**：`KeyToneManager` 添加缺失的类型导入

### 📝 文档改进 (Documentation)

- **补充完整注释**：所有文件添加详细的 JSDoc 注释
- **优化混淆规则**：添加 `-keep-global-name` 规则，保留所有公共 API
- **清理无关文件**：删除空文件 `consumer-rules.txt` 和空目录 `services/`

### ⚠️ 破坏性变更 (Breaking Changes)

- **ToneButton 使用方式变更**：不再自动播放按键音，需要通过 `withKeyTone()` Hook 启用
  ```typescript
  // 旧方式（已废弃）
  ToneButton({ text: '1' })
    .onClick(() => { /* 业务逻辑 */ })
  
  // 新方式
  ToneButton({ text: '1' })
    .onClick(withKeyTone((event: ClickEvent) => { /* 业务逻辑 */ }))
  ```

---

## [1.0.0] - 2026-01-31

### ✨ 新增特性 (Added)

- **初始版本发布**：`keytone` 库正式发布。
- **核心逻辑**：新增 `KeyToneManager` 类，提供音频资源的加载、播放管理及状态持久化功能。
- **UI 组件**：新增 `KeyToneSwitch` 组件，提供开箱即用的按键音开关控件。
- **内置资源**：内置了适用于 9 键和 26 键布局的按键音效资源。