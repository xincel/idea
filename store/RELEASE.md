# 上架与构建说明

本应用为 **本地 Drift/SQLite 为主、可选 Supabase 账号与云端同步** 的旅行记账工具。商店问卷、隐私标签与构建命令请按「有账号 + 可选云」口径填写，勿再写「纯离线、无服务端账号」。

## 版本号

在 [`pubspec.yaml`](../pubspec.yaml) 中维护 `version: x.y.z+build`：

- `x.y.z` 对应用户可见版本（iOS `CFBundleShortVersionString` / Android `versionName`）。
- `+` 后为构建号（Android `versionCode` / iOS `CFBundleVersion`），每次商店提交应递增。

## Supabase 与 `--dart-define`

Release / profile 构建若需云端登录与同步，必须传入（值替换成你的项目）：

```bash
flutter run --release \
  --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

```bash
flutter build apk --release \
  --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

```bash
flutter build appbundle --release \
  --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

```bash
flutter build ipa --release \
  --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

未传入时：应用仍可离线使用；个人中心会提示未配置 Supabase，云端同步与邀请相关能力不可用。

**Xcode**：可在 Scheme → Run / Archive → Arguments → Environment Variables 或 “Dart-define” 等价配置中写入上述键值，避免每次手打命令。

服务端 schema 见 `store/supabase_schema.sql`；已有库请优先使用 `store/migrations/` 中的增量脚本。

## Android（Google Play）

1. **签名**：在 `android/` 下配置 release 签名，**妥善备份 keystore** 与密码。勿将 keystore 提交到公开仓库。
2. **构建 AAB**（记得带上 `--dart-define`，若产品需要云同步）：
   ```bash
   flutter build appbundle --release \
     --dart-define=SUPABASE_URL=... \
     --dart-define=SUPABASE_ANON_KEY=...
   ```
   产物：`build/app/outputs/bundle/release/app-release.aab`。
3. **Play Console**：数据安全问卷应说明：行程与支出等 **主要存储在用户设备**；用户登录 Supabase 后，**部分数据会同步至你配置的 Supabase 项目**（由开发者隐私政策说明收集范围、用途与保留策略）。若接入 Crashlytics / Analytics 须单独披露。
4. **自适应图标**：可选用 `flutter_launcher_icons` 从 1024 素材生成（在 `pubspec.yaml` 配置后运行 `dart run flutter_launcher_icons`）。

## iOS（App Store）

1. **开发者账号**：Apple Developer Program；在 Xcode 或 App Store Connect 配置 **Bundle ID**（须与 `ios/Runner` 中一致）。
2. **构建**：
   ```bash
   flutter build ipa --release \
     --dart-define=SUPABASE_URL=... \
     --dart-define=SUPABASE_ANON_KEY=...
   ```
   或使用 Xcode **Archive** 后上传（同样需保证 define 进入编译）。
3. **隐私营养标签**：声明本地存储；若启用云同步，声明账户与与行程相关的数据会经网络同步至开发者后端（Supabase）。邮箱验证、认证会话按 Supabase 行为如实填写。
4. **出口合规 / 加密**：按问卷如实填写；使用 HTTPS 等系统加密时按常规选项处理。
5. **TestFlight**：先内测再提交审核；可说明为旅行预算工具，支持离线、可选账号同步。

## 隐私政策 URL

商店通常要求可访问的隐私政策。建议写明：

- 数据默认保存在用户设备；用户可导出备份 JSON。
- 可选注册/登录后，数据与 Supabase 的同步范围、保留与删除方式。
- 不与第三方广告 SDK 共享个人数据（若实际未使用则明确写出）。

## 应用截图与文案

建议至少包含：行程列表、详情「总览」、**人×天矩阵**、记一笔表单、支出明细。准备 6.7" iPhone 与常用 Android 机型尺寸。

## 可选：应用图标

准备 1024×1024（iOS）主图标；Android 使用自适应图标前景/背景。可通过 `flutter_launcher_icons` 统一生成。
