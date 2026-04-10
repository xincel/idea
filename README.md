# Travel Budget App (v1)

旅行记账与分摊应用（Flutter 多端），第一个可用版本（v1）已定版。

## v1 功能矩阵

### P0（体验优先）

- 成员摘要浮层可直达支出编辑（长按成员 -> 最近 5 条 -> 点击编辑）
- 首页预算风险三色分级（<=70% 绿，70-100% 橙，>100% 红）
- 首页成员消费支持折叠与排序切换（按金额/按名字）
- 总览关键指标置顶四宫格（已花费/剩余/今日花费/剩余可用每天）

### P1（高价值数据能力）

- 预算预警：超速消费徽标（消费进度显著快于时间进度）
- 分类异常提醒：Top1 分类相对历史均值偏高提示
- 按人公平度排行：实际支付与应承担差值排序
- 按天 mini heatmap：快速识别高消费日
- 最大单笔归因：分类+日期归因展示

### P2（效率能力）

- 模板化快速记账：复用近期条目（标题、金额、分类、分摊）
- 智能默认值：新增支出自动沿用最近设置
- 批量操作：多选后支持批量改分类、批量改付款人、批量删除
- 导入诊断页：结构化问题 + 自动修复导入
- 导入前预览：展示将导入的行程/成员/支出/分摊数量

### P3（持续性与可信）

- 数据一致性自检：检查支出总额与分摊总额一致性
- 回收站：行程/支出软删除后 7 天内可恢复
- 自动备份：本地自动备份 + 手动导出并存
- 操作审计：最近变更记录（本地）

### 统一规范

- 卡片层级：主统计卡 > 分析卡 > 辅助说明卡
- 颜色语义：正常/风险/超支/辅助统一映射
- 数字排版：金额与关键数字采用稳定对齐策略
- 交互反馈：可点击元素统一视觉反馈

### 国际化

- 文案覆盖：`en` / `zh` / `zh_Hans` / `zh_Hant` / `ja`
- 导入诊断与错误提示文案同步五语种

### 质量保障

- `flutter gen-l10n`
- `flutter analyze`
- `flutter test`（含导入契约测试与关键页面 smoke）

## 技术栈

- Flutter (Dart)
- Riverpod（状态管理）
- Drift（本地数据库）
- `flutter_localizations` + ARB（国际化）

## 环境要求

- Flutter SDK（建议使用项目当前锁定版本附近）
- Dart SDK（随 Flutter 自带）
- 各端对应工具链：
  - macOS/iOS: Xcode + CocoaPods
  - Android: Android Studio + SDK + 模拟器/真机
  - Web: Chrome
  - Windows/Linux: 对应桌面构建依赖

先确认环境：

```bash
flutter --version
flutter doctor -v
```

## 快速开始

在项目根目录执行：

```bash
flutter pub get
flutter gen-l10n
```

开发运行（自动热重载）：

```bash
flutter run
```

## 各端启动方式

先查看可用设备：

```bash
flutter devices
```

### macOS

```bash
flutter run -d macos
```

或用 Xcode：

```bash
open macos/Runner.xcworkspace
```

### iOS

```bash
flutter run -d ios
```

> 首次可能需要先执行 `pod install`（Flutter 会自动处理大多数情况）。

### Android

```bash
flutter run -d android
```

### Web

```bash
flutter run -d chrome
```

### Windows

```bash
flutter run -d windows
```

### Linux

```bash
flutter run -d linux
```

## 构建发布

### macOS Release

```bash
flutter build macos
```

产物位置：
`build/macos/Build/Products/Release/travel_budget_app.app`

### Android APK

```bash
flutter build apk --release
```

### iOS

```bash
flutter build ios --release
```

### Web

```bash
flutter build web
```

## 常见问题

- 本地化文案更新后未生效：
  - 先运行 `flutter gen-l10n`
  - 再重启应用（或 `flutter clean` 后重跑）
- 依赖异常：
  - `flutter clean && flutter pub get`
- iOS/macOS 构建失败：
  - 检查 Xcode 和签名配置
  - 确认 `flutter doctor -v` 无严重报错

## 参考文档

- [Flutter 文档](https://docs.flutter.dev/)
- [国际化（l10n）文档](https://docs.flutter.dev/ui/accessibility-and-internationalization/internationalization)
