// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '旅行预算';

  @override
  String get languageLabel => '语言';

  @override
  String get themeModeLabel => '主题';

  @override
  String get themeModeSystem => '跟随系统';

  @override
  String get themeModeLight => '浅色';

  @override
  String get themeModeDark => '深色';

  @override
  String get languageName_zhHans => '简体中文';

  @override
  String get languageName_zhHant => '繁體中文';

  @override
  String get languageName_en => '英文';

  @override
  String get languageName_ja => '日文';

  @override
  String tripDayLabel(Object dayNum, Object monthDay) {
    return '第$dayNum天 · $monthDay';
  }

  @override
  String tripRangeLabel(Object endDate, Object startDate) {
    return '$startDate — $endDate';
  }

  @override
  String tripCardLine(Object days, Object tripRange) {
    return '$days 天 · $tripRange';
  }

  @override
  String get currencyLabel_CNY => '人民币（CNY）';

  @override
  String get currencyLabel_USD => '美元（USD）';

  @override
  String get currencyLabel_EUR => '欧元（EUR）';

  @override
  String get currencyLabel_JPY => '日元（JPY）';

  @override
  String get currencyLabel_HKD => '港币（HKD）';

  @override
  String get expenseCategory_transport => '交通';

  @override
  String get expenseCategory_food => '餐饮';

  @override
  String get expenseCategory_lodging => '住宿';

  @override
  String get expenseCategory_ticket => '门票';

  @override
  String get expenseCategory_shopping => '购物';

  @override
  String get expenseCategory_entertainment => '娱乐';

  @override
  String get expenseCategory_snacks => '零食饮料';

  @override
  String get expenseCategory_medical => '医疗';

  @override
  String get expenseCategory_communication => '通讯流量';

  @override
  String get expenseCategory_other => '其他';

  @override
  String get backupJsonLabel => '备份 JSON';

  @override
  String get backupShareSubjectTrip => '旅行预算行程备份';

  @override
  String get onboardingWelcomeTitle => '嗨，欢迎上车';

  @override
  String get onboardingWelcomeMessage =>
      '第一次来？我们会用和真界面同款布局的迷你演示，带着你走一圈：行程 → 成员 → 记一笔 → 明细。';

  @override
  String get onboardingLaterButton => '稍后';

  @override
  String get onboardingWalkthroughButton => '看演示';

  @override
  String get tripImportDefaultName => '导入的行程';

  @override
  String get closeButton => '关闭';

  @override
  String get cancelButton => '取消';

  @override
  String get deleteButton => '删除';

  @override
  String get tripNotFound => '行程不存在';

  @override
  String get expenseEditTitle => '编辑支出';

  @override
  String get expenseNewTitle => '记一笔';

  @override
  String get expenseDescriptionEmptyToast => '请填写说明';

  @override
  String get expenseAmountInvalidToast => '请输入有效金额';

  @override
  String get expensePayerRequiredToast => '请选择付款人';

  @override
  String get expensePayerUnselectedHint => '未选择';

  @override
  String get expenseSplitMembersEmptyToast => '请至少选择一名分摊成员';

  @override
  String get expenseDeleteDialogTitle => '删除支出';

  @override
  String get expenseDeleteDialogContent => '确定删除这笔记录？';

  @override
  String get expenseMembersEmptyState => '请先添加成员';

  @override
  String get expenseAmountLabel => '金额';

  @override
  String get expenseTitleLabel => '说明';

  @override
  String get expenseTitleHint => '午餐、打车…';

  @override
  String get expenseTitleOptionalHint => '说明（可选）';

  @override
  String get expenseUntitledFallback => '未命名支出';

  @override
  String get expenseCategoryLabel => '分类';

  @override
  String get expenseDayDropdownLabel => '发生日（行程内）';

  @override
  String get expensePayerDropdownLabel => '付款人';

  @override
  String get expenseSplitMethodLabel => '分摊方式';

  @override
  String get expenseSplitAllLabel => '全员';

  @override
  String get expenseSplitSelectedLabel => '指定';

  @override
  String get expenseSplitSingleLabel => '单人';

  @override
  String get expenseSingleSplitHint => '这笔仅由付款人承担';

  @override
  String get expenseSelectedMembersHint => '选择参与分摊的成员';

  @override
  String get expenseSplitPreviewTitle => '分摊预览';

  @override
  String get expenseSplitPreviewExpandButton => '展开';

  @override
  String get expenseSplitPreviewCollapseButton => '收起';

  @override
  String get expenseSplitPreviewSelectMembersHint => '请选择分摊成员以生成预览';

  @override
  String get expenseSplitPreviewEmptyHint => '暂无可预览的分摊数据';

  @override
  String get expenseSplitPreviewTotalLabel => '合计';

  @override
  String expenseSplitPreviewOthers(Object count) {
    return '其余 $count 人';
  }

  @override
  String get expenseSplitPreviewTotalMismatchHint => '分摊合计与支出金额不一致';

  @override
  String get saveExpenseButtonEditLabel => '保存';

  @override
  String get saveExpenseButtonNewLabel => '保存记录';

  @override
  String get expenseListTitle => '支出明细';

  @override
  String get expenseListSearchHint => '按说明搜索';

  @override
  String get expenseListDayFilterLabel => '按天筛选';

  @override
  String get emptyExpenseListTitle => '暂无支出';

  @override
  String get emptyExpenseListSubtitle => '使用底部「记一笔」添加第一条记录。';

  @override
  String get addExpenseBottomNavLabel => '记一笔';

  @override
  String get pleaseAddMembersFirst => '请先添加成员';

  @override
  String get overviewTitle => '行程节奏';

  @override
  String get overviewSpentLabel => '已花费';

  @override
  String get overviewSpentByDayTitle => '每日花费（截至今天）';

  @override
  String get overviewTripNotStartedYet => '行程尚未开始';

  @override
  String get overviewViewMembersTooltip => '查看成员明细';

  @override
  String overviewMembersDialogTitle(Object dayLabel) {
    return '$dayLabel 成员花费';
  }

  @override
  String get overviewNoMembersData => '暂无成员花费数据';

  @override
  String get overviewCollapseDailyButton => '收起';

  @override
  String get overviewExpandDailyButton => '展开全部...';

  @override
  String get overviewTotalBudgetLabel => '总预算';

  @override
  String get overviewRemainingLabel => '剩余';

  @override
  String get overviewBudgetSectionTitle => '预算状态';

  @override
  String get overviewDaysLabel => '天数';

  @override
  String get overviewMembersLabel => '成员';

  @override
  String get overviewCategoryStatsTitle => '分类统计';

  @override
  String get overviewNoCategoryData => '暂无分类数据';

  @override
  String overviewCategorySharePercent(Object percent) {
    return '$percent%';
  }

  @override
  String get overviewExtraStatsTitle => '更多统计';

  @override
  String get overviewAvgPerMemberLabel => '人均花费';

  @override
  String get overviewAvgPerSpentDayLabel => '有花费日均值';

  @override
  String get overviewRecordedExpensesCountLabel => '记录笔数';

  @override
  String get overviewTopSpendingDayLabel => '花费最高日';

  @override
  String get overviewTodaySpentLabel => '今日花费';

  @override
  String get overviewLargestExpenseLabel => '最大单笔';

  @override
  String get overviewBudgetUsedPercentLabel => '预算已使用';

  @override
  String get overviewSpendingPaceLabel => '消费节奏';

  @override
  String get overviewPaceCompareTitle => '节奏对比';

  @override
  String get overviewTimeProgressLabel => '时间';

  @override
  String get overviewBudgetProgressLabel => '预算';

  @override
  String overviewPaceFasterLabel(Object percent) {
    return '比行程进度快 $percent%';
  }

  @override
  String overviewPaceSlowerLabel(Object percent) {
    return '比行程进度慢 $percent%';
  }

  @override
  String get overviewSuggestionTitle => '建议人均/天额度（栅格均分）';

  @override
  String get overviewHintTitle => '提示';

  @override
  String get overviewHintBody =>
      '「矩阵」是人×天表格：每格上方为成员当天实际垫付，下方为当天分摊份额，底色对比二者；表头下另有「当日支出」行。设置总预算后，分摊行超过建议人均天额度会叠加浅色提示。';

  @override
  String get byPersonSettlementHintTitle => '结算建议';

  @override
  String get byPersonHideSettlementButton => '收起';

  @override
  String get byPersonShowSettlementButton => '展开';

  @override
  String get byPersonCopySettlementButton => '复制';

  @override
  String get byPersonSettlementCopiedToast => '已复制结算建议';

  @override
  String byPersonSettlementTransferLine(
    Object fromName,
    Object toName,
    Object amount,
  ) {
    return '$fromName 向 $toName 支付 $amount';
  }

  @override
  String byPersonPaidLabel(Object amount) {
    return '已付：$amount';
  }

  @override
  String byPersonShouldShareLabel(Object amount) {
    return '应分摊：$amount';
  }

  @override
  String byPersonSplitMembersLabel(Object names) {
    return '分摊成员：$names';
  }

  @override
  String get byPersonRolePaidAndShared => '已付且参与分摊';

  @override
  String get byPersonRolePaidOnly => '仅付款';

  @override
  String get byPersonRoleSharedOnly => '仅分摊';

  @override
  String byPersonNetReceivableLabel(Object amount) {
    return '应收：$amount';
  }

  @override
  String byPersonNetPayableLabel(Object amount) {
    return '应付：$amount';
  }

  @override
  String get byPersonNetSettledLabel => '已结清';

  @override
  String byPersonSettlementCopyTitle(Object tripName) {
    return '$tripName 结算建议';
  }

  @override
  String byPersonPercentLine(Object percent) {
    return '$percent% 占本行程已记支出';
  }

  @override
  String get byDaySortLabel => '明细排序';

  @override
  String get byDaySortAmountDesc => '金额从高到低';

  @override
  String get byDaySortAmountAsc => '金额从低到高';

  @override
  String get byDaySortLatestFirst => '最新优先';

  @override
  String get byDayFilterCategoryLabel => '分类筛选';

  @override
  String get byDayFilterAllOption => '全部';

  @override
  String get byDayFilterPayerLabel => '付款人筛选';

  @override
  String get byDayNoMatchingExpenses => '没有符合筛选条件的支出';

  @override
  String byDaySplitMembersLabel(Object names) {
    return '分摊成员：$names';
  }

  @override
  String get matrixTableTitle => '人 × 天';

  @override
  String get matrixTableIntro =>
      '每格第一行：该成员当天作为付款人垫付的金额；第二行：当天分摊份额。底色表示二者对比。日期列下方一行汇总当天记一笔总额。';

  @override
  String matrixBudgetHintLine(Object moneyText) {
    return '预算参考：人均每天约 $moneyText · 分摊行超出时叠加浅色提示';
  }

  @override
  String get matrixNoBudgetTableHint => '未设行程总预算时仅显示「垫付 vs 分摊」底色对比。';

  @override
  String get matrixLegendPaidShort => '垫付';

  @override
  String get matrixLegendShareShort => '分摊';

  @override
  String get matrixLegendBalanced => '垫付 = 分摊';

  @override
  String get matrixLegendPaidMore => '垫付多于分摊';

  @override
  String get matrixLegendShareMore => '分摊高于垫付';

  @override
  String get matrixStatSummaryTitle => '摘要';

  @override
  String matrixStatMismatchCells(Object count) {
    return '有 $count 个人×天格子：垫付合计 ≠ 分摊';
  }

  @override
  String matrixStatBudgetProgress(Object budgetPct, Object timePct) {
    return '预算已用 $budgetPct% · 行程时间已过 $timePct%';
  }

  @override
  String get matrixStatNoBudgetForProgress => '设置行程总预算后，可对照时间与花费节奏。';

  @override
  String get matrixDayBillsRowLabel => '当日支出';

  @override
  String get matrixCornerLabel => '人 \\ 天';

  @override
  String matrixScrollAlignText(Object firstDayLabel) {
    return '第 1 天即本行程首日（$firstDayLabel）。';
  }

  @override
  String get tripMembersTitle => '同行成员';

  @override
  String get cannotRemoveMemberReferencedContent => '该成员仍在支出中被引用，无法删除';

  @override
  String get tripMustKeepAtLeastOneMemberError => '至少保留一名成员才能记账';

  @override
  String get removeMemberDialogTitle => '移除成员';

  @override
  String confirmRemoveMemberContent(Object personName) {
    return '确定移除「$personName」？';
  }

  @override
  String get removeMemberButtonLabel => '移除';

  @override
  String get addMemberBottomNavLabel => '添加成员';

  @override
  String get addMemberDialogTitle => '新成员';

  @override
  String get memberNameFieldLabel => '称呼';

  @override
  String get memberNameFieldHint => '例如：小王';

  @override
  String get addMemberDialogAddButtonLabel => '添加';

  @override
  String addMemberFailedSnack(Object error) {
    return '添加失败：$error';
  }

  @override
  String get defaultMemberName => '我';

  @override
  String get tripNameEmptyToast => '请填写行程名称';

  @override
  String get tripDateRangePickToast => '请选择日期区间';

  @override
  String get tripEndBeforeStartToast => '结束日期不能早于开始';

  @override
  String get tripBudgetInvalidToast => '预算金额格式不正确';

  @override
  String get tripMembersEmptyToast => '请至少填写一名同行人员';

  @override
  String get tripFormEditTitle => '编辑行程';

  @override
  String get tripFormNewTitle => '新建行程';

  @override
  String get tripNameLabel => '行程名称';

  @override
  String get tripNameHintExample => '例如 · 京都春日';

  @override
  String get tripDateSectionTitle => '行程日期';

  @override
  String get tripDatePickHint => '点击选择';

  @override
  String get currencyPickerLabel => '币种';

  @override
  String get totalBudgetOptionalLabel => '总预算（可选）';

  @override
  String get totalBudgetOptionalHint => '留空则只统计支出';

  @override
  String get tripMembersSectionTitle => '同行人员';

  @override
  String tripMemberFieldLabel(Object index) {
    return '成员 $index';
  }

  @override
  String get saveTripButtonEditLabel => '保存';

  @override
  String get createAndEnterButtonLabel => '创建并进入';

  @override
  String get exportBackupSavedSnack => '已保存备份文件';

  @override
  String exportFailedSnack(Object error) {
    return '导出失败: $error';
  }

  @override
  String errorCenterText(Object error) {
    return '错误: $error';
  }

  @override
  String get tripNotFoundOrDeletedMessage => '行程不存在或已删除';

  @override
  String get returnButtonLabel => '返回';

  @override
  String get ledgerTooltip => '支出明细';

  @override
  String get exportJsonTooltip => '导出备份';

  @override
  String get membersTooltip => '成员';

  @override
  String get editTripTooltip => '编辑行程';

  @override
  String get overviewTabLabel => '总览';

  @override
  String get byPersonTabLabel => '按人';

  @override
  String get byDayTabLabel => '按天';

  @override
  String get matrixTabLabel => '矩阵';

  @override
  String selectedTripsTitle(Object count) {
    return '已选 $count 项';
  }

  @override
  String get exitMultiSelectTooltip => '退出多选';

  @override
  String get selectAllButton => '全选';

  @override
  String get exportSelectedTooltip => '导出所选';

  @override
  String get importTripsMenuItem => '导入备份';

  @override
  String get multiExportBackupMenuItem => '导出备份';

  @override
  String get moreActionsMenuItem => '更多功能';

  @override
  String get aboutMenuItem => '关于';

  @override
  String get donateMenuItem => '捐赠 / 支持';

  @override
  String get aboutDialogTitle => '关于';

  @override
  String get aboutDialogContent =>
      '旅行预算\n\n在本地记录旅行支出，按人、按天查看分摊。数据保存在本设备；备份为 JSON 文件，由你自行保存与分享。';

  @override
  String get donateDialogTitle => '捐赠 / 支持';

  @override
  String get donateDialogContent =>
      '感谢使用「旅行预算」。若你愿意支持持续改进，欢迎在应用商店留下评价，或把应用推荐给需要记账、分摊旅费的朋友。';

  @override
  String loadTripsFailed(Object error) {
    return '加载失败: $error';
  }

  @override
  String get emptyTripsTitle => '还没有行程';

  @override
  String get emptyTripsSubtitle => '使用屏幕底部的「新建行程」添加第一站，\n行程里再记支出、看分摊。';

  @override
  String get newTripButtonLabel => '新建行程';

  @override
  String get tripListSearchHint => '搜索行程';

  @override
  String get tripListSortLabel => '行程排序';

  @override
  String get tripListSortRecentlyUpdated => '最近更新';

  @override
  String get tripListSortStartDate => '出发日期';

  @override
  String get tripListSortBudgetRisk => '预算风险';

  @override
  String get exportTripsNoSelectionPrompt => '请先选择要导出的行程';

  @override
  String importTripsSuccess(Object count) {
    return '已导入 $count 个行程';
  }

  @override
  String importTripsFailed(Object error) {
    return '导入失败：$error';
  }

  @override
  String exportTripsFailed(Object error) {
    return '导出失败：$error';
  }

  @override
  String get deleteTripDialogTitle => '删除行程';

  @override
  String get deleteTripDialogContent => '将删除本行程下所有支出与成员，且不可恢复。';

  @override
  String tripCardUsedLabel(Object amount) {
    return '已用 $amount';
  }

  @override
  String tripCardBudgetLabel(Object amount) {
    return '预算 $amount';
  }

  @override
  String tripCardPerMemberLabel(Object amount) {
    return '人均 $amount';
  }

  @override
  String tripCardDailyRemainingBudgetLabel(Object amount) {
    return '剩余可用/天 $amount';
  }

  @override
  String get tripCardMemberActualSpendTitle => '成员实际消费';

  @override
  String tripCardMoreMembersHint(Object count) {
    return '还有 $count 位成员';
  }

  @override
  String get tripCardCollapseMembersButton => '收起';

  @override
  String tripCardMemberSummaryTitle(Object name) {
    return '$name 近期摘要';
  }

  @override
  String tripCardMemberSummaryPaidLabel(Object amount) {
    return '近期付款合计：$amount';
  }

  @override
  String get tripCardMemberSummaryEmpty => '暂无近期记录';

  @override
  String tripCardRecordedLabel(Object amount) {
    return '已记 $amount';
  }

  @override
  String get tripCardQuickLedger => '支付明细';

  @override
  String get tripCardQuickEdit => '编辑详情';

  @override
  String get tripCardQuickMembers => '成员';

  @override
  String get tripCardStatsExpandTitle => '预算与明细';

  @override
  String get importDiagnosticsTitle => '导入诊断';

  @override
  String get importDiagnosticsReady => '可导入';

  @override
  String get importDiagnosticsBlocked => '当前文件无法导入';

  @override
  String importDiagnosticsSummaryTrips(Object count) {
    return '行程：$count';
  }

  @override
  String importDiagnosticsSummaryPersons(Object count) {
    return '成员：$count';
  }

  @override
  String importDiagnosticsSummaryExpenses(Object count) {
    return '支出：$count';
  }

  @override
  String importDiagnosticsSummaryAllocations(Object count) {
    return '分摊：$count';
  }

  @override
  String get importDiagnosticsAutoFixApplied => '已自动修复可恢复问题';

  @override
  String get importDiagnosticsNoAutoFix => '无需自动修复';

  @override
  String get importDiagnosticsIssuesTitle => '诊断详情';

  @override
  String get importDiagnosticsNoIssues => '未发现问题';

  @override
  String get importDiagnosticsImportButton => '导入数据';

  @override
  String get importDiagnosticsImportDisabledButton => '需先修复后导入';

  @override
  String get importIssueInvalidJson => 'JSON 格式无效';

  @override
  String get importIssueInvalidRoot => '根结构无效';

  @override
  String get importIssueUnsupportedSchema => '不支持的 schema 版本';

  @override
  String get importIssueMissingTrips => '缺少 trips 数组';

  @override
  String get importIssueEmptyTrips => '未发现可导入行程';

  @override
  String get importIssueSkipInvalidTripItems => '已跳过无效行程条目';

  @override
  String get importIssueMissingTrip => '缺少 trip 对象';

  @override
  String get importIssueMissingCoreLists => '缺少 persons/expenses/allocations';

  @override
  String get importIssueFixTripName => '已自动补全行程名称';

  @override
  String get importIssueSkipInvalidPerson => '已跳过无效成员';

  @override
  String get importIssueFixSelectedToPayerOnly => '指定分摊异常，已改为仅付款人承担';

  @override
  String get importIssueNoValidPerson => '没有可用成员';

  @override
  String get importIssueNoRecoverableTrips => '没有可恢复行程';

  @override
  String get importIssueUnknown => '未知问题';

  @override
  String get tripCardOverSpeedBadge => '超速消费';

  @override
  String get tripCardSortByAmount => '按金额';

  @override
  String get tripCardSortByName => '按名字';

  @override
  String get overviewRemainingPerDayLabel => '剩余可用/天';

  @override
  String get trashMenuItem => '回收站';

  @override
  String get auditMenuItem => '最近变更';

  @override
  String get trashTitle => '回收站';

  @override
  String get trashEmpty => '回收站为空';

  @override
  String get restoreButton => '恢复';

  @override
  String get auditTitle => '最近变更';

  @override
  String get auditEmpty => '暂无变更记录';

  @override
  String get auditEmptySubtitle => '这里记录本设备上对行程、支出的删除与恢复操作。删除或恢复一项后，会在此显示一条记录。';

  @override
  String get trashEmptySubtitle => '已删除的行程和支出会暂存在这里一段时间，可在下方列表中恢复。';

  @override
  String get expenseQuickTemplateTitle => '快捷模板';

  @override
  String get byPersonFairnessTitle => '公平度排行';

  @override
  String get byDayHeatmapTitle => '日历热力';

  @override
  String get byDayTrendTitle => '每日趋势';

  @override
  String get byDayTrendHint => '柱高表示当日消费总额；点击柱子查看金额与笔数';

  @override
  String get byDayTrendAmountLegend => '支付总金额';

  @override
  String get byDayTrendCountLegend => '支付笔数';

  @override
  String byDayTrendPeakLabel(
    Object dayLabel,
    Object amountText,
    Object countText,
  ) {
    return '金额峰值：$dayLabel · $amountText · 笔数峰值 $countText';
  }

  @override
  String get byDayTrendTapHint => '点击图表查看当日总金额与支付笔数；再次点击同一天或长按可清除';

  @override
  String get byDayTrendYAxisLabel => '纵轴：金额';

  @override
  String get byDayTrendXAxisLabel => '横轴：日期';

  @override
  String byDayTrendDayDetail(
    Object dayLabel,
    Object amountText,
    Object countText,
  ) {
    return '$dayLabel · $amountText · $countText 笔';
  }

  @override
  String get overviewLargestExpenseAttributionLabel => '最大单笔归因';

  @override
  String overviewCategoryAnomalyText(Object category, Object percent) {
    return '本次行程 Top1 分类「$category」比历史均值高 $percent%';
  }

  @override
  String get dataSelfCheckTooltip => '数据自检';

  @override
  String get dataSelfCheckTitle => '数据一致性检查';

  @override
  String get dataSelfCheckPassed => '分摊数据一致';

  @override
  String get bulkChangeCategory => '批量改分类';

  @override
  String get bulkChangePayer => '批量改付款人';

  @override
  String get opsSettingsMenuItem => '运维设置';

  @override
  String get opsSettingsTitle => '运维设置';

  @override
  String get backupFrequencyTitle => '自动备份频率';

  @override
  String get backupFrequencyHint => '设置自动备份执行间隔';

  @override
  String get userFacingNetworkError => '网络异常，请检查连接后重试。';

  @override
  String get syncSectionTitle => '云端同步';

  @override
  String get syncLastSuccessNever => '本设备尚未成功完成过云端同步。';

  @override
  String syncLastSuccessAt(Object dateTime) {
    return '上次云端同步成功：$dateTime';
  }

  @override
  String get syncNowButton => '立即同步';

  @override
  String get syncUnavailableNotConfigured =>
      '当前构建未配置 Supabase（缺少 dart-define）。';

  @override
  String get syncUnavailableNeedSignIn => '登录后即可与云端同步。';

  @override
  String get syncUnavailableNeedEmailVerify => '请先完成邮箱验证以启用云端同步。';

  @override
  String get syncCompletedSnack => '云端同步已完成。';

  @override
  String get syncFailedSnack => '云端同步未完成，请检查网络后重试。';

  @override
  String get performancePanelTitle => 'Build 次数面板';

  @override
  String get performancePanelEmpty => '暂无构建统计';

  @override
  String get tripCardSortMenuTooltip => '成员排序';

  @override
  String get byDayResetFilters => '重置';

  @override
  String get tripCardRiskLow => '低';

  @override
  String get tripCardRiskMedium => '中';

  @override
  String get tripCardRiskHigh => '高';

  @override
  String tripCardRiskLabel(Object level) {
    return '风险：$level';
  }

  @override
  String get importDiagnosticsImportFixedButton => '使用修复结果导入';

  @override
  String get emptyStateActionHint => '可尝试调整筛选条件或新增记录。';

  @override
  String get planTabLabel => '规划';

  @override
  String get planPackingTitle => '出行物品';

  @override
  String planPackingCountLabel(Object count) {
    return '物品 $count';
  }

  @override
  String get planPackingEmpty => '暂无物品';

  @override
  String get planPackingRequired => '必带';

  @override
  String get planPackingNote => '备注';

  @override
  String get planAddPacking => '添加物品';

  @override
  String get planEditPacking => '编辑物品';

  @override
  String get planChecklistTitle => '检查清单';

  @override
  String planChecklistCountLabel(Object count) {
    return '清单 $count';
  }

  @override
  String get planChecklistEmpty => '暂无清单项';

  @override
  String get planAddChecklist => '添加清单项';

  @override
  String get planEditChecklist => '编辑清单项';

  @override
  String get planSetReminder => '设置提醒';

  @override
  String get planReminderNotSet => '未设置提醒';

  @override
  String planReminderAt(Object timeText) {
    return '提醒时间：$timeText';
  }

  @override
  String get planDefaultReminderEnabled => '清单提醒';

  @override
  String planDefaultReminderAt(Object timeText) {
    return '提醒时间：$timeText';
  }

  @override
  String get planByDayTitle => '每日计划';

  @override
  String get planMasterTitle => '行程计划';

  @override
  String get planEditingStatusEditing => '编辑中';

  @override
  String get planEditingStatusSaved => '已自动保存';

  @override
  String get planTravelDateTimeLabel => '日期时间';

  @override
  String get planTravelDateTimeNotSet => '未设置';

  @override
  String get planTravelPickDateTime => '设置';

  @override
  String get planTravelClearDateTime => '清除';

  @override
  String get planViewAllDaysButton => '查看';

  @override
  String get planViewAllDaysTitle => '全部计划';

  @override
  String planDayNotesCountLabel(Object count) {
    return '每日笔记 $count';
  }

  @override
  String get planDayEmpty => '当天暂无安排';

  @override
  String get planEditDayText => '编辑';

  @override
  String get planDayHint => '填写当天安排...';

  @override
  String get planAddImage => '添加本地图片';

  @override
  String get planNoImages => '暂无图片';

  @override
  String get planImageMissing => '文件失效';

  @override
  String get planRemoveImage => '移除图片';

  @override
  String get planImageNoCloudHint => '图片仅保存在本机，不会同步给其他同行人。';

  @override
  String get planTodayCardTitle => '当天行程';

  @override
  String get planTodayLabel => '当天安排';

  @override
  String get planFirstDayLabel => '首日安排';

  @override
  String get planTripEndedGreeting => '行程已结束，祝你旅途回味常新。';

  @override
  String planOptionalItemsHint(Object count) {
    return '还有 $count 项非必带物品已折叠，不进入检查清单';
  }

  @override
  String get planBatchAddPacking => '快速录入';

  @override
  String planPackingNameField(Object index) {
    return '物品 $index';
  }

  @override
  String get planTravelGlobalSectionTitle => '出行方式';

  @override
  String get planTravelGlobalIntro => '适用于整段行程（与下方按天笔记无关）。';

  @override
  String get planTravelOutboundTitle => '去程';

  @override
  String get planTravelReturnTitle => '回程';

  @override
  String get planTravelMode_plane => '飞机';

  @override
  String get planTravelMode_high_speed_rail => '高铁';

  @override
  String get planTravelMode_train => '火车';

  @override
  String get planTravelMode_self_drive => '自驾';

  @override
  String get planTravelMode_tour_group => '跟团';

  @override
  String get planTravelMode_other => '其他';

  @override
  String get planTravelModeNotSet => '未选择';

  @override
  String get planNotificationReminderHint => '需要清单提醒时，请在系统中允许本应用发送通知。';

  @override
  String planImagesOnlySummary(Object count) {
    return '含 $count 张图片';
  }

  @override
  String importDiagnosticsSummaryPlanPacking(Object count) {
    return '计划-物品：$count';
  }

  @override
  String importDiagnosticsSummaryPlanChecklist(Object count) {
    return '计划-清单：$count';
  }

  @override
  String importDiagnosticsSummaryPlanDays(Object count) {
    return '计划-天安排：$count';
  }

  @override
  String importDiagnosticsSummaryPlanImages(Object count) {
    return '计划-图片：$count';
  }

  @override
  String get authPageTitle => '账号';

  @override
  String get authConfigMissingHint =>
      '未配置 Supabase，请使用 SUPABASE_URL 和 SUPABASE_ANON_KEY 启动。';

  @override
  String get authLoginTab => '登录';

  @override
  String get authRegisterTab => '注册';

  @override
  String get authEmailLabel => '邮箱';

  @override
  String get authPasswordLabel => '密码（至少 6 位）';

  @override
  String get authRegisterSuccessCheckEmail => '注册成功，请前往邮箱完成验证。';

  @override
  String get authRateLimitExceeded => '邮件发送过于频繁，请稍后再试。';

  @override
  String get authInvalidCredentials => '邮箱或密码不正确。';

  @override
  String authFailed(Object error) {
    return '认证失败：$error';
  }

  @override
  String get authEmailVerifyRequiredHint => '完成邮箱验证后才会开启云端同步。';

  @override
  String get loginRequired => '请先登录';

  @override
  String get emailVerifyRequired => '请先完成邮箱验证';

  @override
  String get inviteCodeCreatedTitle => '邀请码已生成';

  @override
  String inviteCodeCopiedBody(Object code) {
    return '邀请码：$code\n\n已复制到剪贴板。';
  }

  @override
  String createInviteFailed(Object error) {
    return '生成邀请码失败：$error';
  }

  @override
  String get shareTripMenuItem => '分享行程';

  @override
  String get joinTripMenuItem => '加入行程';

  @override
  String get joinTripDialogTitle => '加入行程';

  @override
  String get joinTripCodeHint => '输入邀请码';

  @override
  String get joinButton => '加入';

  @override
  String get tripJoinedSyncing => '已加入行程，正在同步...';

  @override
  String get joinTripProgressMessage => '正在加入行程并同步…';

  @override
  String get joinTripSuccessSnack => '已加入行程，同步完成。';

  @override
  String get homeProfileTooltip => '个人中心';

  @override
  String get homeSettingsTooltip => '设置';

  @override
  String get homeSyncTooltip => '同步与备份';

  @override
  String get homeSyncSheetTitle => '同步与备份';

  @override
  String get homeSettingsSheetTitle => '设置';

  @override
  String joinFailed(Object error) {
    return '加入失败：$error';
  }

  @override
  String get joinInviteCodeNotFound => '邀请码不存在';

  @override
  String get joinInviteInvalidData => '邀请码数据无效';

  @override
  String get joinInviteAlreadyUsed => '该邀请码已被他人使用。';

  @override
  String get joinInviteExpired => '该邀请已过期。';

  @override
  String get joinTripAlreadyMember => '你已在该行程中。';

  @override
  String get loginRegisterMenuItem => '登录 / 注册';

  @override
  String get logoutMenuItem => '退出登录';

  @override
  String get loggedOutToast => '已退出登录';

  @override
  String logoutFailed(Object error) {
    return '退出失败：$error';
  }

  @override
  String get logoutDialogTitle => '退出登录';

  @override
  String get logoutDialogBody => '将在本机退出当前账号。除非勾选下方选项，否则行程数据仍会保留在本机。';

  @override
  String get logoutDeleteLocalCheckboxLabel => '同时删除本机该账号的本地数据库';

  @override
  String get logoutConfirmButton => '退出登录';

  @override
  String get authSessionExpiredSnack => '登录已失效，数据仍在本机；重新登录后可继续同步云端。';

  @override
  String get tripShareVipRequired => '分享行程或使用邀请码加入需要 VIP。';

  @override
  String get profileMenuItem => '个人中心';

  @override
  String get profilePageTitle => '个人中心';

  @override
  String get profileSectionAccount => '账号';

  @override
  String get profileSectionVip => '⭐ VIP';

  @override
  String get profileEmailLabel => '邮箱';

  @override
  String get profileEmailVerifiedLabel => '已验证';

  @override
  String get profileEmailUnverifiedLabel => '未验证';

  @override
  String profileVipActiveUntil(Object date) {
    return 'VIP 有效期至 $date';
  }

  @override
  String get profileVipInactive => '未开通 VIP';

  @override
  String get profileDisplayNameLabel => '显示名称';

  @override
  String get profileSaveDisplayName => '保存显示名称';

  @override
  String get profileDisplayNameSaved => '已保存显示名称';

  @override
  String get profileChangePasswordTile => '修改密码';

  @override
  String get profileChangePasswordTitle => '修改密码';

  @override
  String get profileNewPasswordLabel => '新密码（至少 6 位）';

  @override
  String get profileConfirmPasswordLabel => '确认密码';

  @override
  String get profilePasswordMismatch => '两次密码不一致';

  @override
  String get profilePasswordUpdated => '密码已更新';

  @override
  String get profileActivationTile => '激活码';

  @override
  String get activationPageTitle => '激活 VIP';

  @override
  String get activationCodeLabel => '激活码';

  @override
  String get activationRedeemButton => '兑换';

  @override
  String get activationRedeemSuccess => 'VIP 已激活';

  @override
  String get activationHelpFallback => '请联系运营方获取激活码。';

  @override
  String get activationCodeEmpty => '请输入激活码';

  @override
  String get activationErrorNotFound => '激活码无效';

  @override
  String get activationErrorUsed => '该激活码已使用';

  @override
  String get activationErrorExpired => '激活码已过期';

  @override
  String get authForgotPasswordButton => '忘记密码？';

  @override
  String get authForgotPasswordTitle => '重置密码';

  @override
  String get authForgotPasswordHint => '我们将向您的邮箱发送重置链接。';

  @override
  String get authResetEmailSent => '请查收邮件中的重置链接';

  @override
  String get homeMoreSectionPreferences => '偏好';

  @override
  String get homeMoreSectionTools => '工具';

  @override
  String get homeMoreSectionAbout => '关于';

  @override
  String get expenseLastEditedByYou => '最后由您编辑';

  @override
  String expenseLastEditedByUser(Object userIdPrefix) {
    return '最后编辑 · 协作者 $userIdPrefix';
  }

  @override
  String get auditActionDeleteTrip => '删除行程';

  @override
  String get auditActionRestoreTrip => '从回收站恢复行程';

  @override
  String get auditActionDeleteExpense => '删除消费';

  @override
  String get auditActionRestoreExpense => '恢复消费';

  @override
  String auditActionUnknown(Object action) {
    return '操作：$action';
  }

  @override
  String get backupCsvLabel => 'CSV';

  @override
  String get backupShareSubjectTripCsv => '行程支出 CSV';

  @override
  String get exportSavedDialogTitle => '已保存文件';

  @override
  String get exportSavedDialogBody => '导出已完成。若使用系统分享面板，可将文件存储到「文件」或其他应用。';

  @override
  String get expenseListSortMenuTooltip => '排序';

  @override
  String get expenseListSortDateDesc => '最新在前';

  @override
  String get expenseListSortAmountDesc => '金额 · 从高到低';

  @override
  String get expenseListSortAmountAsc => '金额 · 从低到高';

  @override
  String get expenseListFilteredEmptyTitle => '没有匹配的支出';

  @override
  String get expenseListFilteredEmptySubtitle => '试试调整搜索或筛选，或清除筛选查看全部。';

  @override
  String get expenseListClearFiltersButton => '清除筛选';

  @override
  String get activeTripCardBadge => '进行中';

  @override
  String activeTripCardSpentLine(Object spent, Object budget) {
    return '已花 $spent · 预算 $budget';
  }

  @override
  String activeTripCardSpentLineNoBudget(Object spent) {
    return '已花 $spent';
  }

  @override
  String get activeTripCardOpenTrip => '进入行程';

  @override
  String get activeTripCardRecordExpense => '记一笔';

  @override
  String get homeOngoingCarouselSemantic => '进行中的行程，左右滑动可切换。';

  @override
  String get tripTabsOnboardingTitle => '行程页各标签做什么';

  @override
  String get tripTabsOnboardingBody =>
      '总览：预算与节奏。\n规划：笔记、打包与提醒。\n按人：每人承担与建议结算。\n按天：每日汇总、柱状趋势图，以及下方的人×天费用矩阵。\n提示：可用右上角 ⋮ 菜单导出等更多操作。';

  @override
  String get tripTabsOnboardingGotIt => '知道了';

  @override
  String dataSelfCheckIssueLine(
    Object title,
    Object expenseAmount,
    Object allocAmount,
  ) {
    return '$title：账单总额 $expenseAmount，分摊明细合计 $allocAmount';
  }

  @override
  String get exportCsvMenuItem => '导出 CSV';

  @override
  String get tripDetailJumpMatrixMenuItem => '费用矩阵（按天页底部）';

  @override
  String get profileCloudFeaturesTitle => '云端与协作';

  @override
  String get profileCloudFeaturesBody =>
      '登录并验证邮箱后：多设备同步、邀请码分享行程（VIP）、与 JSON 备份配合更安全。\n在上方设置显示名，协作者即可看到是谁最后编辑了支出。';

  @override
  String expenseLastEditedByDisplayName(Object name) {
    return '最后由 $name 编辑';
  }

  @override
  String get expenseLastEditedByCollaboratorAnonymous => '最后由其他已登录协作者编辑';

  @override
  String byDayHeatmapCellSemantics(Object dayLabel, Object amount) {
    return '$dayLabel，支出 $amount';
  }

  @override
  String get shortcutRecordExpenseTitle => '记一笔';

  @override
  String get joinTripSuccessDialogTitle => '已加入行程';

  @override
  String get joinTripSuccessDialogBody => '已加入行程，同步完成。若列表未更新，可下拉刷新或重新打开应用。';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get appTitle => '旅行预算';

  @override
  String get languageLabel => '语言';

  @override
  String get themeModeLabel => '主题';

  @override
  String get themeModeSystem => '跟随系统';

  @override
  String get themeModeLight => '浅色';

  @override
  String get themeModeDark => '深色';

  @override
  String get languageName_zhHans => '简体中文';

  @override
  String get languageName_zhHant => '繁體中文';

  @override
  String get languageName_en => '英文';

  @override
  String get languageName_ja => '日文';

  @override
  String tripDayLabel(Object dayNum, Object monthDay) {
    return '第$dayNum天 · $monthDay';
  }

  @override
  String tripRangeLabel(Object endDate, Object startDate) {
    return '$startDate — $endDate';
  }

  @override
  String tripCardLine(Object days, Object tripRange) {
    return '$days 天 · $tripRange';
  }

  @override
  String get currencyLabel_CNY => '人民币（CNY）';

  @override
  String get currencyLabel_USD => '美元（USD）';

  @override
  String get currencyLabel_EUR => '欧元（EUR）';

  @override
  String get currencyLabel_JPY => '日元（JPY）';

  @override
  String get currencyLabel_HKD => '港币（HKD）';

  @override
  String get expenseCategory_transport => '交通';

  @override
  String get expenseCategory_food => '餐饮';

  @override
  String get expenseCategory_lodging => '住宿';

  @override
  String get expenseCategory_ticket => '门票';

  @override
  String get expenseCategory_shopping => '购物';

  @override
  String get expenseCategory_entertainment => '娱乐';

  @override
  String get expenseCategory_snacks => '零食饮料';

  @override
  String get expenseCategory_medical => '医疗';

  @override
  String get expenseCategory_communication => '通讯流量';

  @override
  String get expenseCategory_other => '其他';

  @override
  String get backupJsonLabel => '备份 JSON';

  @override
  String get backupShareSubjectTrip => '旅行预算行程备份';

  @override
  String get onboardingWelcomeTitle => '嗨，欢迎上车';

  @override
  String get onboardingWelcomeMessage =>
      '第一次来？我们会用和真界面同款布局的迷你演示，带着你走一圈：行程 → 成员 → 记一笔 → 明细。';

  @override
  String get onboardingLaterButton => '稍后';

  @override
  String get onboardingWalkthroughButton => '看演示';

  @override
  String get tripImportDefaultName => '导入的行程';

  @override
  String get closeButton => '关闭';

  @override
  String get cancelButton => '取消';

  @override
  String get deleteButton => '删除';

  @override
  String get tripNotFound => '行程不存在';

  @override
  String get expenseEditTitle => '编辑支出';

  @override
  String get expenseNewTitle => '记一笔';

  @override
  String get expenseDescriptionEmptyToast => '请填写说明';

  @override
  String get expenseAmountInvalidToast => '请输入有效金额';

  @override
  String get expensePayerRequiredToast => '请选择付款人';

  @override
  String get expensePayerUnselectedHint => '未选择';

  @override
  String get expenseSplitMembersEmptyToast => '请至少选择一名分摊成员';

  @override
  String get expenseDeleteDialogTitle => '删除支出';

  @override
  String get expenseDeleteDialogContent => '确定删除这笔记录？';

  @override
  String get expenseMembersEmptyState => '请先添加成员';

  @override
  String get expenseAmountLabel => '金额';

  @override
  String get expenseTitleLabel => '说明';

  @override
  String get expenseTitleHint => '午餐、打车…';

  @override
  String get expenseTitleOptionalHint => '说明（可选）';

  @override
  String get expenseUntitledFallback => '未命名支出';

  @override
  String get expenseCategoryLabel => '分类';

  @override
  String get expenseDayDropdownLabel => '发生日（行程内）';

  @override
  String get expensePayerDropdownLabel => '付款人';

  @override
  String get expenseSplitMethodLabel => '分摊方式';

  @override
  String get expenseSplitAllLabel => '全员';

  @override
  String get expenseSplitSelectedLabel => '指定';

  @override
  String get expenseSplitSingleLabel => '单人';

  @override
  String get expenseSingleSplitHint => '这笔仅由付款人承担';

  @override
  String get expenseSelectedMembersHint => '选择参与分摊的成员';

  @override
  String get expenseSplitPreviewTitle => '分摊预览';

  @override
  String get expenseSplitPreviewExpandButton => '展开';

  @override
  String get expenseSplitPreviewCollapseButton => '收起';

  @override
  String get expenseSplitPreviewSelectMembersHint => '请选择分摊成员以生成预览';

  @override
  String get expenseSplitPreviewEmptyHint => '暂无可预览的分摊数据';

  @override
  String get expenseSplitPreviewTotalLabel => '合计';

  @override
  String expenseSplitPreviewOthers(Object count) {
    return '其余 $count 人';
  }

  @override
  String get expenseSplitPreviewTotalMismatchHint => '分摊合计与支出金额不一致';

  @override
  String get saveExpenseButtonEditLabel => '保存';

  @override
  String get saveExpenseButtonNewLabel => '保存记录';

  @override
  String get expenseListTitle => '支出明细';

  @override
  String get expenseListSearchHint => '按说明搜索';

  @override
  String get expenseListDayFilterLabel => '按天筛选';

  @override
  String get emptyExpenseListTitle => '暂无支出';

  @override
  String get emptyExpenseListSubtitle => '使用底部「记一笔」添加第一条记录。';

  @override
  String get addExpenseBottomNavLabel => '记一笔';

  @override
  String get pleaseAddMembersFirst => '请先添加成员';

  @override
  String get overviewTitle => '行程节奏';

  @override
  String get overviewSpentLabel => '已花费';

  @override
  String get overviewSpentByDayTitle => '每日花费（截至今天）';

  @override
  String get overviewTripNotStartedYet => '行程尚未开始';

  @override
  String get overviewViewMembersTooltip => '查看成员明细';

  @override
  String overviewMembersDialogTitle(Object dayLabel) {
    return '$dayLabel 成员花费';
  }

  @override
  String get overviewNoMembersData => '暂无成员花费数据';

  @override
  String get overviewCollapseDailyButton => '收起';

  @override
  String get overviewExpandDailyButton => '展开全部...';

  @override
  String get overviewTotalBudgetLabel => '总预算';

  @override
  String get overviewRemainingLabel => '剩余';

  @override
  String get overviewBudgetSectionTitle => '预算状态';

  @override
  String get overviewDaysLabel => '天数';

  @override
  String get overviewMembersLabel => '成员';

  @override
  String get overviewCategoryStatsTitle => '分类统计';

  @override
  String get overviewNoCategoryData => '暂无分类数据';

  @override
  String overviewCategorySharePercent(Object percent) {
    return '$percent%';
  }

  @override
  String get overviewExtraStatsTitle => '更多统计';

  @override
  String get overviewAvgPerMemberLabel => '人均花费';

  @override
  String get overviewAvgPerSpentDayLabel => '有花费日均值';

  @override
  String get overviewRecordedExpensesCountLabel => '记录笔数';

  @override
  String get overviewTopSpendingDayLabel => '花费最高日';

  @override
  String get overviewTodaySpentLabel => '今日花费';

  @override
  String get overviewLargestExpenseLabel => '最大单笔';

  @override
  String get overviewBudgetUsedPercentLabel => '预算已使用';

  @override
  String get overviewSpendingPaceLabel => '消费节奏';

  @override
  String get overviewPaceCompareTitle => '节奏对比';

  @override
  String get overviewTimeProgressLabel => '时间';

  @override
  String get overviewBudgetProgressLabel => '预算';

  @override
  String overviewPaceFasterLabel(Object percent) {
    return '比行程进度快 $percent%';
  }

  @override
  String overviewPaceSlowerLabel(Object percent) {
    return '比行程进度慢 $percent%';
  }

  @override
  String get overviewSuggestionTitle => '建议人均/天额度（栅格均分）';

  @override
  String get overviewHintTitle => '提示';

  @override
  String get overviewHintBody =>
      '「矩阵」是人×天表格：每格上方为成员当天实际垫付，下方为当天分摊份额，底色对比二者；表头下另有「当日支出」行。设置总预算后，分摊行超过建议人均天额度会叠加浅色提示。';

  @override
  String get byPersonSettlementHintTitle => '结算建议';

  @override
  String get byPersonHideSettlementButton => '收起';

  @override
  String get byPersonShowSettlementButton => '展开';

  @override
  String get byPersonCopySettlementButton => '复制';

  @override
  String get byPersonSettlementCopiedToast => '已复制结算建议';

  @override
  String byPersonSettlementTransferLine(
    Object fromName,
    Object toName,
    Object amount,
  ) {
    return '$fromName 向 $toName 支付 $amount';
  }

  @override
  String byPersonPaidLabel(Object amount) {
    return '已付：$amount';
  }

  @override
  String byPersonShouldShareLabel(Object amount) {
    return '应分摊：$amount';
  }

  @override
  String byPersonSplitMembersLabel(Object names) {
    return '分摊成员：$names';
  }

  @override
  String get byPersonRolePaidAndShared => '已付且参与分摊';

  @override
  String get byPersonRolePaidOnly => '仅付款';

  @override
  String get byPersonRoleSharedOnly => '仅分摊';

  @override
  String byPersonNetReceivableLabel(Object amount) {
    return '应收：$amount';
  }

  @override
  String byPersonNetPayableLabel(Object amount) {
    return '应付：$amount';
  }

  @override
  String get byPersonNetSettledLabel => '已结清';

  @override
  String byPersonSettlementCopyTitle(Object tripName) {
    return '$tripName 结算建议';
  }

  @override
  String byPersonPercentLine(Object percent) {
    return '$percent% 占本行程已记支出';
  }

  @override
  String get byDaySortLabel => '明细排序';

  @override
  String get byDaySortAmountDesc => '金额从高到低';

  @override
  String get byDaySortAmountAsc => '金额从低到高';

  @override
  String get byDaySortLatestFirst => '最新优先';

  @override
  String get byDayFilterCategoryLabel => '分类筛选';

  @override
  String get byDayFilterAllOption => '全部';

  @override
  String get byDayFilterPayerLabel => '付款人筛选';

  @override
  String get byDayNoMatchingExpenses => '没有符合筛选条件的支出';

  @override
  String byDaySplitMembersLabel(Object names) {
    return '分摊成员：$names';
  }

  @override
  String get matrixTableTitle => '人 × 天';

  @override
  String get matrixTableIntro =>
      '每格第一行：该成员当天作为付款人垫付的金额；第二行：当天分摊份额。底色表示二者对比。日期列下方一行汇总当天记一笔总额。';

  @override
  String matrixBudgetHintLine(Object moneyText) {
    return '预算参考：人均每天约 $moneyText · 分摊行超出时叠加浅色提示';
  }

  @override
  String get matrixNoBudgetTableHint => '未设行程总预算时仅显示「垫付 vs 分摊」底色对比。';

  @override
  String get matrixLegendPaidShort => '垫付';

  @override
  String get matrixLegendShareShort => '分摊';

  @override
  String get matrixLegendBalanced => '垫付 = 分摊';

  @override
  String get matrixLegendPaidMore => '垫付多于分摊';

  @override
  String get matrixLegendShareMore => '分摊高于垫付';

  @override
  String get matrixStatSummaryTitle => '摘要';

  @override
  String matrixStatMismatchCells(Object count) {
    return '有 $count 个人×天格子：垫付合计 ≠ 分摊';
  }

  @override
  String matrixStatBudgetProgress(Object budgetPct, Object timePct) {
    return '预算已用 $budgetPct% · 行程时间已过 $timePct%';
  }

  @override
  String get matrixStatNoBudgetForProgress => '设置行程总预算后，可对照时间与花费节奏。';

  @override
  String get matrixDayBillsRowLabel => '当日支出';

  @override
  String get matrixCornerLabel => '人 \\ 天';

  @override
  String matrixScrollAlignText(Object firstDayLabel) {
    return '第 1 天即本行程首日（$firstDayLabel）。';
  }

  @override
  String get tripMembersTitle => '同行成员';

  @override
  String get cannotRemoveMemberReferencedContent => '该成员仍在支出中被引用，无法删除';

  @override
  String get tripMustKeepAtLeastOneMemberError => '至少保留一名成员才能记账';

  @override
  String get removeMemberDialogTitle => '移除成员';

  @override
  String confirmRemoveMemberContent(Object personName) {
    return '确定移除「$personName」？';
  }

  @override
  String get removeMemberButtonLabel => '移除';

  @override
  String get addMemberBottomNavLabel => '添加成员';

  @override
  String get addMemberDialogTitle => '新成员';

  @override
  String get memberNameFieldLabel => '称呼';

  @override
  String get memberNameFieldHint => '例如：小王';

  @override
  String get addMemberDialogAddButtonLabel => '添加';

  @override
  String addMemberFailedSnack(Object error) {
    return '添加失败：$error';
  }

  @override
  String get defaultMemberName => '我';

  @override
  String get tripNameEmptyToast => '请填写行程名称';

  @override
  String get tripDateRangePickToast => '请选择日期区间';

  @override
  String get tripEndBeforeStartToast => '结束日期不能早于开始';

  @override
  String get tripBudgetInvalidToast => '预算金额格式不正确';

  @override
  String get tripMembersEmptyToast => '请至少填写一名同行人员';

  @override
  String get tripFormEditTitle => '编辑行程';

  @override
  String get tripFormNewTitle => '新建行程';

  @override
  String get tripNameLabel => '行程名称';

  @override
  String get tripNameHintExample => '例如 · 京都春日';

  @override
  String get tripDateSectionTitle => '行程日期';

  @override
  String get tripDatePickHint => '点击选择';

  @override
  String get currencyPickerLabel => '币种';

  @override
  String get totalBudgetOptionalLabel => '总预算（可选）';

  @override
  String get totalBudgetOptionalHint => '留空则只统计支出';

  @override
  String get tripMembersSectionTitle => '同行人员';

  @override
  String tripMemberFieldLabel(Object index) {
    return '成员 $index';
  }

  @override
  String get saveTripButtonEditLabel => '保存';

  @override
  String get createAndEnterButtonLabel => '创建并进入';

  @override
  String get exportBackupSavedSnack => '已保存备份文件';

  @override
  String exportFailedSnack(Object error) {
    return '导出失败: $error';
  }

  @override
  String errorCenterText(Object error) {
    return '错误: $error';
  }

  @override
  String get tripNotFoundOrDeletedMessage => '行程不存在或已删除';

  @override
  String get returnButtonLabel => '返回';

  @override
  String get ledgerTooltip => '支出明细';

  @override
  String get exportJsonTooltip => '导出备份';

  @override
  String get membersTooltip => '成员';

  @override
  String get editTripTooltip => '编辑行程';

  @override
  String get overviewTabLabel => '总览';

  @override
  String get byPersonTabLabel => '按人';

  @override
  String get byDayTabLabel => '按天';

  @override
  String get matrixTabLabel => '矩阵';

  @override
  String selectedTripsTitle(Object count) {
    return '已选 $count 项';
  }

  @override
  String get exitMultiSelectTooltip => '退出多选';

  @override
  String get selectAllButton => '全选';

  @override
  String get exportSelectedTooltip => '导出所选';

  @override
  String get importTripsMenuItem => '导入备份';

  @override
  String get multiExportBackupMenuItem => '导出备份';

  @override
  String get moreActionsMenuItem => '更多功能';

  @override
  String get aboutMenuItem => '关于';

  @override
  String get donateMenuItem => '捐赠 / 支持';

  @override
  String get aboutDialogTitle => '关于';

  @override
  String get aboutDialogContent =>
      '旅行预算\n\n在本地记录旅行支出，按人、按天查看分摊。数据保存在本设备；备份为 JSON 文件，由你自行保存与分享。';

  @override
  String get donateDialogTitle => '捐赠 / 支持';

  @override
  String get donateDialogContent =>
      '感谢使用「旅行预算」。若你愿意支持持续改进，欢迎在应用商店留下评价，或把应用推荐给需要记账、分摊旅费的朋友。';

  @override
  String loadTripsFailed(Object error) {
    return '加载失败: $error';
  }

  @override
  String get emptyTripsTitle => '还没有行程';

  @override
  String get emptyTripsSubtitle => '使用屏幕底部的「新建行程」添加第一站，\n行程里再记支出、看分摊。';

  @override
  String get newTripButtonLabel => '新建行程';

  @override
  String get tripListSearchHint => '搜索行程';

  @override
  String get tripListSortLabel => '行程排序';

  @override
  String get tripListSortRecentlyUpdated => '最近更新';

  @override
  String get tripListSortStartDate => '出发日期';

  @override
  String get tripListSortBudgetRisk => '预算风险';

  @override
  String get exportTripsNoSelectionPrompt => '请先选择要导出的行程';

  @override
  String importTripsSuccess(Object count) {
    return '已导入 $count 个行程';
  }

  @override
  String importTripsFailed(Object error) {
    return '导入失败：$error';
  }

  @override
  String exportTripsFailed(Object error) {
    return '导出失败：$error';
  }

  @override
  String get deleteTripDialogTitle => '删除行程';

  @override
  String get deleteTripDialogContent => '将删除本行程下所有支出与成员，且不可恢复。';

  @override
  String tripCardUsedLabel(Object amount) {
    return '已用 $amount';
  }

  @override
  String tripCardBudgetLabel(Object amount) {
    return '预算 $amount';
  }

  @override
  String tripCardPerMemberLabel(Object amount) {
    return '人均 $amount';
  }

  @override
  String tripCardDailyRemainingBudgetLabel(Object amount) {
    return '剩余可用/天 $amount';
  }

  @override
  String get tripCardMemberActualSpendTitle => '成员实际消费';

  @override
  String tripCardMoreMembersHint(Object count) {
    return '还有 $count 位成员';
  }

  @override
  String get tripCardCollapseMembersButton => '收起';

  @override
  String tripCardMemberSummaryTitle(Object name) {
    return '$name 近期摘要';
  }

  @override
  String tripCardMemberSummaryPaidLabel(Object amount) {
    return '近期付款合计：$amount';
  }

  @override
  String get tripCardMemberSummaryEmpty => '暂无近期记录';

  @override
  String tripCardRecordedLabel(Object amount) {
    return '已记 $amount';
  }

  @override
  String get tripCardQuickLedger => '支付明细';

  @override
  String get tripCardQuickEdit => '编辑详情';

  @override
  String get tripCardQuickMembers => '成员';

  @override
  String get tripCardStatsExpandTitle => '预算与明细';

  @override
  String get importDiagnosticsTitle => '导入诊断';

  @override
  String get importDiagnosticsReady => '可导入';

  @override
  String get importDiagnosticsBlocked => '当前文件无法导入';

  @override
  String importDiagnosticsSummaryTrips(Object count) {
    return '行程：$count';
  }

  @override
  String importDiagnosticsSummaryPersons(Object count) {
    return '成员：$count';
  }

  @override
  String importDiagnosticsSummaryExpenses(Object count) {
    return '支出：$count';
  }

  @override
  String importDiagnosticsSummaryAllocations(Object count) {
    return '分摊：$count';
  }

  @override
  String get importDiagnosticsAutoFixApplied => '已自动修复可恢复问题';

  @override
  String get importDiagnosticsNoAutoFix => '无需自动修复';

  @override
  String get importDiagnosticsIssuesTitle => '诊断详情';

  @override
  String get importDiagnosticsNoIssues => '未发现问题';

  @override
  String get importDiagnosticsImportButton => '导入数据';

  @override
  String get importDiagnosticsImportDisabledButton => '需先修复后导入';

  @override
  String get importIssueInvalidJson => 'JSON 格式无效';

  @override
  String get importIssueInvalidRoot => '根结构无效';

  @override
  String get importIssueUnsupportedSchema => '不支持的 schema 版本';

  @override
  String get importIssueMissingTrips => '缺少 trips 数组';

  @override
  String get importIssueEmptyTrips => '未发现可导入行程';

  @override
  String get importIssueSkipInvalidTripItems => '已跳过无效行程条目';

  @override
  String get importIssueMissingTrip => '缺少 trip 对象';

  @override
  String get importIssueMissingCoreLists => '缺少 persons/expenses/allocations';

  @override
  String get importIssueFixTripName => '已自动补全行程名称';

  @override
  String get importIssueSkipInvalidPerson => '已跳过无效成员';

  @override
  String get importIssueFixSelectedToPayerOnly => '指定分摊异常，已改为仅付款人承担';

  @override
  String get importIssueNoValidPerson => '没有可用成员';

  @override
  String get importIssueNoRecoverableTrips => '没有可恢复行程';

  @override
  String get importIssueUnknown => '未知问题';

  @override
  String get tripCardOverSpeedBadge => '超速消费';

  @override
  String get tripCardSortByAmount => '按金额';

  @override
  String get tripCardSortByName => '按名字';

  @override
  String get overviewRemainingPerDayLabel => '剩余可用/天';

  @override
  String get trashMenuItem => '回收站';

  @override
  String get auditMenuItem => '最近变更';

  @override
  String get trashTitle => '回收站';

  @override
  String get trashEmpty => '回收站为空';

  @override
  String get restoreButton => '恢复';

  @override
  String get auditTitle => '最近变更';

  @override
  String get auditEmpty => '暂无变更记录';

  @override
  String get auditEmptySubtitle => '这里记录本设备上对行程、支出的删除与恢复操作。删除或恢复一项后，会在此显示一条记录。';

  @override
  String get trashEmptySubtitle => '已删除的行程和支出会暂存在这里一段时间，可在下方列表中恢复。';

  @override
  String get expenseQuickTemplateTitle => '快捷模板';

  @override
  String get byPersonFairnessTitle => '公平度排行';

  @override
  String get byDayHeatmapTitle => '日历热力';

  @override
  String get byDayTrendTitle => '每日趋势';

  @override
  String get byDayTrendHint => '柱高表示当日消费总额；点击柱子查看金额与笔数';

  @override
  String get byDayTrendAmountLegend => '支付总金额';

  @override
  String get byDayTrendCountLegend => '支付笔数';

  @override
  String byDayTrendPeakLabel(
    Object dayLabel,
    Object amountText,
    Object countText,
  ) {
    return '金额峰值：$dayLabel · $amountText · 笔数峰值 $countText';
  }

  @override
  String get byDayTrendTapHint => '点击图表查看当日总金额与支付笔数；再次点击同一天或长按可清除';

  @override
  String get byDayTrendYAxisLabel => '纵轴：金额';

  @override
  String get byDayTrendXAxisLabel => '横轴：日期';

  @override
  String byDayTrendDayDetail(
    Object dayLabel,
    Object amountText,
    Object countText,
  ) {
    return '$dayLabel · $amountText · $countText 笔';
  }

  @override
  String get overviewLargestExpenseAttributionLabel => '最大单笔归因';

  @override
  String overviewCategoryAnomalyText(Object category, Object percent) {
    return '本次行程 Top1 分类「$category」比历史均值高 $percent%';
  }

  @override
  String get dataSelfCheckTooltip => '数据自检';

  @override
  String get dataSelfCheckTitle => '数据一致性检查';

  @override
  String get dataSelfCheckPassed => '分摊数据一致';

  @override
  String get bulkChangeCategory => '批量改分类';

  @override
  String get bulkChangePayer => '批量改付款人';

  @override
  String get opsSettingsMenuItem => '运维设置';

  @override
  String get opsSettingsTitle => '运维设置';

  @override
  String get backupFrequencyTitle => '自动备份频率';

  @override
  String get backupFrequencyHint => '设置自动备份执行间隔';

  @override
  String get userFacingNetworkError => '网络异常，请检查连接后重试。';

  @override
  String get syncSectionTitle => '云端同步';

  @override
  String get syncLastSuccessNever => '本设备尚未成功完成过云端同步。';

  @override
  String syncLastSuccessAt(Object dateTime) {
    return '上次云端同步成功：$dateTime';
  }

  @override
  String get syncNowButton => '立即同步';

  @override
  String get syncUnavailableNotConfigured =>
      '当前构建未配置 Supabase（缺少 dart-define）。';

  @override
  String get syncUnavailableNeedSignIn => '登录后即可与云端同步。';

  @override
  String get syncUnavailableNeedEmailVerify => '请先完成邮箱验证以启用云端同步。';

  @override
  String get syncCompletedSnack => '云端同步已完成。';

  @override
  String get syncFailedSnack => '云端同步未完成，请检查网络后重试。';

  @override
  String get performancePanelTitle => 'Build 次数面板';

  @override
  String get performancePanelEmpty => '暂无构建统计';

  @override
  String get tripCardSortMenuTooltip => '成员排序';

  @override
  String get byDayResetFilters => '重置';

  @override
  String get tripCardRiskLow => '低';

  @override
  String get tripCardRiskMedium => '中';

  @override
  String get tripCardRiskHigh => '高';

  @override
  String tripCardRiskLabel(Object level) {
    return '风险：$level';
  }

  @override
  String get importDiagnosticsImportFixedButton => '使用修复结果导入';

  @override
  String get emptyStateActionHint => '可尝试调整筛选条件或新增记录。';

  @override
  String get planTabLabel => '规划';

  @override
  String get planPackingTitle => '出行物品';

  @override
  String planPackingCountLabel(Object count) {
    return '物品 $count';
  }

  @override
  String get planPackingEmpty => '暂无物品';

  @override
  String get planPackingRequired => '必带';

  @override
  String get planPackingNote => '备注';

  @override
  String get planAddPacking => '添加物品';

  @override
  String get planEditPacking => '编辑物品';

  @override
  String get planChecklistTitle => '检查清单';

  @override
  String planChecklistCountLabel(Object count) {
    return '清单 $count';
  }

  @override
  String get planChecklistEmpty => '暂无清单项';

  @override
  String get planAddChecklist => '添加清单项';

  @override
  String get planEditChecklist => '编辑清单项';

  @override
  String get planSetReminder => '设置提醒';

  @override
  String get planReminderNotSet => '未设置提醒';

  @override
  String planReminderAt(Object timeText) {
    return '提醒时间：$timeText';
  }

  @override
  String get planDefaultReminderEnabled => '清单提醒';

  @override
  String planDefaultReminderAt(Object timeText) {
    return '提醒时间：$timeText';
  }

  @override
  String get planByDayTitle => '每日计划';

  @override
  String get planMasterTitle => '行程计划';

  @override
  String get planEditingStatusEditing => '编辑中';

  @override
  String get planEditingStatusSaved => '已自动保存';

  @override
  String get planTravelDateTimeLabel => '日期时间';

  @override
  String get planTravelDateTimeNotSet => '未设置';

  @override
  String get planTravelPickDateTime => '设置';

  @override
  String get planTravelClearDateTime => '清除';

  @override
  String get planViewAllDaysButton => '查看';

  @override
  String get planViewAllDaysTitle => '全部计划';

  @override
  String planDayNotesCountLabel(Object count) {
    return '每日笔记 $count';
  }

  @override
  String get planDayEmpty => '当天暂无安排';

  @override
  String get planEditDayText => '编辑';

  @override
  String get planDayHint => '填写当天安排...';

  @override
  String get planAddImage => '添加本地图片';

  @override
  String get planNoImages => '暂无图片';

  @override
  String get planImageMissing => '文件失效';

  @override
  String get planRemoveImage => '移除图片';

  @override
  String get planImageNoCloudHint => '图片仅保存在本机，不会同步给其他同行人。';

  @override
  String get planTodayCardTitle => '当天行程';

  @override
  String get planTodayLabel => '当天安排';

  @override
  String get planFirstDayLabel => '首日安排';

  @override
  String get planTripEndedGreeting => '行程已结束，祝你旅途回味常新。';

  @override
  String planOptionalItemsHint(Object count) {
    return '还有 $count 项非必带物品已折叠，不进入检查清单';
  }

  @override
  String get planBatchAddPacking => '快速录入';

  @override
  String planPackingNameField(Object index) {
    return '物品 $index';
  }

  @override
  String get planTravelGlobalSectionTitle => '出行方式';

  @override
  String get planTravelGlobalIntro => '适用于整段行程（与下方按天笔记无关）。';

  @override
  String get planTravelOutboundTitle => '去程';

  @override
  String get planTravelReturnTitle => '回程';

  @override
  String get planTravelMode_plane => '飞机';

  @override
  String get planTravelMode_high_speed_rail => '高铁';

  @override
  String get planTravelMode_train => '火车';

  @override
  String get planTravelMode_self_drive => '自驾';

  @override
  String get planTravelMode_tour_group => '跟团';

  @override
  String get planTravelMode_other => '其他';

  @override
  String get planTravelModeNotSet => '未选择';

  @override
  String get planNotificationReminderHint => '需要清单提醒时，请在系统中允许本应用发送通知。';

  @override
  String planImagesOnlySummary(Object count) {
    return '含 $count 张图片';
  }

  @override
  String importDiagnosticsSummaryPlanPacking(Object count) {
    return '计划-物品：$count';
  }

  @override
  String importDiagnosticsSummaryPlanChecklist(Object count) {
    return '计划-清单：$count';
  }

  @override
  String importDiagnosticsSummaryPlanDays(Object count) {
    return '计划-天安排：$count';
  }

  @override
  String importDiagnosticsSummaryPlanImages(Object count) {
    return '计划-图片：$count';
  }

  @override
  String get authPageTitle => '账号';

  @override
  String get authConfigMissingHint =>
      '未配置 Supabase，请使用 SUPABASE_URL 和 SUPABASE_ANON_KEY 启动。';

  @override
  String get authLoginTab => '登录';

  @override
  String get authRegisterTab => '注册';

  @override
  String get authEmailLabel => '邮箱';

  @override
  String get authPasswordLabel => '密码（至少 6 位）';

  @override
  String get authRegisterSuccessCheckEmail => '注册成功，请前往邮箱完成验证。';

  @override
  String get authRateLimitExceeded => '邮件发送过于频繁，请稍后再试。';

  @override
  String get authInvalidCredentials => '邮箱或密码不正确。';

  @override
  String authFailed(Object error) {
    return '认证失败：$error';
  }

  @override
  String get authEmailVerifyRequiredHint => '完成邮箱验证后才会开启云端同步。';

  @override
  String get loginRequired => '请先登录';

  @override
  String get emailVerifyRequired => '请先完成邮箱验证';

  @override
  String get inviteCodeCreatedTitle => '邀请码已生成';

  @override
  String inviteCodeCopiedBody(Object code) {
    return '邀请码：$code\n\n已复制到剪贴板。';
  }

  @override
  String createInviteFailed(Object error) {
    return '生成邀请码失败：$error';
  }

  @override
  String get shareTripMenuItem => '分享行程';

  @override
  String get joinTripMenuItem => '加入行程';

  @override
  String get joinTripDialogTitle => '加入行程';

  @override
  String get joinTripCodeHint => '输入邀请码';

  @override
  String get joinButton => '加入';

  @override
  String get tripJoinedSyncing => '已加入行程，正在同步...';

  @override
  String get joinTripProgressMessage => '正在加入行程并同步…';

  @override
  String get joinTripSuccessSnack => '已加入行程，同步完成。';

  @override
  String get homeProfileTooltip => '个人中心';

  @override
  String get homeSettingsTooltip => '设置';

  @override
  String get homeSyncTooltip => '同步与备份';

  @override
  String get homeSyncSheetTitle => '同步与备份';

  @override
  String get homeSettingsSheetTitle => '设置';

  @override
  String joinFailed(Object error) {
    return '加入失败：$error';
  }

  @override
  String get joinInviteCodeNotFound => '邀请码不存在';

  @override
  String get joinInviteInvalidData => '邀请码数据无效';

  @override
  String get joinInviteAlreadyUsed => '该邀请码已被他人使用。';

  @override
  String get joinInviteExpired => '该邀请已过期。';

  @override
  String get joinTripAlreadyMember => '你已在该行程中。';

  @override
  String get loginRegisterMenuItem => '登录 / 注册';

  @override
  String get logoutMenuItem => '退出登录';

  @override
  String get loggedOutToast => '已退出登录';

  @override
  String logoutFailed(Object error) {
    return '退出失败：$error';
  }

  @override
  String get logoutDialogTitle => '退出登录';

  @override
  String get logoutDialogBody => '将在本机退出当前账号。除非勾选下方选项，否则行程数据仍会保留在本机。';

  @override
  String get logoutDeleteLocalCheckboxLabel => '同时删除本机该账号的本地数据库';

  @override
  String get logoutConfirmButton => '退出登录';

  @override
  String get authSessionExpiredSnack => '登录已失效，数据仍在本机；重新登录后可继续同步云端。';

  @override
  String get tripShareVipRequired => '分享行程或使用邀请码加入需要 VIP。';

  @override
  String get profileMenuItem => '个人中心';

  @override
  String get profilePageTitle => '个人中心';

  @override
  String get profileSectionAccount => '账号';

  @override
  String get profileSectionVip => '⭐ VIP';

  @override
  String get profileEmailLabel => '邮箱';

  @override
  String get profileEmailVerifiedLabel => '已验证';

  @override
  String get profileEmailUnverifiedLabel => '未验证';

  @override
  String profileVipActiveUntil(Object date) {
    return 'VIP 有效期至 $date';
  }

  @override
  String get profileVipInactive => '未开通 VIP';

  @override
  String get profileDisplayNameLabel => '显示名称';

  @override
  String get profileSaveDisplayName => '保存显示名称';

  @override
  String get profileDisplayNameSaved => '已保存显示名称';

  @override
  String get profileChangePasswordTile => '修改密码';

  @override
  String get profileChangePasswordTitle => '修改密码';

  @override
  String get profileNewPasswordLabel => '新密码（至少 6 位）';

  @override
  String get profileConfirmPasswordLabel => '确认密码';

  @override
  String get profilePasswordMismatch => '两次密码不一致';

  @override
  String get profilePasswordUpdated => '密码已更新';

  @override
  String get profileActivationTile => '激活码';

  @override
  String get activationPageTitle => '激活 VIP';

  @override
  String get activationCodeLabel => '激活码';

  @override
  String get activationRedeemButton => '兑换';

  @override
  String get activationRedeemSuccess => 'VIP 已激活';

  @override
  String get activationHelpFallback => '请联系运营方获取激活码。';

  @override
  String get activationCodeEmpty => '请输入激活码';

  @override
  String get activationErrorNotFound => '激活码无效';

  @override
  String get activationErrorUsed => '该激活码已使用';

  @override
  String get activationErrorExpired => '激活码已过期';

  @override
  String get authForgotPasswordButton => '忘记密码？';

  @override
  String get authForgotPasswordTitle => '重置密码';

  @override
  String get authForgotPasswordHint => '我们将向您的邮箱发送重置链接。';

  @override
  String get authResetEmailSent => '请查收邮件中的重置链接';

  @override
  String get homeMoreSectionPreferences => '偏好';

  @override
  String get homeMoreSectionTools => '工具';

  @override
  String get homeMoreSectionAbout => '关于';

  @override
  String get expenseLastEditedByYou => '最后由您编辑';

  @override
  String expenseLastEditedByUser(Object userIdPrefix) {
    return '最后编辑 · 协作者 $userIdPrefix';
  }

  @override
  String get auditActionDeleteTrip => '删除行程';

  @override
  String get auditActionRestoreTrip => '从回收站恢复行程';

  @override
  String get auditActionDeleteExpense => '删除消费';

  @override
  String get auditActionRestoreExpense => '恢复消费';

  @override
  String auditActionUnknown(Object action) {
    return '操作：$action';
  }

  @override
  String get backupCsvLabel => 'CSV';

  @override
  String get backupShareSubjectTripCsv => '行程支出 CSV';

  @override
  String get exportSavedDialogTitle => '已保存文件';

  @override
  String get exportSavedDialogBody => '导出已完成。若使用系统分享面板，可将文件存储到「文件」或其他应用。';

  @override
  String get expenseListSortMenuTooltip => '排序';

  @override
  String get expenseListSortDateDesc => '最新在前';

  @override
  String get expenseListSortAmountDesc => '金额 · 从高到低';

  @override
  String get expenseListSortAmountAsc => '金额 · 从低到高';

  @override
  String get expenseListFilteredEmptyTitle => '没有匹配的支出';

  @override
  String get expenseListFilteredEmptySubtitle => '试试调整搜索或筛选，或清除筛选查看全部。';

  @override
  String get expenseListClearFiltersButton => '清除筛选';

  @override
  String get activeTripCardBadge => '进行中';

  @override
  String activeTripCardSpentLine(Object spent, Object budget) {
    return '已花 $spent · 预算 $budget';
  }

  @override
  String activeTripCardSpentLineNoBudget(Object spent) {
    return '已花 $spent';
  }

  @override
  String get activeTripCardOpenTrip => '进入行程';

  @override
  String get activeTripCardRecordExpense => '记一笔';

  @override
  String get homeOngoingCarouselSemantic => '进行中的行程，左右滑动可切换。';

  @override
  String get tripTabsOnboardingTitle => '行程页各标签做什么';

  @override
  String get tripTabsOnboardingBody =>
      '总览：预算与节奏。\n规划：笔记、打包与提醒。\n按人：每人承担与建议结算。\n按天：每日汇总、柱状趋势图，以及下方的人×天费用矩阵。\n提示：可用右上角 ⋮ 菜单导出等更多操作。';

  @override
  String get tripTabsOnboardingGotIt => '知道了';

  @override
  String dataSelfCheckIssueLine(
    Object title,
    Object expenseAmount,
    Object allocAmount,
  ) {
    return '$title：账单总额 $expenseAmount，分摊明细合计 $allocAmount';
  }

  @override
  String get exportCsvMenuItem => '导出 CSV';

  @override
  String get tripDetailJumpMatrixMenuItem => '费用矩阵（按天页底部）';

  @override
  String get profileCloudFeaturesTitle => '云端与协作';

  @override
  String get profileCloudFeaturesBody =>
      '登录并验证邮箱后：多设备同步、邀请码分享行程（VIP）、与 JSON 备份配合更安全。\n在上方设置显示名，协作者即可看到是谁最后编辑了支出。';

  @override
  String expenseLastEditedByDisplayName(Object name) {
    return '最后由 $name 编辑';
  }

  @override
  String get expenseLastEditedByCollaboratorAnonymous => '最后由其他已登录协作者编辑';

  @override
  String byDayHeatmapCellSemantics(Object dayLabel, Object amount) {
    return '$dayLabel，支出 $amount';
  }

  @override
  String get shortcutRecordExpenseTitle => '记一笔';

  @override
  String get joinTripSuccessDialogTitle => '已加入行程';

  @override
  String get joinTripSuccessDialogBody => '已加入行程，同步完成。若列表未更新，可下拉刷新或重新打开应用。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => '旅行預算';

  @override
  String get languageLabel => '語言';

  @override
  String get themeModeLabel => '主題';

  @override
  String get themeModeSystem => '跟隨系統';

  @override
  String get themeModeLight => '淺色';

  @override
  String get themeModeDark => '深色';

  @override
  String get languageName_zhHans => '簡體中文';

  @override
  String get languageName_zhHant => '繁體中文';

  @override
  String get languageName_en => '英文';

  @override
  String get languageName_ja => '日文';

  @override
  String tripDayLabel(Object dayNum, Object monthDay) {
    return '第$dayNum天 · $monthDay';
  }

  @override
  String tripRangeLabel(Object endDate, Object startDate) {
    return '$startDate — $endDate';
  }

  @override
  String tripCardLine(Object days, Object tripRange) {
    return '$days 天 · $tripRange';
  }

  @override
  String get currencyLabel_CNY => '人民幣（CNY）';

  @override
  String get currencyLabel_USD => '美元（USD）';

  @override
  String get currencyLabel_EUR => '歐元（EUR）';

  @override
  String get currencyLabel_JPY => '日圓（JPY）';

  @override
  String get currencyLabel_HKD => '港幣（HKD）';

  @override
  String get expenseCategory_transport => '交通';

  @override
  String get expenseCategory_food => '飲食';

  @override
  String get expenseCategory_lodging => '住宿';

  @override
  String get expenseCategory_ticket => '門票';

  @override
  String get expenseCategory_shopping => '購物';

  @override
  String get expenseCategory_entertainment => '娛樂';

  @override
  String get expenseCategory_snacks => '零食飲料';

  @override
  String get expenseCategory_medical => '醫療';

  @override
  String get expenseCategory_communication => '通訊流量';

  @override
  String get expenseCategory_other => '其他';

  @override
  String get backupJsonLabel => '備份 JSON';

  @override
  String get backupShareSubjectTrip => '旅行預算行程備份';

  @override
  String get onboardingWelcomeTitle => '嗨，歡迎上車';

  @override
  String get onboardingWelcomeMessage =>
      '第一次來？我們會用和真介面同款佈局的迷你演示，帶著你走一圈：行程 → 成員 → 記一筆 → 明細。';

  @override
  String get onboardingLaterButton => '稍後';

  @override
  String get onboardingWalkthroughButton => '看演示';

  @override
  String get tripImportDefaultName => '匯入的行程';

  @override
  String get closeButton => '關閉';

  @override
  String get cancelButton => '取消';

  @override
  String get deleteButton => '刪除';

  @override
  String get tripNotFound => '行程不存在';

  @override
  String get expenseEditTitle => '編輯支出';

  @override
  String get expenseNewTitle => '記一筆';

  @override
  String get expenseDescriptionEmptyToast => '請填寫說明';

  @override
  String get expenseAmountInvalidToast => '請輸入有效金額';

  @override
  String get expensePayerRequiredToast => '請選擇付款人';

  @override
  String get expensePayerUnselectedHint => '未選擇';

  @override
  String get expenseSplitMembersEmptyToast => '請至少選擇一名分攤成員';

  @override
  String get expenseDeleteDialogTitle => '刪除支出';

  @override
  String get expenseDeleteDialogContent => '確定刪除這筆記錄？';

  @override
  String get expenseMembersEmptyState => '請先新增成員';

  @override
  String get expenseAmountLabel => '金額';

  @override
  String get expenseTitleLabel => '說明';

  @override
  String get expenseTitleHint => '午餐、搭車…';

  @override
  String get expenseTitleOptionalHint => '說明（可選）';

  @override
  String get expenseUntitledFallback => '未命名支出';

  @override
  String get expenseCategoryLabel => '分類';

  @override
  String get expenseDayDropdownLabel => '發生日（行程內）';

  @override
  String get expensePayerDropdownLabel => '付款人';

  @override
  String get expenseSplitMethodLabel => '分攤方式';

  @override
  String get expenseSplitAllLabel => '全員';

  @override
  String get expenseSplitSelectedLabel => '指定';

  @override
  String get expenseSplitSingleLabel => '單人';

  @override
  String get expenseSingleSplitHint => '這筆僅由付款人承擔';

  @override
  String get expenseSelectedMembersHint => '選擇參與分攤的成員';

  @override
  String get expenseSplitPreviewTitle => '分攤預覽';

  @override
  String get expenseSplitPreviewExpandButton => '展開';

  @override
  String get expenseSplitPreviewCollapseButton => '收起';

  @override
  String get expenseSplitPreviewSelectMembersHint => '請選擇分攤成員以產生預覽';

  @override
  String get expenseSplitPreviewEmptyHint => '暫無可預覽的分攤資料';

  @override
  String get expenseSplitPreviewTotalLabel => '合計';

  @override
  String expenseSplitPreviewOthers(Object count) {
    return '其餘 $count 人';
  }

  @override
  String get expenseSplitPreviewTotalMismatchHint => '分攤合計與支出金額不一致';

  @override
  String get saveExpenseButtonEditLabel => '保存';

  @override
  String get saveExpenseButtonNewLabel => '保存記錄';

  @override
  String get expenseListTitle => '支出明細';

  @override
  String get expenseListSearchHint => '按說明搜尋';

  @override
  String get expenseListDayFilterLabel => '按天篩選';

  @override
  String get emptyExpenseListTitle => '暫無支出';

  @override
  String get emptyExpenseListSubtitle => '使用底部「記一筆」新增第一筆記錄。';

  @override
  String get addExpenseBottomNavLabel => '記一筆';

  @override
  String get pleaseAddMembersFirst => '請先新增成員';

  @override
  String get overviewTitle => '行程節奏';

  @override
  String get overviewSpentLabel => '已花費';

  @override
  String get overviewSpentByDayTitle => '每日花費（截至今天）';

  @override
  String get overviewTripNotStartedYet => '行程尚未開始';

  @override
  String get overviewViewMembersTooltip => '查看成員明細';

  @override
  String overviewMembersDialogTitle(Object dayLabel) {
    return '$dayLabel 成員花費';
  }

  @override
  String get overviewNoMembersData => '暫無成員花費資料';

  @override
  String get overviewCollapseDailyButton => '收起';

  @override
  String get overviewExpandDailyButton => '展開全部...';

  @override
  String get overviewTotalBudgetLabel => '總預算';

  @override
  String get overviewRemainingLabel => '剩餘';

  @override
  String get overviewBudgetSectionTitle => '預算狀態';

  @override
  String get overviewDaysLabel => '天數';

  @override
  String get overviewMembersLabel => '成員';

  @override
  String get overviewCategoryStatsTitle => '分類統計';

  @override
  String get overviewNoCategoryData => '暫無分類資料';

  @override
  String overviewCategorySharePercent(Object percent) {
    return '$percent%';
  }

  @override
  String get overviewExtraStatsTitle => '更多統計';

  @override
  String get overviewAvgPerMemberLabel => '人均花費';

  @override
  String get overviewAvgPerSpentDayLabel => '有花費日均值';

  @override
  String get overviewRecordedExpensesCountLabel => '記錄筆數';

  @override
  String get overviewTopSpendingDayLabel => '花費最高日';

  @override
  String get overviewTodaySpentLabel => '今日花費';

  @override
  String get overviewLargestExpenseLabel => '最大單筆';

  @override
  String get overviewBudgetUsedPercentLabel => '預算已使用';

  @override
  String get overviewSpendingPaceLabel => '消費節奏';

  @override
  String get overviewPaceCompareTitle => '節奏對比';

  @override
  String get overviewTimeProgressLabel => '時間';

  @override
  String get overviewBudgetProgressLabel => '預算';

  @override
  String overviewPaceFasterLabel(Object percent) {
    return '比行程進度快 $percent%';
  }

  @override
  String overviewPaceSlowerLabel(Object percent) {
    return '比行程進度慢 $percent%';
  }

  @override
  String get overviewSuggestionTitle => '建議每人/每日額度（格子平均分配）';

  @override
  String get overviewHintTitle => '提示';

  @override
  String get overviewHintBody =>
      '「矩陣」是人×天表格：每格上方為成員當天實際墊付，下方為當天分攤份額，底色對比二者；表頭下另有「當日支出」行。設定總預算後，分攤行超過建議人均天額度會疊加淺色提示。';

  @override
  String get byPersonSettlementHintTitle => '結算建議';

  @override
  String get byPersonHideSettlementButton => '收起';

  @override
  String get byPersonShowSettlementButton => '展開';

  @override
  String get byPersonCopySettlementButton => '複製';

  @override
  String get byPersonSettlementCopiedToast => '已複製結算建議';

  @override
  String byPersonSettlementTransferLine(
    Object fromName,
    Object toName,
    Object amount,
  ) {
    return '$fromName 向 $toName 支付 $amount';
  }

  @override
  String byPersonPaidLabel(Object amount) {
    return '已付：$amount';
  }

  @override
  String byPersonShouldShareLabel(Object amount) {
    return '應分攤：$amount';
  }

  @override
  String byPersonSplitMembersLabel(Object names) {
    return '分攤成員：$names';
  }

  @override
  String get byPersonRolePaidAndShared => '已付且參與分攤';

  @override
  String get byPersonRolePaidOnly => '僅付款';

  @override
  String get byPersonRoleSharedOnly => '僅分攤';

  @override
  String byPersonNetReceivableLabel(Object amount) {
    return '應收：$amount';
  }

  @override
  String byPersonNetPayableLabel(Object amount) {
    return '應付：$amount';
  }

  @override
  String get byPersonNetSettledLabel => '已結清';

  @override
  String byPersonSettlementCopyTitle(Object tripName) {
    return '$tripName 結算建議';
  }

  @override
  String byPersonPercentLine(Object percent) {
    return '$percent% 佔本行程已記支出';
  }

  @override
  String get byDaySortLabel => '明細排序';

  @override
  String get byDaySortAmountDesc => '金額由高到低';

  @override
  String get byDaySortAmountAsc => '金額由低到高';

  @override
  String get byDaySortLatestFirst => '最新優先';

  @override
  String get byDayFilterCategoryLabel => '分類篩選';

  @override
  String get byDayFilterAllOption => '全部';

  @override
  String get byDayFilterPayerLabel => '付款人篩選';

  @override
  String get byDayNoMatchingExpenses => '沒有符合篩選條件的支出';

  @override
  String byDaySplitMembersLabel(Object names) {
    return '分攤成員：$names';
  }

  @override
  String get matrixTableTitle => '人 × 天';

  @override
  String get matrixTableIntro =>
      '每格第一行：該成員當天作為付款人墊付的金額；第二行：當天分攤份額。底色表示二者對比。日期列下方一行匯總當天記一筆總額。';

  @override
  String matrixBudgetHintLine(Object moneyText) {
    return '預算參考：人均每天約 $moneyText · 分攤行超出時疊加淺色提示';
  }

  @override
  String get matrixNoBudgetTableHint => '未設行程總預算時僅顯示「墊付 vs 分攤」底色對比。';

  @override
  String get matrixLegendPaidShort => '墊付';

  @override
  String get matrixLegendShareShort => '分攤';

  @override
  String get matrixLegendBalanced => '墊付 = 分攤';

  @override
  String get matrixLegendPaidMore => '墊付多於分攤';

  @override
  String get matrixLegendShareMore => '分攤高於墊付';

  @override
  String get matrixStatSummaryTitle => '摘要';

  @override
  String matrixStatMismatchCells(Object count) {
    return '有 $count 個人×天格子：墊付合計 ≠ 分攤';
  }

  @override
  String matrixStatBudgetProgress(Object budgetPct, Object timePct) {
    return '預算已用 $budgetPct% · 行程時間已過 $timePct%';
  }

  @override
  String get matrixStatNoBudgetForProgress => '設定行程總預算後，可對照時間與花費節奏。';

  @override
  String get matrixDayBillsRowLabel => '當日支出';

  @override
  String get matrixCornerLabel => '人 \\ 天';

  @override
  String matrixScrollAlignText(Object firstDayLabel) {
    return '第 1 天即本行程首日（$firstDayLabel）。';
  }

  @override
  String get tripMembersTitle => '同行成員';

  @override
  String get cannotRemoveMemberReferencedContent => '該成員仍在支出中被引用，無法刪除';

  @override
  String get tripMustKeepAtLeastOneMemberError => '至少保留一名成員才能記帳';

  @override
  String get removeMemberDialogTitle => '移除成員';

  @override
  String confirmRemoveMemberContent(Object personName) {
    return '確定移除「$personName」？';
  }

  @override
  String get removeMemberButtonLabel => '移除';

  @override
  String get addMemberBottomNavLabel => '新增成員';

  @override
  String get addMemberDialogTitle => '新成員';

  @override
  String get memberNameFieldLabel => '稱呼';

  @override
  String get memberNameFieldHint => '例如：小王';

  @override
  String get addMemberDialogAddButtonLabel => '新增';

  @override
  String addMemberFailedSnack(Object error) {
    return '新增失敗：$error';
  }

  @override
  String get defaultMemberName => '我';

  @override
  String get tripNameEmptyToast => '請填寫行程名稱';

  @override
  String get tripDateRangePickToast => '請選擇日期區間';

  @override
  String get tripEndBeforeStartToast => '結束日期不能早於開始';

  @override
  String get tripBudgetInvalidToast => '預算金額格式不正確';

  @override
  String get tripMembersEmptyToast => '請至少填寫一名同行人員';

  @override
  String get tripFormEditTitle => '編輯行程';

  @override
  String get tripFormNewTitle => '新增行程';

  @override
  String get tripNameLabel => '行程名稱';

  @override
  String get tripNameHintExample => '例如 · 京都春日';

  @override
  String get tripDateSectionTitle => '行程日期';

  @override
  String get tripDatePickHint => '點選選擇';

  @override
  String get currencyPickerLabel => '幣種';

  @override
  String get totalBudgetOptionalLabel => '總預算（可選）';

  @override
  String get totalBudgetOptionalHint => '留空則只統計支出';

  @override
  String get tripMembersSectionTitle => '同行成員';

  @override
  String tripMemberFieldLabel(Object index) {
    return '成員 $index';
  }

  @override
  String get saveTripButtonEditLabel => '儲存';

  @override
  String get createAndEnterButtonLabel => '建立並進入';

  @override
  String get exportBackupSavedSnack => '已儲存備份檔案';

  @override
  String exportFailedSnack(Object error) {
    return '匯出失敗：$error';
  }

  @override
  String errorCenterText(Object error) {
    return '錯誤: $error';
  }

  @override
  String get tripNotFoundOrDeletedMessage => '行程不存在或已刪除';

  @override
  String get returnButtonLabel => '返回';

  @override
  String get ledgerTooltip => '支出明細';

  @override
  String get exportJsonTooltip => '匯出備份';

  @override
  String get membersTooltip => '成員';

  @override
  String get editTripTooltip => '編輯行程';

  @override
  String get overviewTabLabel => '總覽';

  @override
  String get byPersonTabLabel => '按人';

  @override
  String get byDayTabLabel => '按天';

  @override
  String get matrixTabLabel => '矩陣';

  @override
  String selectedTripsTitle(Object count) {
    return '已選 $count 項';
  }

  @override
  String get exitMultiSelectTooltip => '結束多選';

  @override
  String get selectAllButton => '全選';

  @override
  String get exportSelectedTooltip => '匯出所選';

  @override
  String get importTripsMenuItem => '匯入備份';

  @override
  String get multiExportBackupMenuItem => '匯出備份';

  @override
  String get moreActionsMenuItem => '更多功能';

  @override
  String get aboutMenuItem => '關於';

  @override
  String get donateMenuItem => '捐贈 / 支持';

  @override
  String get aboutDialogTitle => '關於';

  @override
  String get aboutDialogContent =>
      '旅行預算\n\n在本機記錄旅行支出，按人、按天查看分攤。資料保存在本裝置；備份為 JSON 檔案，由你自行儲存與分享。';

  @override
  String get donateDialogTitle => '捐贈 / 支持';

  @override
  String get donateDialogContent =>
      '感謝使用「旅行預算」。若你願意支持持續改進，歡迎在 App Store 留下評價，或把應用推薦給需要記帳、分攤旅費的朋友。';

  @override
  String loadTripsFailed(Object error) {
    return '載入失敗：$error';
  }

  @override
  String get emptyTripsTitle => '還沒有行程';

  @override
  String get emptyTripsSubtitle => '使用螢幕底部的「新增行程」加入第一站，\n再於行程內記支出、看分攤。';

  @override
  String get newTripButtonLabel => '新增行程';

  @override
  String get tripListSearchHint => '搜尋行程';

  @override
  String get tripListSortLabel => '行程排序';

  @override
  String get tripListSortRecentlyUpdated => '最近更新';

  @override
  String get tripListSortStartDate => '出發日期';

  @override
  String get tripListSortBudgetRisk => '預算風險';

  @override
  String get exportTripsNoSelectionPrompt => '請先選擇要匯出的行程';

  @override
  String importTripsSuccess(Object count) {
    return '已匯入 $count 個行程';
  }

  @override
  String importTripsFailed(Object error) {
    return '匯入失敗：$error';
  }

  @override
  String exportTripsFailed(Object error) {
    return '匯出失敗：$error';
  }

  @override
  String get deleteTripDialogTitle => '刪除行程';

  @override
  String get deleteTripDialogContent => '將刪除此行程下所有支出與成員，且無法復原。';

  @override
  String tripCardUsedLabel(Object amount) {
    return '已用 $amount';
  }

  @override
  String tripCardBudgetLabel(Object amount) {
    return '預算 $amount';
  }

  @override
  String tripCardPerMemberLabel(Object amount) {
    return '人均 $amount';
  }

  @override
  String tripCardDailyRemainingBudgetLabel(Object amount) {
    return '剩餘可用/天 $amount';
  }

  @override
  String get tripCardMemberActualSpendTitle => '成員實際消費';

  @override
  String tripCardMoreMembersHint(Object count) {
    return '還有 $count 位成員';
  }

  @override
  String get tripCardCollapseMembersButton => '收起';

  @override
  String tripCardMemberSummaryTitle(Object name) {
    return '$name 近期摘要';
  }

  @override
  String tripCardMemberSummaryPaidLabel(Object amount) {
    return '近期付款合計：$amount';
  }

  @override
  String get tripCardMemberSummaryEmpty => '暫無近期記錄';

  @override
  String tripCardRecordedLabel(Object amount) {
    return '已記 $amount';
  }

  @override
  String get tripCardQuickLedger => '支付明細';

  @override
  String get tripCardQuickEdit => '編輯詳情';

  @override
  String get tripCardQuickMembers => '成員';

  @override
  String get tripCardStatsExpandTitle => '預算與明細';

  @override
  String get importDiagnosticsTitle => '匯入診斷';

  @override
  String get importDiagnosticsReady => '可匯入';

  @override
  String get importDiagnosticsBlocked => '目前檔案無法匯入';

  @override
  String importDiagnosticsSummaryTrips(Object count) {
    return '行程：$count';
  }

  @override
  String importDiagnosticsSummaryPersons(Object count) {
    return '成員：$count';
  }

  @override
  String importDiagnosticsSummaryExpenses(Object count) {
    return '支出：$count';
  }

  @override
  String importDiagnosticsSummaryAllocations(Object count) {
    return '分攤：$count';
  }

  @override
  String get importDiagnosticsAutoFixApplied => '已自動修復可恢復問題';

  @override
  String get importDiagnosticsNoAutoFix => '無需自動修復';

  @override
  String get importDiagnosticsIssuesTitle => '診斷詳情';

  @override
  String get importDiagnosticsNoIssues => '未發現問題';

  @override
  String get importDiagnosticsImportButton => '匯入資料';

  @override
  String get importDiagnosticsImportDisabledButton => '需先修復後匯入';

  @override
  String get importIssueInvalidJson => 'JSON 格式無效';

  @override
  String get importIssueInvalidRoot => '根結構無效';

  @override
  String get importIssueUnsupportedSchema => '不支援的 schema 版本';

  @override
  String get importIssueMissingTrips => '缺少 trips 陣列';

  @override
  String get importIssueEmptyTrips => '未發現可匯入行程';

  @override
  String get importIssueSkipInvalidTripItems => '已跳過無效行程項目';

  @override
  String get importIssueMissingTrip => '缺少 trip 物件';

  @override
  String get importIssueMissingCoreLists => '缺少 persons/expenses/allocations';

  @override
  String get importIssueFixTripName => '已自動補上行程名稱';

  @override
  String get importIssueSkipInvalidPerson => '已跳過無效成員';

  @override
  String get importIssueFixSelectedToPayerOnly => '指定分攤異常，已改為僅付款人承擔';

  @override
  String get importIssueNoValidPerson => '沒有可用成員';

  @override
  String get importIssueNoRecoverableTrips => '沒有可恢復行程';

  @override
  String get importIssueUnknown => '未知問題';

  @override
  String get tripCardOverSpeedBadge => '超速消費';

  @override
  String get tripCardSortByAmount => '按金額';

  @override
  String get tripCardSortByName => '按名字';

  @override
  String get overviewRemainingPerDayLabel => '剩餘可用/天';

  @override
  String get trashMenuItem => '回收站';

  @override
  String get auditMenuItem => '最近變更';

  @override
  String get trashTitle => '回收站';

  @override
  String get trashEmpty => '回收站為空';

  @override
  String get restoreButton => '還原';

  @override
  String get auditTitle => '最近變更';

  @override
  String get auditEmpty => '暫無變更記錄';

  @override
  String get auditEmptySubtitle =>
      '此處記錄本裝置上對行程、支出的刪除與還原操作。刪除或還原一筆資料後，會在此顯示一條記錄。';

  @override
  String get trashEmptySubtitle => '已刪除的行程與支出會暫存在此一段時間，可在下方列表中還原。';

  @override
  String get expenseQuickTemplateTitle => '快捷模板';

  @override
  String get byPersonFairnessTitle => '公平度排行';

  @override
  String get byDayHeatmapTitle => '日曆熱力';

  @override
  String get byDayTrendTitle => '每日趨勢';

  @override
  String get byDayTrendHint => '柱高表示當日消費總額；點擊柱子查看金額與筆數';

  @override
  String get byDayTrendAmountLegend => '支付總金額';

  @override
  String get byDayTrendCountLegend => '支付筆數';

  @override
  String byDayTrendPeakLabel(
    Object dayLabel,
    Object amountText,
    Object countText,
  ) {
    return '金額峰值：$dayLabel · $amountText · 筆數峰值 $countText';
  }

  @override
  String get byDayTrendTapHint => '點擊圖表查看當日總金額與支付筆數；再次點擊同一天或長按可清除';

  @override
  String get byDayTrendYAxisLabel => '縱軸：金額';

  @override
  String get byDayTrendXAxisLabel => '橫軸：日期';

  @override
  String byDayTrendDayDetail(
    Object dayLabel,
    Object amountText,
    Object countText,
  ) {
    return '$dayLabel · $amountText · $countText 筆';
  }

  @override
  String get overviewLargestExpenseAttributionLabel => '最大單筆歸因';

  @override
  String overviewCategoryAnomalyText(Object category, Object percent) {
    return '本次行程 Top1 分類「$category」比歷史均值高 $percent%';
  }

  @override
  String get dataSelfCheckTooltip => '資料自檢';

  @override
  String get dataSelfCheckTitle => '資料一致性檢查';

  @override
  String get dataSelfCheckPassed => '分攤資料一致';

  @override
  String get bulkChangeCategory => '批量改分類';

  @override
  String get bulkChangePayer => '批量改付款人';

  @override
  String get opsSettingsMenuItem => '運維設定';

  @override
  String get opsSettingsTitle => '運維設定';

  @override
  String get backupFrequencyTitle => '自動備份頻率';

  @override
  String get backupFrequencyHint => '設定自動備份執行間隔';

  @override
  String get userFacingNetworkError => '網路異常，請檢查連線後重試。';

  @override
  String get syncSectionTitle => '雲端同步';

  @override
  String get syncLastSuccessNever => '本裝置尚未成功完成過雲端同步。';

  @override
  String syncLastSuccessAt(Object dateTime) {
    return '上次雲端同步成功：$dateTime';
  }

  @override
  String get syncNowButton => '立即同步';

  @override
  String get syncUnavailableNotConfigured =>
      '目前建置未設定 Supabase（缺少 dart-define）。';

  @override
  String get syncUnavailableNeedSignIn => '登入後即可與雲端同步。';

  @override
  String get syncUnavailableNeedEmailVerify => '請先完成信箱驗證以啟用雲端同步。';

  @override
  String get syncCompletedSnack => '雲端同步已完成。';

  @override
  String get syncFailedSnack => '雲端同步未完成，請檢查網路後重試。';

  @override
  String get performancePanelTitle => 'Build 次數面板';

  @override
  String get performancePanelEmpty => '暫無建置統計';

  @override
  String get tripCardSortMenuTooltip => '成員排序';

  @override
  String get byDayResetFilters => '重置';

  @override
  String get tripCardRiskLow => '低';

  @override
  String get tripCardRiskMedium => '中';

  @override
  String get tripCardRiskHigh => '高';

  @override
  String tripCardRiskLabel(Object level) {
    return '風險：$level';
  }

  @override
  String get importDiagnosticsImportFixedButton => '使用修復結果匯入';

  @override
  String get emptyStateActionHint => '可嘗試調整篩選條件或新增記錄。';

  @override
  String get planTabLabel => '規劃';

  @override
  String get planPackingTitle => '出行物品';

  @override
  String planPackingCountLabel(Object count) {
    return '物品 $count';
  }

  @override
  String get planPackingEmpty => '暫無物品';

  @override
  String get planPackingRequired => '必帶';

  @override
  String get planPackingNote => '備註';

  @override
  String get planAddPacking => '新增物品';

  @override
  String get planEditPacking => '編輯物品';

  @override
  String get planChecklistTitle => '檢查清單';

  @override
  String planChecklistCountLabel(Object count) {
    return '清單 $count';
  }

  @override
  String get planChecklistEmpty => '暫無清單項';

  @override
  String get planAddChecklist => '新增清單項';

  @override
  String get planEditChecklist => '編輯清單項';

  @override
  String get planSetReminder => '設定提醒';

  @override
  String get planReminderNotSet => '未設定提醒';

  @override
  String planReminderAt(Object timeText) {
    return '提醒時間：$timeText';
  }

  @override
  String get planDefaultReminderEnabled => '清單提醒';

  @override
  String planDefaultReminderAt(Object timeText) {
    return '提醒時間：$timeText';
  }

  @override
  String get planByDayTitle => '每日計劃';

  @override
  String get planMasterTitle => '行程計劃';

  @override
  String get planEditingStatusEditing => '編輯中';

  @override
  String get planEditingStatusSaved => '已自動儲存';

  @override
  String get planTravelDateTimeLabel => '日期時間';

  @override
  String get planTravelDateTimeNotSet => '未設定';

  @override
  String get planTravelPickDateTime => '設定';

  @override
  String get planTravelClearDateTime => '清除';

  @override
  String get planViewAllDaysButton => '查看';

  @override
  String get planViewAllDaysTitle => '全部計劃';

  @override
  String planDayNotesCountLabel(Object count) {
    return '每日筆記 $count';
  }

  @override
  String get planDayEmpty => '當天暫無安排';

  @override
  String get planEditDayText => '編輯';

  @override
  String get planDayHint => '填寫當天安排...';

  @override
  String get planAddImage => '新增本地圖片';

  @override
  String get planNoImages => '暫無圖片';

  @override
  String get planImageMissing => '檔案失效';

  @override
  String get planRemoveImage => '移除圖片';

  @override
  String get planImageNoCloudHint => '圖片僅保存在本機，不會同步給其他同行人。';

  @override
  String get planTodayCardTitle => '當天行程';

  @override
  String get planTodayLabel => '當天安排';

  @override
  String get planFirstDayLabel => '首日安排';

  @override
  String get planTripEndedGreeting => '行程已結束，祝你旅途回味常新。';

  @override
  String planOptionalItemsHint(Object count) {
    return '還有 $count 項非必帶物品已折疊，不進入檢查清單';
  }

  @override
  String get planBatchAddPacking => '快速錄入';

  @override
  String planPackingNameField(Object index) {
    return '物品 $index';
  }

  @override
  String get planTravelGlobalSectionTitle => '出行方式';

  @override
  String get planTravelGlobalIntro => '適用於整段行程（與下方按天筆記無關）。';

  @override
  String get planTravelOutboundTitle => '去程';

  @override
  String get planTravelReturnTitle => '回程';

  @override
  String get planTravelMode_plane => '飛機';

  @override
  String get planTravelMode_high_speed_rail => '高鐵';

  @override
  String get planTravelMode_train => '火車';

  @override
  String get planTravelMode_self_drive => '自駕';

  @override
  String get planTravelMode_tour_group => '跟團';

  @override
  String get planTravelMode_other => '其他';

  @override
  String get planTravelModeNotSet => '未選擇';

  @override
  String get planNotificationReminderHint => '需要清單提醒時，請在系統中允許本應用程式發送通知。';

  @override
  String planImagesOnlySummary(Object count) {
    return '含 $count 張圖片';
  }

  @override
  String importDiagnosticsSummaryPlanPacking(Object count) {
    return '計劃-物品：$count';
  }

  @override
  String importDiagnosticsSummaryPlanChecklist(Object count) {
    return '計劃-清單：$count';
  }

  @override
  String importDiagnosticsSummaryPlanDays(Object count) {
    return '計劃-每日安排：$count';
  }

  @override
  String importDiagnosticsSummaryPlanImages(Object count) {
    return '計劃-圖片：$count';
  }

  @override
  String get authPageTitle => '帳號';

  @override
  String get authConfigMissingHint =>
      '尚未設定 Supabase，請使用 SUPABASE_URL 與 SUPABASE_ANON_KEY 啟動。';

  @override
  String get authLoginTab => '登入';

  @override
  String get authRegisterTab => '註冊';

  @override
  String get authEmailLabel => '電子郵件';

  @override
  String get authPasswordLabel => '密碼（至少 6 碼）';

  @override
  String get authRegisterSuccessCheckEmail => '註冊成功，請前往信箱完成驗證。';

  @override
  String get authRateLimitExceeded => '郵件發送過於頻繁，請稍後再試。';

  @override
  String get authInvalidCredentials => '電子郵件或密碼不正確。';

  @override
  String authFailed(Object error) {
    return '驗證失敗：$error';
  }

  @override
  String get authEmailVerifyRequiredHint => '完成信箱驗證後才會開啟雲端同步。';

  @override
  String get loginRequired => '請先登入';

  @override
  String get emailVerifyRequired => '請先完成信箱驗證';

  @override
  String get inviteCodeCreatedTitle => '邀請碼已產生';

  @override
  String inviteCodeCopiedBody(Object code) {
    return '邀請碼：$code\n\n已複製到剪貼簿。';
  }

  @override
  String createInviteFailed(Object error) {
    return '產生邀請碼失敗：$error';
  }

  @override
  String get shareTripMenuItem => '分享行程';

  @override
  String get joinTripMenuItem => '加入行程';

  @override
  String get joinTripDialogTitle => '加入行程';

  @override
  String get joinTripCodeHint => '輸入邀請碼';

  @override
  String get joinButton => '加入';

  @override
  String get tripJoinedSyncing => '已加入行程，正在同步...';

  @override
  String get joinTripProgressMessage => '正在加入行程並同步…';

  @override
  String get joinTripSuccessSnack => '已加入行程，同步完成。';

  @override
  String get homeProfileTooltip => '個人中心';

  @override
  String get homeSettingsTooltip => '設定';

  @override
  String get homeSyncTooltip => '同步與備份';

  @override
  String get homeSyncSheetTitle => '同步與備份';

  @override
  String get homeSettingsSheetTitle => '設定';

  @override
  String joinFailed(Object error) {
    return '加入失敗：$error';
  }

  @override
  String get joinInviteCodeNotFound => '邀請碼不存在';

  @override
  String get joinInviteInvalidData => '邀請碼資料無效';

  @override
  String get joinInviteAlreadyUsed => '此邀請碼已被他人使用。';

  @override
  String get joinInviteExpired => '此邀請已過期。';

  @override
  String get joinTripAlreadyMember => '你已在該行程中。';

  @override
  String get loginRegisterMenuItem => '登入 / 註冊';

  @override
  String get logoutMenuItem => '登出';

  @override
  String get loggedOutToast => '已登出';

  @override
  String logoutFailed(Object error) {
    return '登出失敗：$error';
  }

  @override
  String get logoutDialogTitle => '登出';

  @override
  String get logoutDialogBody => '將在本機登出目前帳號。除非勾選下方選項，否則行程資料仍會保留在本機。';

  @override
  String get logoutDeleteLocalCheckboxLabel => '同時刪除本機該帳號的本地資料庫';

  @override
  String get logoutConfirmButton => '登出';

  @override
  String get authSessionExpiredSnack => '登入已失效，資料仍在本機；重新登入後可繼續同步雲端。';

  @override
  String get tripShareVipRequired => '分享行程或使用邀請碼加入需要 VIP。';

  @override
  String get profileMenuItem => '個人中心';

  @override
  String get profilePageTitle => '個人中心';

  @override
  String get profileSectionAccount => '帳號';

  @override
  String get profileSectionVip => '⭐ VIP';

  @override
  String get profileEmailLabel => '信箱';

  @override
  String get profileEmailVerifiedLabel => '已驗證';

  @override
  String get profileEmailUnverifiedLabel => '未驗證';

  @override
  String profileVipActiveUntil(Object date) {
    return 'VIP 有效至 $date';
  }

  @override
  String get profileVipInactive => '未開通 VIP';

  @override
  String get profileDisplayNameLabel => '顯示名稱';

  @override
  String get profileSaveDisplayName => '儲存顯示名稱';

  @override
  String get profileDisplayNameSaved => '已儲存顯示名稱';

  @override
  String get profileChangePasswordTile => '修改密碼';

  @override
  String get profileChangePasswordTitle => '修改密碼';

  @override
  String get profileNewPasswordLabel => '新密碼（至少 6 位）';

  @override
  String get profileConfirmPasswordLabel => '確認密碼';

  @override
  String get profilePasswordMismatch => '兩次密碼不一致';

  @override
  String get profilePasswordUpdated => '密碼已更新';

  @override
  String get profileActivationTile => '啟用碼';

  @override
  String get activationPageTitle => '啟用 VIP';

  @override
  String get activationCodeLabel => '啟用碼';

  @override
  String get activationRedeemButton => '兌換';

  @override
  String get activationRedeemSuccess => 'VIP 已啟用';

  @override
  String get activationHelpFallback => '請聯絡營運方取得啟用碼。';

  @override
  String get activationCodeEmpty => '請輸入啟用碼';

  @override
  String get activationErrorNotFound => '啟用碼無效';

  @override
  String get activationErrorUsed => '此啟用碼已使用';

  @override
  String get activationErrorExpired => '啟用碼已過期';

  @override
  String get authForgotPasswordButton => '忘記密碼？';

  @override
  String get authForgotPasswordTitle => '重設密碼';

  @override
  String get authForgotPasswordHint => '我們會寄送重設連結到您的信箱。';

  @override
  String get authResetEmailSent => '請查收郵件中的重設連結';

  @override
  String get homeMoreSectionPreferences => '偏好';

  @override
  String get homeMoreSectionTools => '工具';

  @override
  String get homeMoreSectionAbout => '關於';

  @override
  String get expenseLastEditedByYou => '最後由您編輯';

  @override
  String expenseLastEditedByUser(Object userIdPrefix) {
    return '最後編輯 · 協作者 $userIdPrefix';
  }

  @override
  String get auditActionDeleteTrip => '刪除行程';

  @override
  String get auditActionRestoreTrip => '從垃圾桶還原行程';

  @override
  String get auditActionDeleteExpense => '刪除消費';

  @override
  String get auditActionRestoreExpense => '還原消費';

  @override
  String auditActionUnknown(Object action) {
    return '操作：$action';
  }

  @override
  String get backupCsvLabel => 'CSV';

  @override
  String get backupShareSubjectTripCsv => '行程支出 CSV';

  @override
  String get exportSavedDialogTitle => '已儲存檔案';

  @override
  String get exportSavedDialogBody => '匯出已完成。若使用系統分享面板，可將檔案儲存到「檔案」或其他 App。';

  @override
  String get expenseListSortMenuTooltip => '排序';

  @override
  String get expenseListSortDateDesc => '最新在前';

  @override
  String get expenseListSortAmountDesc => '金額 · 由高到低';

  @override
  String get expenseListSortAmountAsc => '金額 · 由低到高';

  @override
  String get expenseListFilteredEmptyTitle => '沒有符合的支出';

  @override
  String get expenseListFilteredEmptySubtitle => '試著調整搜尋或篩選，或清除篩選以查看全部。';

  @override
  String get expenseListClearFiltersButton => '清除篩選';

  @override
  String get activeTripCardBadge => '進行中';

  @override
  String activeTripCardSpentLine(Object spent, Object budget) {
    return '已花 $spent · 預算 $budget';
  }

  @override
  String activeTripCardSpentLineNoBudget(Object spent) {
    return '已花 $spent';
  }

  @override
  String get activeTripCardOpenTrip => '進入行程';

  @override
  String get activeTripCardRecordExpense => '記一筆';

  @override
  String get homeOngoingCarouselSemantic => '進行中的行程，左右滑動可切換。';

  @override
  String get tripTabsOnboardingTitle => '行程頁各分頁做什麼';

  @override
  String get tripTabsOnboardingBody =>
      '總覽：預算與節奏。\n規劃：筆記、打包與提醒。\n按人：每人承擔與建議結算。\n按天：每日彙總、柱狀趨勢圖，以及下方的人×天費用矩陣。\n提示：可用右上角 ⋮ 選單匯出等更多操作。';

  @override
  String get tripTabsOnboardingGotIt => '知道了';

  @override
  String dataSelfCheckIssueLine(
    Object title,
    Object expenseAmount,
    Object allocAmount,
  ) {
    return '$title：帳單總額 $expenseAmount，分攤明細合計 $allocAmount';
  }

  @override
  String get exportCsvMenuItem => '匯出 CSV';

  @override
  String get tripDetailJumpMatrixMenuItem => '費用矩陣（按天分頁底部）';

  @override
  String get profileCloudFeaturesTitle => '雲端與協作';

  @override
  String get profileCloudFeaturesBody =>
      '登入並驗證信箱後：多裝置同步、邀請碼分享行程（VIP）、與 JSON 備份搭配更安全。\n在上方設定顯示名稱，協作者即可看到是誰最後編輯了支出。';

  @override
  String expenseLastEditedByDisplayName(Object name) {
    return '最後由 $name 編輯';
  }

  @override
  String get expenseLastEditedByCollaboratorAnonymous => '最後由其他已登入協作者編輯';

  @override
  String byDayHeatmapCellSemantics(Object dayLabel, Object amount) {
    return '$dayLabel，支出 $amount';
  }

  @override
  String get shortcutRecordExpenseTitle => '記一筆';

  @override
  String get joinTripSuccessDialogTitle => '已加入行程';

  @override
  String get joinTripSuccessDialogBody => '已加入行程，同步完成。若列表未更新，可下拉重新整理或重新開啟 App。';
}
