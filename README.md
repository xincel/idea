# 旅行预算（Travel Budget）

Flutter 多端应用：在本地记录行程与支出，按**成员**、按**天**查看分摊；可选连接 **Supabase** 做云端同步与邀请码协作。数据默认在设备本地（Drift / SQLite），备份与导出由用户主动保存文件。

---

## 功能概览

### 行程与成员

- 首页：行程列表、搜索、排序（最近更新 / 出发日 / 预算风险）、多选**导出备份**。
- 新建 / 编辑行程：名称、日期区间、货币、总预算（可选）、成员列表。
- 行程内**成员**管理；行程详情支持从总览快捷进入账本、编辑、成员。

### 记账与分摊

- **记一笔**：分类、金额、行程日、付款人、分摊方式（全员 / 指定成员 / 仅付款人）；编辑、软删除；支持「最后编辑者」等与同步相关的元数据。
- **支付明细（账本）**：按行程浏览支出列表。
- 分摊计算在本地完成（`SplitCalculator`），与云端行数据一致即可多端对齐。

### 行程内视图（Tab）

- **总览**：预算与关键指标、分类与异常提示等。
- **规划**：行程计划正文、图片、打包清单、清单项、出行方式（去程/返程）与时间等；本地通知与清单提醒相关能力。
- **按人**：每人承担与支付情况。
- **按天**：按日汇总、热力与趋势图（带坐标说明）。
- **矩阵**：人 × 天等矩阵视图。

### 导入与备份

- **导入备份**：从 JSON 文件导入；**导入诊断**页展示可恢复问题与数量预览，支持修复后再导入。
- **导出备份**：单行程或**多选行程**合并导出为 `.backup.json`；行程菜单内也可导出当前行程备份。
- **自动备份**：可在「设置 → 备份相关」中调整本地自动备份频率（见下方路由）。

### 账号、个人中心与 VIP

- **登录 / 注册**（Supabase Auth）：邮箱 + 密码；常见错误有人性化中文等多语言提示。
- **个人中心**：邮箱与验证状态、显示名、修改密码、**退出登录**（可选同时清理本机该账号数据库）、**VIP 状态**与**激活码兑换**。
- **VIP**：分享行程（生成邀请码）与使用邀请码**加入行程**需要 VIP 有效；具体规则以 `VipService` / 服务端为准。
- **忘记密码**：走 Supabase 邮件重置（需配置 redirect URL）。

### 云同步与协作（需 Supabase）

- **条件**：构建时注入 `SUPABASE_URL`、`SUPABASE_ANON_KEY`；用户**已登录且邮箱已验证**后才会执行同步逻辑。
- **策略**：行程 / 成员 / 支出等以 **`updated_at_millis` 更大者优先（LWW）** 合并；具体推送/拉取逻辑见 `SupabaseSyncService`。
- **成员关系**：`trip_memberships` 表示某账号可见哪些行程；同步会按成员关系拉取数据。
- **邀请加入**：发起方在客户端写入 `trip_invites`；接受方调用 RPC **`accept_trip_invite`**（绕过邀请行 RLS，避免「非成员读不到邀请」的问题）。数据库需已部署该函数（见下文部署）。

### 首页入口与系统

- 右上角：**个人中心**、**设置**（语言、主题、回收站、最近变更、备份频率、关于等）、**同步与备份**（导入备份、进入多选导出、加入行程）。
- **回收站**：行程 / 支出软删除后一段时间内可恢复。
- **最近变更**：本地记录删除、恢复等操作（非全量编辑历史）。
- **语言**：`en`、`zh`、`zh_Hans`、`zh_Hant`、`ja`（ARB 维护，见下）。

---

## 技术栈

| 领域 | 选型 |
|------|------|
| UI / 路由 | Flutter、Material 3、`go_router` |
| 状态 | `flutter_riverpod` |
| 本地数据库 | `drift`（SQLite；Web 等为各平台工厂） |
| 云端 | `supabase_flutter`（Auth + Postgres + RPC） |
| 国际化 | `flutter_localizations` + ARB（`flutter gen-l10n`） |
| 其他 | 文件选择/保存、本地通知、图片选择等 |

---

## 环境要求

