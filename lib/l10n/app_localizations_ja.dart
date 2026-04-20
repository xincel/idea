// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => '旅行予算';

  @override
  String get languageLabel => '言語';

  @override
  String get themeModeLabel => 'テーマ';

  @override
  String get themeModeSystem => 'システムに合わせる';

  @override
  String get themeModeLight => 'ライト';

  @override
  String get themeModeDark => 'ダーク';

  @override
  String get languageName_zhHans => '簡体字中国語';

  @override
  String get languageName_zhHant => '繁體字中国語';

  @override
  String get languageName_en => '英語';

  @override
  String get languageName_ja => '日本語';

  @override
  String tripDayLabel(Object dayNum, Object monthDay) {
    return '第$dayNum日目 · $monthDay';
  }

  @override
  String tripRangeLabel(Object endDate, Object startDate) {
    return '$startDate — $endDate';
  }

  @override
  String tripCardLine(Object days, Object tripRange) {
    return '$days日 · $tripRange';
  }

  @override
  String get currencyLabel_CNY => '中国人民元（CNY）';

  @override
  String get currencyLabel_USD => '米ドル（USD）';

  @override
  String get currencyLabel_EUR => 'ユーロ（EUR）';

  @override
  String get currencyLabel_JPY => '日本円（JPY）';

  @override
  String get currencyLabel_HKD => '香港ドル（HKD）';

  @override
  String get expenseCategory_transport => '交通';

  @override
  String get expenseCategory_food => '食費';

  @override
  String get expenseCategory_lodging => '宿泊';

  @override
  String get expenseCategory_ticket => 'チケット';

  @override
  String get expenseCategory_shopping => 'ショッピング';

  @override
  String get expenseCategory_entertainment => '娯楽';

  @override
  String get expenseCategory_snacks => '軽食・飲み物';

  @override
  String get expenseCategory_medical => '医療';

  @override
  String get expenseCategory_communication => '通信・データ';

  @override
  String get expenseCategory_other => 'その他';

  @override
  String get backupJsonLabel => 'バックアップ JSON';

  @override
  String get backupShareSubjectTrip => '旅行予算のバックアップ';

  @override
  String get onboardingWelcomeTitle => 'ようこそ！';

  @override
  String get onboardingWelcomeMessage =>
      'はじめてですか？実際のアプリと同じレイアウトでミニデモをご案内します：旅行 → メンバー → 支出を記録 → 明細。';

  @override
  String get onboardingLaterButton => '後で';

  @override
  String get onboardingWalkthroughButton => 'デモを見る';

  @override
  String get tripImportDefaultName => 'インポートした旅行';

  @override
  String get closeButton => '閉じる';

  @override
  String get cancelButton => 'キャンセル';

  @override
  String get deleteButton => '削除';

  @override
  String get tripNotFound => '旅行が見つかりません';

  @override
  String get expenseEditTitle => '支出を編集';

  @override
  String get expenseNewTitle => '支出を記録';

  @override
  String get expenseDescriptionEmptyToast => '説明を入力してください';

  @override
  String get expenseAmountInvalidToast => '正しい金額を入力してください';

  @override
  String get expensePayerRequiredToast => '支払者を選択してください';

  @override
  String get expensePayerUnselectedHint => '未選択';

  @override
  String get expenseSplitMembersEmptyToast => '少なくとも1人を選択してください';

  @override
  String get expenseDeleteDialogTitle => '支出を削除';

  @override
  String get expenseDeleteDialogContent => 'この記録を削除してもよろしいですか？';

  @override
  String get expenseMembersEmptyState => 'まずメンバーを追加してください';

  @override
  String get expenseAmountLabel => '金額';

  @override
  String get expenseTitleLabel => '説明';

  @override
  String get expenseTitleHint => '昼食、タクシー…';

  @override
  String get expenseTitleOptionalHint => '説明（任意）';

  @override
  String get expenseUntitledFallback => '名称未設定の支出';

  @override
  String get expenseCategoryLabel => 'カテゴリ';

  @override
  String get expenseDayDropdownLabel => '日付（旅行内）';

  @override
  String get expensePayerDropdownLabel => '支払者';

  @override
  String get expenseSplitMethodLabel => '分担方法';

  @override
  String get expenseSplitAllLabel => '全員';

  @override
  String get expenseSplitSelectedLabel => '指定メンバー';

  @override
  String get expenseSplitSingleLabel => '支払者のみ';

  @override
  String get expenseSingleSplitHint => 'この支出は支払者のみが負担します';

  @override
  String get expenseSelectedMembersHint => '分担対象のメンバーを選択';

  @override
  String get expenseSplitPreviewTitle => '分担プレビュー';

  @override
  String get expenseSplitPreviewExpandButton => 'すべて表示';

  @override
  String get expenseSplitPreviewCollapseButton => '折りたたむ';

  @override
  String get expenseSplitPreviewSelectMembersHint => '分担メンバーを選択するとプレビューできます';

  @override
  String get expenseSplitPreviewEmptyHint => 'プレビューできる分担データがありません';

  @override
  String get expenseSplitPreviewTotalLabel => '合計';

  @override
  String expenseSplitPreviewOthers(Object count) {
    return '他 $count 人';
  }

  @override
  String get expenseSplitPreviewTotalMismatchHint => '分担合計が支出金額と一致しません';

  @override
  String get saveExpenseButtonEditLabel => '保存';

  @override
  String get saveExpenseButtonNewLabel => '記録を保存';

  @override
  String get expenseListTitle => '支出の明細';

  @override
  String get expenseListSearchHint => '説明で検索';

  @override
  String get expenseListDayFilterLabel => '日付フィルター';

  @override
  String get emptyExpenseListTitle => '支出なし';

  @override
  String get emptyExpenseListSubtitle => '下部の「記録する」で最初の記録を追加してください。';

  @override
  String get addExpenseBottomNavLabel => '記録する';

  @override
  String get pleaseAddMembersFirst => '先にメンバーを追加してください';

  @override
  String get overviewTitle => '旅行の進み具合';

  @override
  String get overviewSpentLabel => '支出額';

  @override
  String get overviewSpentByDayTitle => '日別支出（本日まで）';

  @override
  String get overviewTripNotStartedYet => '旅行はまだ開始していません';

  @override
  String get overviewViewMembersTooltip => 'メンバー内訳を表示';

  @override
  String overviewMembersDialogTitle(Object dayLabel) {
    return '$dayLabel のメンバー別支出';
  }

  @override
  String get overviewNoMembersData => 'メンバー別データがありません';

  @override
  String get overviewCollapseDailyButton => '折りたたむ';

  @override
  String get overviewExpandDailyButton => 'すべて表示...';

  @override
  String get overviewTotalBudgetLabel => '総予算';

  @override
  String get overviewRemainingLabel => '残り';

  @override
  String get overviewBudgetSectionTitle => '予算状況';

  @override
  String get overviewDaysLabel => '日数';

  @override
  String get overviewMembersLabel => 'メンバー';

  @override
  String get overviewCategoryStatsTitle => 'カテゴリ統計';

  @override
  String get overviewNoCategoryData => 'カテゴリデータがまだありません';

  @override
  String overviewCategorySharePercent(Object percent) {
    return '$percent%';
  }

  @override
  String get overviewExtraStatsTitle => '追加統計';

  @override
  String get overviewAvgPerMemberLabel => '1人あたり平均';

  @override
  String get overviewAvgPerSpentDayLabel => '支出があった日の平均';

  @override
  String get overviewRecordedExpensesCountLabel => '記録件数';

  @override
  String get overviewTopSpendingDayLabel => '支出最大の日';

  @override
  String get overviewTodaySpentLabel => '本日の支出';

  @override
  String get overviewLargestExpenseLabel => '最大支出';

  @override
  String get overviewBudgetUsedPercentLabel => '予算消化率';

  @override
  String get overviewSpendingPaceLabel => '消費ペース';

  @override
  String get overviewPaceCompareTitle => 'ペース比較';

  @override
  String get overviewTimeProgressLabel => '時間';

  @override
  String get overviewBudgetProgressLabel => '予算';

  @override
  String overviewPaceFasterLabel(Object percent) {
    return '旅行進行より $percent% 速い';
  }

  @override
  String overviewPaceSlowerLabel(Object percent) {
    return '旅行進行より $percent% 遅い';
  }

  @override
  String get overviewSuggestionTitle => '1人/日あたり目安（グリッド均等割）';

  @override
  String get overviewHintTitle => 'ヒント';

  @override
  String get overviewHintBody =>
      '「マトリクス」はメンバー×日の表です。各セル上段はその日の立て替え（支払者として）、下段は分担額。色はその差を示します。日付行の下にその日の記録合計があります。予算ありのとき、下段が1人1日の目安を超えるとさらに色が乗ります。';

  @override
  String get byPersonSettlementHintTitle => '精算の提案';

  @override
  String get byPersonHideSettlementButton => '非表示';

  @override
  String get byPersonShowSettlementButton => '表示';

  @override
  String get byPersonCopySettlementButton => 'コピー';

  @override
  String get byPersonSettlementCopiedToast => '精算提案をコピーしました';

  @override
  String byPersonSettlementTransferLine(
    Object fromName,
    Object toName,
    Object amount,
  ) {
    return '$fromName が $toName に $amount 支払う';
  }

  @override
  String byPersonPaidLabel(Object amount) {
    return '支払額: $amount';
  }

  @override
  String byPersonShouldShareLabel(Object amount) {
    return '負担額: $amount';
  }

  @override
  String byPersonSplitMembersLabel(Object names) {
    return '分担メンバー: $names';
  }

  @override
  String get byPersonRolePaidAndShared => '支払い + 分担';

  @override
  String get byPersonRolePaidOnly => '支払いのみ';

  @override
  String get byPersonRoleSharedOnly => '分担のみ';

  @override
  String byPersonNetReceivableLabel(Object amount) {
    return '受取予定: $amount';
  }

  @override
  String byPersonNetPayableLabel(Object amount) {
    return '支払予定: $amount';
  }

  @override
  String get byPersonNetSettledLabel => '精算済み';

  @override
  String byPersonSettlementCopyTitle(Object tripName) {
    return '$tripName の精算提案';
  }

  @override
  String byPersonPercentLine(Object percent) {
    return 'この旅行の記録済み支出の $percent%';
  }

  @override
  String get byDaySortLabel => '明細の並び替え';

  @override
  String get byDaySortAmountDesc => '金額（高い順）';

  @override
  String get byDaySortAmountAsc => '金額（低い順）';

  @override
  String get byDaySortLatestFirst => '新しい順';

  @override
  String get byDayFilterCategoryLabel => 'カテゴリ絞り込み';

  @override
  String get byDayFilterAllOption => 'すべて';

  @override
  String get byDayFilterPayerLabel => '支払者絞り込み';

  @override
  String get byDayNoMatchingExpenses => '条件に一致する支出がありません';

  @override
  String byDaySplitMembersLabel(Object names) {
    return '分担メンバー: $names';
  }

  @override
  String get matrixTableTitle => 'メンバー × 日';

  @override
  String get matrixTableIntro =>
      '各セル：上＝そのメンバーがその日に支払者として払った合計、下＝その日の分担額。背景色は両者の比較。日付の下の行はその日の記録支出合計です。';

  @override
  String matrixBudgetHintLine(Object moneyText) {
    return '予算目安：1人1日あたり約 $moneyText · 分担行が目安超えでさらに色付け';
  }

  @override
  String get matrixNoBudgetTableHint => '旅行予算なしのときは、立て替えと分担の色だけが有効です。';

  @override
  String get matrixLegendPaidShort => '支払（立て替え）';

  @override
  String get matrixLegendShareShort => '分担';

  @override
  String get matrixLegendBalanced => '同額';

  @override
  String get matrixLegendPaidMore => '立て替えが分担より多い';

  @override
  String get matrixLegendShareMore => '分担の方が大きい';

  @override
  String get matrixStatSummaryTitle => 'ひと目で';

  @override
  String matrixStatMismatchCells(Object count) {
    return '立て替え合計≠分担のマスが $count 件';
  }

  @override
  String matrixStatBudgetProgress(Object budgetPct, Object timePct) {
    return '予算使用 $budgetPct% · 日程経過 $timePct%';
  }

  @override
  String get matrixStatNoBudgetForProgress => '旅行予算を設定すると、時間の進みと支出のペースを比べられます。';

  @override
  String get matrixDayBillsRowLabel => '日の支出';

  @override
  String get matrixCornerLabel => '人 \\ 日';

  @override
  String matrixScrollAlignText(Object firstDayLabel) {
    return '1日目がこの旅行の暦上の初日です（$firstDayLabel）。';
  }

  @override
  String get tripMembersTitle => '同行メンバー';

  @override
  String get cannotRemoveMemberReferencedContent =>
      'このメンバーは支出データで参照されているため削除できません';

  @override
  String get tripMustKeepAtLeastOneMemberError => '支出を記録するには少なくとも1人のメンバーが必要です';

  @override
  String get removeMemberDialogTitle => 'メンバーを削除';

  @override
  String confirmRemoveMemberContent(Object personName) {
    return '「$personName」を削除してもよろしいですか？';
  }

  @override
  String get removeMemberButtonLabel => '削除';

  @override
  String get addMemberBottomNavLabel => 'メンバーを追加';

  @override
  String get addMemberDialogTitle => '新しいメンバー';

  @override
  String get memberNameFieldLabel => '名前';

  @override
  String get memberNameFieldHint => '例：小王';

  @override
  String get addMemberDialogAddButtonLabel => '追加';

  @override
  String addMemberFailedSnack(Object error) {
    return '追加に失敗：$error';
  }

  @override
  String get defaultMemberName => '私';

  @override
  String get tripNameEmptyToast => '旅行名を入力してください';

  @override
  String get tripDateRangePickToast => '日付範囲を選択してください';

  @override
  String get tripEndBeforeStartToast => '終了日は開始日より前にできません';

  @override
  String get tripBudgetInvalidToast => '予算金額の形式が正しくありません';

  @override
  String get tripMembersEmptyToast => '少なくとも1人の旅行仲間を追加してください';

  @override
  String get tripFormEditTitle => '旅行を編集';

  @override
  String get tripFormNewTitle => '新しい旅行';

  @override
  String get tripNameLabel => '旅行名';

  @override
  String get tripNameHintExample => '例：春の京都旅行';

  @override
  String get tripDateSectionTitle => '旅行の日程';

  @override
  String get tripDatePickHint => 'タップして選択';

  @override
  String get currencyPickerLabel => '通貨';

  @override
  String get totalBudgetOptionalLabel => '総予算（任意）';

  @override
  String get totalBudgetOptionalHint => '空欄の場合は支出のみ集計します';

  @override
  String get tripMembersSectionTitle => '旅行仲間';

  @override
  String tripMemberFieldLabel(Object index) {
    return 'メンバー $index';
  }

  @override
  String get saveTripButtonEditLabel => '保存';

  @override
  String get createAndEnterButtonLabel => '作成して開く';

  @override
  String get exportBackupSavedSnack => 'バックアップを保存しました';

  @override
  String exportFailedSnack(Object error) {
    return 'エクスポートに失敗: $error';
  }

  @override
  String errorCenterText(Object error) {
    return 'エラー: $error';
  }

  @override
  String get tripNotFoundOrDeletedMessage => '旅行が見つからないか削除されています';

  @override
  String get returnButtonLabel => '戻る';

  @override
  String get ledgerTooltip => '支出の詳細';

  @override
  String get exportJsonTooltip => 'バックアップをエクスポート';

  @override
  String get membersTooltip => '同行メンバー';

  @override
  String get editTripTooltip => '旅行を編集';

  @override
  String get overviewTabLabel => '概要';

  @override
  String get byPersonTabLabel => '人ごと';

  @override
  String get byDayTabLabel => '日ごと';

  @override
  String get matrixTabLabel => 'マトリクス';

  @override
  String selectedTripsTitle(Object count) {
    return '$count 件を選択中';
  }

  @override
  String get exitMultiSelectTooltip => '複数選択を終了';

  @override
  String get selectAllButton => 'すべて選択';

  @override
  String get exportSelectedTooltip => '選択項目をエクスポート';

  @override
  String get importTripsMenuItem => 'バックアップをインポート';

  @override
  String get multiExportBackupMenuItem => 'バックアップをエクスポート';

  @override
  String get moreActionsMenuItem => 'その他の機能';

  @override
  String get aboutMenuItem => 'このアプリについて';

  @override
  String get donateMenuItem => '寄付 / サポート';

  @override
  String get aboutDialogTitle => 'このアプリについて';

  @override
  String get aboutDialogContent =>
      '旅行予算\n\n旅行中の支出を端末内で記録し、人ごと・日ごとに分担状況を確認できます。データはこの端末に保存され、JSON バックアップはご自身で保存・共有できます。';

  @override
  String get donateDialogTitle => '寄付 / サポート';

  @override
  String get donateDialogContent =>
      '「旅行予算」をご利用いただきありがとうございます。継続的な改善を応援いただける場合は、アプリストアでの評価や、旅費管理が必要なご友人へのご紹介をお願いします。';

  @override
  String loadTripsFailed(Object error) {
    return '読み込みに失敗: $error';
  }

  @override
  String get emptyTripsTitle => '旅行がまだありません';

  @override
  String get emptyTripsSubtitle => '画面下部の「新しい旅行」から最初の旅行を追加して、支出記録と分担確認を始めましょう。';

  @override
  String get newTripButtonLabel => '新しい旅行';

  @override
  String get tripListSearchHint => '旅行を検索';

  @override
  String get tripListSortLabel => '旅行の並び替え';

  @override
  String get tripListSortRecentlyUpdated => '更新が新しい順';

  @override
  String get tripListSortStartDate => '開始日順';

  @override
  String get tripListSortBudgetRisk => '予算リスク順';

  @override
  String get exportTripsNoSelectionPrompt => 'エクスポートする旅行を先に選択してください';

  @override
  String importTripsSuccess(Object count) {
    return '$count 件の旅行をインポートしました';
  }

  @override
  String importTripsFailed(Object error) {
    return 'インポートに失敗：$error';
  }

  @override
  String exportTripsFailed(Object error) {
    return 'エクスポートに失敗：$error';
  }

  @override
  String get deleteTripDialogTitle => '旅行を削除';

  @override
  String get deleteTripDialogContent => 'この旅行の支出とメンバーをすべて削除します。元に戻せません。';

  @override
  String tripCardUsedLabel(Object amount) {
    return '使用済み $amount';
  }

  @override
  String tripCardBudgetLabel(Object amount) {
    return '予算 $amount';
  }

  @override
  String tripCardPerMemberLabel(Object amount) {
    return '1人あたり $amount';
  }

  @override
  String tripCardDailyRemainingBudgetLabel(Object amount) {
    return '1日あたり残り $amount';
  }

  @override
  String get tripCardMemberActualSpendTitle => 'メンバー実質支出';

  @override
  String tripCardMoreMembersHint(Object count) {
    return '他 $count 人';
  }

  @override
  String get tripCardCollapseMembersButton => '折りたたむ';

  @override
  String tripCardMemberSummaryTitle(Object name) {
    return '$name の最近の概要';
  }

  @override
  String tripCardMemberSummaryPaidLabel(Object amount) {
    return '最近の支払い合計: $amount';
  }

  @override
  String get tripCardMemberSummaryEmpty => '最近の記録がありません';

  @override
  String tripCardRecordedLabel(Object amount) {
    return '記録済み $amount';
  }

  @override
  String get tripCardQuickLedger => '支払い明細';

  @override
  String get tripCardQuickEdit => '編集';

  @override
  String get tripCardQuickMembers => 'メンバー';

  @override
  String get tripCardStatsExpandTitle => '予算と内訳';

  @override
  String get importDiagnosticsTitle => 'インポート診断';

  @override
  String get importDiagnosticsReady => 'インポート可能です';

  @override
  String get importDiagnosticsBlocked => 'このファイルはインポートできません';

  @override
  String importDiagnosticsSummaryTrips(Object count) {
    return '旅行: $count';
  }

  @override
  String importDiagnosticsSummaryPersons(Object count) {
    return 'メンバー: $count';
  }

  @override
  String importDiagnosticsSummaryExpenses(Object count) {
    return '支出: $count';
  }

  @override
  String importDiagnosticsSummaryAllocations(Object count) {
    return '配分: $count';
  }

  @override
  String get importDiagnosticsAutoFixApplied => '復元可能な問題を自動修復しました';

  @override
  String get importDiagnosticsNoAutoFix => '自動修復は不要です';

  @override
  String get importDiagnosticsIssuesTitle => '診断詳細';

  @override
  String get importDiagnosticsNoIssues => '問題は見つかりませんでした';

  @override
  String get importDiagnosticsImportButton => 'データをインポート';

  @override
  String get importDiagnosticsImportDisabledButton => '修正してからインポート';

  @override
  String get importIssueInvalidJson => 'JSON 形式が無効です';

  @override
  String get importIssueInvalidRoot => 'ルート構造が無効です';

  @override
  String get importIssueUnsupportedSchema => '未対応の schema バージョンです';

  @override
  String get importIssueMissingTrips => 'trips 配列がありません';

  @override
  String get importIssueEmptyTrips => 'インポート可能な旅行がありません';

  @override
  String get importIssueSkipInvalidTripItems => '無効な旅行項目をスキップしました';

  @override
  String get importIssueMissingTrip => 'trip オブジェクトがありません';

  @override
  String get importIssueMissingCoreLists =>
      'persons/expenses/allocations が不足しています';

  @override
  String get importIssueFixTripName => '旅行名を自動補完しました';

  @override
  String get importIssueSkipInvalidPerson => '無効なメンバーをスキップしました';

  @override
  String get importIssueFixSelectedToPayerOnly => '指定分担の不整合を支払者のみ負担に修正しました';

  @override
  String get importIssueNoValidPerson => '有効なメンバーがありません';

  @override
  String get importIssueNoRecoverableTrips => '復元可能な旅行がありません';

  @override
  String get importIssueUnknown => '不明な問題';

  @override
  String get tripCardOverSpeedBadge => '消費ペース超過';

  @override
  String get tripCardSortByAmount => '金額順';

  @override
  String get tripCardSortByName => '名前順';

  @override
  String get overviewRemainingPerDayLabel => '1日あたり残り';

  @override
  String get trashMenuItem => 'ごみ箱';

  @override
  String get auditMenuItem => '最近の変更';

  @override
  String get trashTitle => 'ごみ箱';

  @override
  String get trashEmpty => 'ごみ箱は空です';

  @override
  String get restoreButton => '復元';

  @override
  String get auditTitle => '最近の変更';

  @override
  String get auditEmpty => '変更履歴はありません';

  @override
  String get auditEmptySubtitle =>
      'この端末で旅行や支出を削除・復元したときの記録が表示されます。操作後にここへ1件追加されます。';

  @override
  String get trashEmptySubtitle => '削除した旅行や支出は一定期間ここに残り、下の一覧から復元できます。';

  @override
  String get expenseQuickTemplateTitle => 'クイックテンプレート';

  @override
  String get byPersonFairnessTitle => '公平性ランキング';

  @override
  String get byDayHeatmapTitle => '日次ヒートマップ';

  @override
  String get byDayTrendTitle => '日次トレンド';

  @override
  String get byDayTrendHint => '棒の高さはその日の合計支出。タップで金額と件数を表示';

  @override
  String get byDayTrendAmountLegend => '合計金額';

  @override
  String get byDayTrendCountLegend => '支払い件数';

  @override
  String byDayTrendPeakLabel(
    Object dayLabel,
    Object amountText,
    Object countText,
  ) {
    return '金額ピーク：$dayLabel · $amountText · 件数ピーク $countText';
  }

  @override
  String get byDayTrendTapHint =>
      'チャートをタップでその日の合計金額と件数を表示。同じ日をもう一度タップするか長押しで解除';

  @override
  String get byDayTrendYAxisLabel => '縦：金額';

  @override
  String get byDayTrendXAxisLabel => '横：日付';

  @override
  String byDayTrendDayDetail(
    Object dayLabel,
    Object amountText,
    Object countText,
  ) {
    return '$dayLabel · $amountText · 支払い $countText 件';
  }

  @override
  String get overviewLargestExpenseAttributionLabel => '最大支出の内訳';

  @override
  String overviewCategoryAnomalyText(Object category, Object percent) {
    return '今回のTopカテゴリ「$category」は過去平均より $percent% 高いです';
  }

  @override
  String get dataSelfCheckTooltip => 'データ自己チェック';

  @override
  String get dataSelfCheckTitle => 'データ整合性チェック';

  @override
  String get dataSelfCheckPassed => '配分データは整合しています';

  @override
  String get bulkChangeCategory => 'カテゴリ一括変更';

  @override
  String get bulkChangePayer => '支払者一括変更';

  @override
  String get opsSettingsMenuItem => '運用設定';

  @override
  String get opsSettingsTitle => '運用設定';

  @override
  String get backupFrequencyTitle => '自動バックアップ頻度';

  @override
  String get backupFrequencyHint => '自動バックアップの実行間隔を設定';

  @override
  String get userFacingNetworkError => 'ネットワークエラーです。接続を確認してもう一度お試しください。';

  @override
  String get syncSectionTitle => 'クラウド同期';

  @override
  String get syncLastSuccessNever => 'この端末ではまだクラウド同期が成功していません。';

  @override
  String syncLastSuccessAt(Object dateTime) {
    return '前回の同期成功: $dateTime';
  }

  @override
  String get syncNowButton => '今すぐ同期';

  @override
  String get syncUnavailableNotConfigured =>
      'このビルドでは Supabase が設定されていません（dart-define 不足）。';

  @override
  String get syncUnavailableNeedSignIn => 'ログインするとクラウドと同期できます。';

  @override
  String get syncUnavailableNeedEmailVerify => 'メール認証を完了するとクラウド同期が有効になります。';

  @override
  String get syncCompletedSnack => 'クラウド同期が完了しました。';

  @override
  String get syncFailedSnack => 'クラウド同期が完了しませんでした。接続を確認してもう一度お試しください。';

  @override
  String get performancePanelTitle => 'ビルド回数パネル';

  @override
  String get performancePanelEmpty => 'ビルド統計はまだありません';

  @override
  String get tripCardSortMenuTooltip => 'メンバー並び替え';

  @override
  String get byDayResetFilters => 'リセット';

  @override
  String get tripCardRiskLow => '低';

  @override
  String get tripCardRiskMedium => '中';

  @override
  String get tripCardRiskHigh => '高';

  @override
  String tripCardRiskLabel(Object level) {
    return 'リスク: $level';
  }

  @override
  String get importDiagnosticsImportFixedButton => '修復結果でインポート';

  @override
  String get emptyStateActionHint => 'フィルターを調整するか、新しい記録を追加してください。';

  @override
  String get planTabLabel => 'プラン';

  @override
  String get planPackingTitle => '持ち物準備';

  @override
  String planPackingCountLabel(Object count) {
    return '持ち物 $count';
  }

  @override
  String get planPackingEmpty => '持ち物はまだありません';

  @override
  String get planPackingRequired => '必須';

  @override
  String get planPackingNote => 'メモ';

  @override
  String get planAddPacking => '持ち物を追加';

  @override
  String get planEditPacking => '持ち物を編集';

  @override
  String get planChecklistTitle => 'チェックリスト';

  @override
  String planChecklistCountLabel(Object count) {
    return 'チェック $count';
  }

  @override
  String get planChecklistEmpty => 'チェック項目はまだありません';

  @override
  String get planAddChecklist => 'チェック項目を追加';

  @override
  String get planEditChecklist => 'チェック項目を編集';

  @override
  String get planSetReminder => 'リマインダーを設定';

  @override
  String get planReminderNotSet => 'リマインダー未設定';

  @override
  String planReminderAt(Object timeText) {
    return '通知時刻: $timeText';
  }

  @override
  String get planDefaultReminderEnabled => 'チェックリスト通知';

  @override
  String planDefaultReminderAt(Object timeText) {
    return '通知時刻: $timeText';
  }

  @override
  String get planByDayTitle => '日ごと';

  @override
  String get planMasterTitle => '旅程プラン';

  @override
  String get planEditingStatusEditing => '編集中';

  @override
  String get planEditingStatusSaved => '自動保存済み';

  @override
  String get planTravelDateTimeLabel => '日時';

  @override
  String get planTravelDateTimeNotSet => '未設定';

  @override
  String get planTravelPickDateTime => '設定';

  @override
  String get planTravelClearDateTime => 'クリア';

  @override
  String get planViewAllDaysButton => '一覧';

  @override
  String get planViewAllDaysTitle => '全日程のプラン';

  @override
  String planDayNotesCountLabel(Object count) {
    return '日次メモ $count';
  }

  @override
  String get planDayEmpty => 'この日の予定はまだありません';

  @override
  String get planEditDayText => '編集';

  @override
  String get planDayHint => 'メモ・リンク・リマインダーなど…';

  @override
  String get planAddImage => 'ローカル画像を追加';

  @override
  String get planNoImages => '画像なし';

  @override
  String get planImageMissing => 'ファイルなし';

  @override
  String get planRemoveImage => '画像を削除';

  @override
  String get planImageNoCloudHint => '画像はこの端末にのみ保存され、同行者には共有されません。';

  @override
  String get planTodayCardTitle => '今日の予定';

  @override
  String get planTodayLabel => '本日';

  @override
  String get planFirstDayLabel => '初日';

  @override
  String get planTripEndedGreeting => '旅は終了しました。素敵な思い出になれば嬉しいです。';

  @override
  String planOptionalItemsHint(Object count) {
    return '任意アイテム $count 件はチェックリストから省略されています';
  }

  @override
  String get planBatchAddPacking => 'クイック入力';

  @override
  String planPackingNameField(Object index) {
    return '持ち物 $index';
  }

  @override
  String get planTravelGlobalSectionTitle => '移動手段';

  @override
  String get planTravelGlobalIntro => '旅行全体に適用（下の日ごとのメモとは別）。';

  @override
  String get planTravelOutboundTitle => '往路';

  @override
  String get planTravelReturnTitle => '復路';

  @override
  String get planTravelMode_plane => '飛行機';

  @override
  String get planTravelMode_high_speed_rail => '新幹線・高鉄';

  @override
  String get planTravelMode_train => '在来線・列車';

  @override
  String get planTravelMode_self_drive => 'レンタカー・自家用車';

  @override
  String get planTravelMode_tour_group => 'ツアー';

  @override
  String get planTravelMode_other => 'その他';

  @override
  String get planTravelModeNotSet => '未設定';

  @override
  String get planNotificationReminderHint =>
      'チェックのリマインダーを受け取るには、OSの設定で通知を許可してください。';

  @override
  String planImagesOnlySummary(Object count) {
    return '画像 $count 枚';
  }

  @override
  String importDiagnosticsSummaryPlanPacking(Object count) {
    return '計画-持ち物: $count';
  }

  @override
  String importDiagnosticsSummaryPlanChecklist(Object count) {
    return '計画-チェック: $count';
  }

  @override
  String importDiagnosticsSummaryPlanDays(Object count) {
    return '計画-日次メモ: $count';
  }

  @override
  String importDiagnosticsSummaryPlanImages(Object count) {
    return '計画-画像: $count';
  }

  @override
  String get authPageTitle => 'アカウント';

  @override
  String get authConfigMissingHint =>
      'Supabase が未設定です。SUPABASE_URL と SUPABASE_ANON_KEY を指定して起動してください。';

  @override
  String get authLoginTab => 'ログイン';

  @override
  String get authRegisterTab => '登録';

  @override
  String get authEmailLabel => 'メール';

  @override
  String get authPasswordLabel => 'パスワード（6文字以上）';

  @override
  String get authRegisterSuccessCheckEmail => '登録に成功しました。確認メールを確認してください。';

  @override
  String get authRateLimitExceeded => 'メール送信が多すぎます。しばらくしてから再試行してください。';

  @override
  String get authInvalidCredentials => 'メールアドレスまたはパスワードが正しくありません。';

  @override
  String authFailed(Object error) {
    return '認証に失敗しました: $error';
  }

  @override
  String get authEmailVerifyRequiredHint => 'メール確認が完了するとクラウド同期が有効になります。';

  @override
  String get loginRequired => '先にログインしてください';

  @override
  String get emailVerifyRequired => '先にメール確認を完了してください';

  @override
  String get inviteCodeCreatedTitle => '招待コードを作成しました';

  @override
  String inviteCodeCopiedBody(Object code) {
    return 'コード: $code\n\nクリップボードにコピーしました。';
  }

  @override
  String createInviteFailed(Object error) {
    return '招待コードの作成に失敗しました: $error';
  }

  @override
  String get shareTripMenuItem => '旅行を共有';

  @override
  String get joinTripMenuItem => '旅行に参加';

  @override
  String get joinTripDialogTitle => '旅行に参加';

  @override
  String get joinTripCodeHint => '招待コード';

  @override
  String get joinButton => '参加';

  @override
  String get tripJoinedSyncing => '旅行に参加しました。同期しています...';

  @override
  String get joinTripProgressMessage => '参加処理と同期を実行しています…';

  @override
  String get joinTripSuccessSnack => '旅行に参加しました。同期が完了しました。';

  @override
  String get homeProfileTooltip => 'プロフィール';

  @override
  String get homeSettingsTooltip => '設定';

  @override
  String get homeSyncTooltip => '同期とバックアップ';

  @override
  String get homeSyncSheetTitle => '同期とバックアップ';

  @override
  String get homeSettingsSheetTitle => '設定';

  @override
  String joinFailed(Object error) {
    return '参加に失敗しました: $error';
  }

  @override
  String get joinInviteCodeNotFound => '招待コードが見つかりません';

  @override
  String get joinInviteInvalidData => '招待データが無効です';

  @override
  String get joinInviteAlreadyUsed => 'この招待コードは、ほかのアカウントですでに使用されています。';

  @override
  String get joinInviteExpired => 'この招待の有効期限が切れています。';

  @override
  String get joinTripAlreadyMember => 'すでにこの旅行に参加しています。';

  @override
  String get loginRegisterMenuItem => 'ログイン / 登録';

  @override
  String get logoutMenuItem => 'ログアウト';

  @override
  String get loggedOutToast => 'ログアウトしました';

  @override
  String logoutFailed(Object error) {
    return 'ログアウトに失敗しました: $error';
  }

  @override
  String get logoutDialogTitle => 'ログアウト';

  @override
  String get logoutDialogBody =>
      'この端末でアカウントからサインアウトします。下のオプションを選ばない限り、旅程データは端末に残ります。';

  @override
  String get logoutDeleteLocalCheckboxLabel => 'このアカウントのローカルデータベースも削除する';

  @override
  String get logoutConfirmButton => 'ログアウト';

  @override
  String get authSessionExpiredSnack =>
      'セッションの有効期限が切れました。データは端末に残っています。再ログインでクラウドと同期できます。';

  @override
  String get tripShareVipRequired => '旅程の共有や招待コードでの参加には VIP が必要です。';

  @override
  String get profileMenuItem => 'マイページ';

  @override
  String get profilePageTitle => 'マイページ';

  @override
  String get profileSectionAccount => 'アカウント';

  @override
  String get profileSectionVip => '⭐ VIP';

  @override
  String get profileEmailLabel => 'メール';

  @override
  String get profileEmailVerifiedLabel => '確認済み';

  @override
  String get profileEmailUnverifiedLabel => '未確認';

  @override
  String profileVipActiveUntil(Object date) {
    return 'VIP 有効期限: $date';
  }

  @override
  String get profileVipInactive => 'VIP 未契約';

  @override
  String get profileDisplayNameLabel => '表示名';

  @override
  String get profileSaveDisplayName => '表示名を保存';

  @override
  String get profileDisplayNameSaved => '表示名を保存しました';

  @override
  String get profileChangePasswordTile => 'パスワード変更';

  @override
  String get profileChangePasswordTitle => 'パスワード変更';

  @override
  String get profileNewPasswordLabel => '新しいパスワード（6 文字以上）';

  @override
  String get profileConfirmPasswordLabel => 'パスワード確認';

  @override
  String get profilePasswordMismatch => 'パスワードが一致しません';

  @override
  String get profilePasswordUpdated => 'パスワードを更新しました';

  @override
  String get profileActivationTile => '有効化コード';

  @override
  String get activationPageTitle => 'VIP を有効化';

  @override
  String get activationCodeLabel => '有効化コード';

  @override
  String get activationRedeemButton => '適用';

  @override
  String get activationRedeemSuccess => 'VIP を有効化しました';

  @override
  String get activationHelpFallback => '運営に連絡して有効化コードを取得してください。';

  @override
  String get activationCodeEmpty => 'コードを入力してください';

  @override
  String get activationErrorNotFound => 'コードが無効です';

  @override
  String get activationErrorUsed => 'このコードは使用済みです';

  @override
  String get activationErrorExpired => 'コードの期限が切れています';

  @override
  String get authForgotPasswordButton => 'パスワードをお忘れですか？';

  @override
  String get authForgotPasswordTitle => 'パスワード再設定';

  @override
  String get authForgotPasswordHint => '再設定用のリンクをメールでお送りします。';

  @override
  String get authResetEmailSent => 'メールのリンクをご確認ください';

  @override
  String get homeMoreSectionPreferences => '設定';

  @override
  String get homeMoreSectionTools => 'ツール';

  @override
  String get homeMoreSectionAbout => '情報';

  @override
  String get expenseLastEditedByYou => '最終編集: あなた';

  @override
  String expenseLastEditedByUser(Object userIdPrefix) {
    return '最終編集 · 共同編集者 $userIdPrefix';
  }

  @override
  String get auditActionDeleteTrip => '旅程を削除';

  @override
  String get auditActionRestoreTrip => 'ゴミ箱から旅程を復元';

  @override
  String get auditActionDeleteExpense => '支出を削除';

  @override
  String get auditActionRestoreExpense => '支出を復元';

  @override
  String auditActionUnknown(Object action) {
    return '操作: $action';
  }

  @override
  String get backupCsvLabel => 'CSV';

  @override
  String get backupShareSubjectTripCsv => '旅程の支出 CSV';

  @override
  String get exportSavedDialogTitle => 'ファイルを保存しました';

  @override
  String get exportSavedDialogBody => 'エクスポートが完了しました。共有シートからファイルに保存できます。';

  @override
  String get expenseListSortMenuTooltip => '並べ替え';

  @override
  String get expenseListSortDateDesc => '新しい順';

  @override
  String get expenseListSortAmountDesc => '金額 · 高い順';

  @override
  String get expenseListSortAmountAsc => '金額 · 低い順';

  @override
  String get expenseListFilteredEmptyTitle => '該当する支出がありません';

  @override
  String get expenseListFilteredEmptySubtitle => '検索やフィルタを変えるか、フィルタを解除してください。';

  @override
  String get expenseListClearFiltersButton => 'フィルタを解除';

  @override
  String get activeTripCardBadge => '実施中';

  @override
  String activeTripCardSpentLine(Object spent, Object budget) {
    return '支出 $spent · 予算 $budget';
  }

  @override
  String activeTripCardSpentLineNoBudget(Object spent) {
    return '支出 $spent';
  }

  @override
  String get activeTripCardOpenTrip => '旅程を開く';

  @override
  String get activeTripCardRecordExpense => '支出を記録';

  @override
  String get homeOngoingCarouselSemantic => '実施中の旅程です。横にスワイプして切り替えられます。';

  @override
  String get tripTabsOnboardingTitle => '各タブの役割';

  @override
  String get tripTabsOnboardingBody =>
      '概要：予算とペース。\n計画：メモ・持ち物・リマインダー。\nメンバー別：負担額と精算の提案。\n日別：日次合計、棒グラフの推移、および下の人×日マトリクス。\nヒント：右上の ⋮ からエクスポートなど。';

  @override
  String get tripTabsOnboardingGotIt => '了解';

  @override
  String dataSelfCheckIssueLine(
    Object title,
    Object expenseAmount,
    Object allocAmount,
  ) {
    return '$title: 合計 $expenseAmount、按分の合計 $allocAmount';
  }

  @override
  String get exportCsvMenuItem => 'CSV をエクスポート';

  @override
  String get tripDetailJumpMatrixMenuItem => '費用マトリクス（日別タブ下部）';

  @override
  String get profileCloudFeaturesTitle => 'クラウドと共同編集';

  @override
  String get profileCloudFeaturesBody =>
      'ログインしてメール確認後：端末間の同期、招待コードでの共有（VIP）、JSON バックアップと組み合わせた保管が可能です。\n表示名を設定すると、共同編集者が最終編集者を分かりやすく確認できます。';

  @override
  String expenseLastEditedByDisplayName(Object name) {
    return '最終編集: $name';
  }

  @override
  String get expenseLastEditedByCollaboratorAnonymous => '最終編集: 他のログイン中メンバー';

  @override
  String byDayHeatmapCellSemantics(Object dayLabel, Object amount) {
    return '$dayLabel、支出 $amount';
  }

  @override
  String get shortcutRecordExpenseTitle => '支出を記録';

  @override
  String get joinTripSuccessDialogTitle => '参加しました';

  @override
  String get joinTripSuccessDialogBody =>
      '旅程がリストに表示されます。表示されない場合は更新するかアプリを開き直してください。';
}
