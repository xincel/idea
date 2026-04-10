# 上架与构建说明

## 版本号

在 [`pubspec.yaml`](../pubspec.yaml) 中维护 `version: x.y.z+build`：

- `x.y.z` 对应用户可见版本（iOS `CFBundleShortVersionString` / Android `versionName`）。
- `+` 后为构建号（Android `versionCode` / iOS `CFBundleVersion`），每次商店提交应递增。

## Android（Google Play）

1. **签名**：在 `android/` 下配置 release 签名，**妥善备份 keystore** 与密码。勿将 keystore 提交到公开仓库。
2. **构建 AAB**：在项目根目录执行：
   ```bash
   flutter build appbundle --release
   ```
   产物：`build/app/outputs/bundle/release/app-release.aab`。
3. **Play Console**：创建应用 → 填写数据安全问卷（本应用数据主要存储在设备本地；若未使用Crashlytics 等则 accordingly 声明）→ 内部测试轨道验证 → 正式版。
4. **自适应图标**：可选用 `flutter_launcher_icons` 从 1024 素材生成（需在 `pubspec.yaml` 配置后运行 `dart run flutter_launcher_icons`）。

## iOS（App Store）

1. **开发者账号**：Apple Developer Program；在 Xcode 或 App Store Connect 配置 **Bundle ID**（须与 `ios/Runner` 中一致）。
2. **构建**：
   ```bash
   flutter build ipa --release
   ```
   或使用 Xcode **Archive** 后上传。
3. **隐私**：在 App Store Connect 填写 **隐私「营养标签」** — 本应用首期以本地 SQLite 为主、无账号体系时，可声明数据存储于用户设备；若接入分析/崩溃收集须在隐私政策与标签中披露。
4. **出口合规 / 加密**：按问卷如实填写；未使用自研加密时可按常规选项处理。
5. **TestFlight**：先内测再提交审核；审核备注可说明为离线旅行预算工具。

## 隐私政策 URL

商店通常要求可访问的隐私政策链接。可在 GitHub Pages 等托管简短说明：**数据保存在用户设备、导出 JSON 由用户主动分享、无服务端账号**。

## 应用截图与文案

建议至少包含：行程列表、详情「总览」、**人×天矩阵**、记一笔表单、支出明细。准备 6.7" iPhone 与常用 Android 机型尺寸。

## 可选：应用图标

准备 1024×1024（iOS）主图标；Android 使用自适应图标前景/背景。可通过 `flutter_launcher_icons` 统一生成。