- 已安装 **Flutter**（与 `pubspec.yaml` 中 `sdk: ^3.11.1` 兼容的版本）。
- 目标平台工具链：如 **Xcode**（iOS/macOS）、**Android SDK**、**Chrome**（Web）等。

检查环境：

```bash
flutter doctor -v
```

---

## 本地开发

```bash
cd travel_budget_app   # 或你的仓库根目录下本应用目录
flutter pub get
flutter gen-l10n
flutter run
```

- **不配置 Supabase**：应用仍可完整使用本地记账、导入导出、规划等；登录、同步、分享相关入口会按未配置或未登录状态提示。
- **配置 Supabase**（推荐开发与真机一致）：

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=YOUR_ANON_KEY
```

**重要**：每一端、每一次构建若需要云端能力，都要带相同的 `dart-define`（含 **Xcode Run** 的 Scheme 参数），否则该安装包不会初始化 Supabase，数据只留在本机。

---

## 国际化（l10n）

- **翻译源文件**：仅维护 **`lib/l10n/*.arb`**（由根目录 `l10n.yaml` 指定 `arb-dir: lib/l10n`）。
- 修改文案后执行：

```bash
flutter gen-l10n
```

- 勿在项目根下已废弃的 `l10n/` 目录再放 ARB（该处仅有说明用 `README.md`）。

---

## 测试与静态分析

```bash
flutter analyze
flutter test
```

测试包含导入诊断、分摊计算、日期工具、认证错误映射、基础 Widget 等。

---

## 部署：Supabase 数据库

### 新项目（空库）

在 **Supabase → SQL Editor** 中执行完整脚本：

- **`store/supabase_schema.sql`**

其中包含表、`trip_memberships` / `trip_invites` RLS、同步用 RPC（如 `sync_upsert_*`）、**`accept_trip_invite`**、`profiles` / VIP 相关对象、`app_public_copy` 等（以文件当前内容为准）。

### 已有项目（曾执行过旧版 schema）

不要重复整文件里可能与现网冲突的段落时，可只执行增量脚本：

- 目录 **`store/migrations/`**（见其中 `README.md`）
- 例如：`20260411_accept_trip_invite.sql` — 仅 `accept_trip_invite` 及授权

### Auth 控制台

- 开启 **Email** 登录；按需开启「邮箱验证」。
- 配置 **Site URL**、**Redirect URLs**（注册验证、密码重置跳转）。

---

## 构建发布（商店 / 离线包）

更细的版本号、Android AAB、iOS Archive、隐私与图标说明见：

- **`store/RELEASE.md`**

常用命令示例：

```bash
flutter build apk --release
flutter build appbundle --release
flutter build ipa --release
flutter build macos
flutter build web
```

发布前仍建议带上与线上一致的 `SUPABASE_*` 的 `--dart-define`（若产品需要登录与同步）。

---

## 仓库中与运行相关的路径

| 路径 | 说明 |
|------|------|
| `lib/` | 应用源码（`main.dart`、路由、`features/`、`core/`、`data/`） |
| `lib/l10n/` | ARB 与生成的 `app_localizations*.dart` |
| `store/supabase_schema.sql` | Supabase 全量初始化 SQL |
| `store/migrations/` | 增量 SQL |
| `store/RELEASE.md` | 上架与构建补充说明 |
| `test/` | 单元测试 / 轻量 Widget 测试 |

---

## 常见问题

**换机或另一台设备安装后看不到云端行程**  
确认：同一 Supabase 项目、同一账号、邮箱已验证、该端构建**已注入** `SUPABASE_URL` / `SUPABASE_ANON_KEY`，且账号在 `trip_memberships` 中有对应行程。

**文案改了界面没变**  
执行 `flutter gen-l10n` 后热重启或重新运行；必要时 `flutter clean` 后再 `pub get`。

**加入行程提示邀请码无效或行为异常**  
确认数据库已部署 **`accept_trip_invite`**（全量 schema 或 `store/migrations` 中对应文件）；接受方需登录、VIP 规则满足、邀请未过期且未被他人占用。

**依赖或构建异常**  

```bash
flutter clean && flutter pub get && flutter gen-l10n
```

---

## 外部参考

- [Flutter 文档](https://docs.flutter.dev/)
- [国际化](https://docs.flutter.dev/ui/accessibility-and-internationalization/internationalization)
- [Supabase 文档](https://supabase.com/docs)
