// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Travel Budget';

  @override
  String get languageLabel => 'Language';

  @override
  String get themeModeLabel => 'Theme';

  @override
  String get themeModeSystem => 'Follow system';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get languageName_zhHans => 'Simplified Chinese';

  @override
  String get languageName_zhHant => 'Traditional Chinese';

  @override
  String get languageName_en => 'English';

  @override
  String get languageName_ja => 'Japanese';

  @override
  String tripDayLabel(Object dayNum, Object monthDay) {
    return 'Day $dayNum · $monthDay';
  }

  @override
  String tripRangeLabel(Object endDate, Object startDate) {
    return '$startDate — $endDate';
  }

  @override
  String tripCardLine(Object days, Object tripRange) {
    return '$days days · $tripRange';
  }

  @override
  String get currencyLabel_CNY => 'Chinese Yuan (CNY)';

  @override
  String get currencyLabel_USD => 'US Dollar (USD)';

  @override
  String get currencyLabel_EUR => 'Euro (EUR)';

  @override
  String get currencyLabel_JPY => 'Japanese Yen (JPY)';

  @override
  String get currencyLabel_HKD => 'Hong Kong Dollar (HKD)';

  @override
  String get expenseCategory_transport => '✈️ Transport';

  @override
  String get expenseCategory_food => '🍔 Food';

  @override
  String get expenseCategory_lodging => '🏨 Lodging';

  @override
  String get expenseCategory_ticket => '🎫 Tickets';

  @override
  String get expenseCategory_shopping => '🛍️ Shopping';

  @override
  String get expenseCategory_entertainment => '🎬 Entertainment';

  @override
  String get expenseCategory_snacks => '🧋 Snacks & drinks';

  @override
  String get expenseCategory_medical => '💊 Medical';

  @override
  String get expenseCategory_communication => '📱 Comms & data';

  @override
  String get expenseCategory_other => '📌 Other';

  @override
  String get backupJsonLabel => 'Backup JSON';

  @override
  String get backupShareSubjectTrip => 'Travel Budget Trip Backup';

  @override
  String get onboardingWelcomeTitle => 'Hi, welcome aboard';

  @override
  String get onboardingWelcomeMessage =>
      'First time here? We\'ll show a mini walkthrough with the same layout as the real app: Trips → Members → Record expense → Ledger.';

  @override
  String get onboardingLaterButton => 'Later';

  @override
  String get onboardingWalkthroughButton => 'Watch demo';

  @override
  String get tripImportDefaultName => 'Imported trip';

  @override
  String get closeButton => 'Close';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get deleteButton => 'Delete';

  @override
  String get tripNotFound => 'Trip not found';

  @override
  String get expenseEditTitle => 'Edit expense';

  @override
  String get expenseNewTitle => 'Record expense';

  @override
  String get expenseDescriptionEmptyToast => 'Please enter a description';

  @override
  String get expenseAmountInvalidToast => 'Please enter a valid amount';

  @override
  String get expensePayerRequiredToast => 'Please select a payer';

  @override
  String get expensePayerUnselectedHint => 'Not selected';

  @override
  String get expenseSplitMembersEmptyToast =>
      'Please select at least one split member';

  @override
  String get expenseDeleteDialogTitle => 'Delete expense';

  @override
  String get expenseDeleteDialogContent =>
      'Are you sure you want to delete this record?';

  @override
  String get expenseMembersEmptyState => 'Please add members first';

  @override
  String get expenseAmountLabel => 'Amount';

  @override
  String get expenseTitleLabel => 'Description';

  @override
  String get expenseTitleHint => 'Lunch, taxi…';

  @override
  String get expenseTitleOptionalHint => 'Description (optional)';

  @override
  String get expenseUntitledFallback => 'Untitled expense';

  @override
  String get expenseCategoryLabel => 'Category';

  @override
  String get expenseDayDropdownLabel => 'Date (within the trip)';

  @override
  String get expensePayerDropdownLabel => 'Payer';

  @override
  String get expenseSplitMethodLabel => 'Split method';

  @override
  String get expenseSplitAllLabel => 'All members';

  @override
  String get expenseSplitSelectedLabel => 'Specified';

  @override
  String get expenseSplitSingleLabel => 'Single';

  @override
  String get expenseSingleSplitHint => 'Only the payer bears this expense';

  @override
  String get expenseSelectedMembersHint => 'Select members to split';

  @override
  String get expenseSplitPreviewTitle => 'Split preview';

  @override
  String get expenseSplitPreviewExpandButton => 'Show all';

  @override
  String get expenseSplitPreviewCollapseButton => 'Collapse';

  @override
  String get expenseSplitPreviewSelectMembersHint =>
      'Select split members to preview';

  @override
  String get expenseSplitPreviewEmptyHint => 'No split data to preview yet';

  @override
  String get expenseSplitPreviewTotalLabel => 'Total';

  @override
  String get expenseSplitPreviewPayerBadge => 'Paid';

  @override
  String expenseSplitPreviewOthers(Object count) {
    return '+ $count others';
  }

  @override
  String get expenseSplitPreviewTotalMismatchHint =>
      'Split total does not match the expense amount';

  @override
  String get saveExpenseButtonEditLabel => 'Save';

  @override
  String get saveExpenseButtonNewLabel => 'Save record';

  @override
  String get expenseListTitle => 'Expense ledger';

  @override
  String get expenseListSearchHint => 'Search by description';

  @override
  String get expenseListDayFilterLabel => 'Day filter';

  @override
  String get emptyExpenseListTitle => 'No expenses';

  @override
  String get emptyExpenseListSubtitle =>
      'Add your first record using “Record expense” below.';

  @override
  String get addExpenseBottomNavLabel => 'Record expense';

  @override
  String get pleaseAddMembersFirst => 'Please add members first';

  @override
  String get overviewTitle => 'Trip rhythm';

  @override
  String get overviewSpentLabel => 'Spent';

  @override
  String get overviewSpentByDayTitle => 'Daily spending (up to today)';

  @override
  String get overviewTripNotStartedYet => 'The trip has not started yet';

  @override
  String get overviewViewMembersTooltip => 'View member details';

  @override
  String overviewMembersDialogTitle(Object dayLabel) {
    return 'Members on $dayLabel';
  }

  @override
  String get overviewNoMembersData => 'No member spending data';

  @override
  String get overviewCollapseDailyButton => 'Collapse';

  @override
  String get overviewExpandDailyButton => 'Show all...';

  @override
  String get overviewTotalBudgetLabel => 'Total budget';

  @override
  String get overviewRemainingLabel => 'Remaining';

  @override
  String get overviewBudgetSectionTitle => 'Budget status';

  @override
  String get overviewDaysLabel => 'Days';

  @override
  String get overviewMembersLabel => 'Members';

  @override
  String get overviewCategoryStatsTitle => 'Category statistics';

  @override
  String get overviewNoCategoryData => 'No category data yet';

  @override
  String overviewCategorySharePercent(Object percent) {
    return '$percent%';
  }

  @override
  String get overviewExtraStatsTitle => 'More statistics';

  @override
  String get overviewAvgPerMemberLabel => 'Average per member';

  @override
  String get overviewAvgPerSpentDayLabel => 'Average per spending day';

  @override
  String get overviewRecordedExpensesCountLabel => 'Recorded expenses';

  @override
  String get overviewTopSpendingDayLabel => 'Highest spending day';

  @override
  String get overviewTodaySpentLabel => 'Spent today';

  @override
  String get overviewLargestExpenseLabel => 'Largest expense';

  @override
  String get overviewBudgetUsedPercentLabel => 'Budget used';

  @override
  String get overviewSpendingPaceLabel => 'Spending pace';

  @override
  String get overviewPaceCompareTitle => 'Pace comparison';

  @override
  String get overviewTimeProgressLabel => 'Time';

  @override
  String get overviewBudgetProgressLabel => 'Budget';

  @override
  String overviewPaceFasterLabel(Object percent) {
    return '$percent% faster than trip schedule';
  }

  @override
  String overviewPaceSlowerLabel(Object percent) {
    return '$percent% slower than trip schedule';
  }

  @override
  String get overviewSuggestionTitle =>
      'Suggested per person/day quota (grid split)';

  @override
  String get overviewHintTitle => 'Tip';

  @override
  String get overviewHintBody =>
      'Use “Matrix” for a people × days table: in each cell, compare what someone paid that day with their split share. Header rows show day totals and labels. Trip budget adds a gentle over-quota tint.';

  @override
  String get byPersonSettlementHintTitle => 'Settlement suggestions';

  @override
  String get byPersonHideSettlementButton => 'Hide';

  @override
  String get byPersonShowSettlementButton => 'Show';

  @override
  String get byPersonCopySettlementButton => 'Copy';

  @override
  String get byPersonSettlementCopiedToast => 'Settlement suggestions copied';

  @override
  String byPersonSettlementTransferLine(
    Object fromName,
    Object toName,
    Object amount,
  ) {
    return '$fromName pays $toName $amount';
  }

  @override
  String byPersonPaidLabel(Object amount) {
    return 'Paid: $amount';
  }

  @override
  String byPersonShouldShareLabel(Object amount) {
    return 'Should share: $amount';
  }

  @override
  String byPersonSplitMembersLabel(Object names) {
    return 'Split: $names';
  }

  @override
  String get byPersonRolePaidAndShared => 'Paid + shared';

  @override
  String get byPersonRolePaidOnly => 'Paid only';

  @override
  String get byPersonRoleSharedOnly => 'Shared only';

  @override
  String byPersonNetReceivableLabel(Object amount) {
    return 'Receivable: $amount';
  }

  @override
  String byPersonNetPayableLabel(Object amount) {
    return 'Payable: $amount';
  }

  @override
  String get byPersonNetSettledLabel => 'Settled';

  @override
  String byPersonSettlementCopyTitle(Object tripName) {
    return 'Settlement suggestions for $tripName';
  }

  @override
  String byPersonPercentLine(Object percent) {
    return '$percent% of recorded expenses for this trip';
  }

  @override
  String get byDaySortLabel => 'Sort details';

  @override
  String get byDaySortAmountDesc => 'Amount (high to low)';

  @override
  String get byDaySortAmountAsc => 'Amount (low to high)';

  @override
  String get byDaySortLatestFirst => 'Latest first';

  @override
  String get byDayFilterCategoryLabel => 'Category filter';

  @override
  String get byDayFilterAllOption => 'All';

  @override
  String get byDayFilterPayerLabel => 'Payer filter';

  @override
  String get byDayNoMatchingExpenses => 'No expenses match current filters';

  @override
  String byDaySplitMembersLabel(Object names) {
    return 'Split: $names';
  }

  @override
  String get matrixTableTitle => 'People × days';

  @override
  String get matrixTableIntro =>
      'Each cell: top = that member’s out-of-pocket total as payer that day; bottom = their split share that day. Colors compare the two. The row under the day labels shows total logged spend per day.';

  @override
  String matrixBudgetHintLine(Object moneyText) {
    return 'Budget guide: about $moneyText per person-day · split line gets an extra tint when over';
  }

  @override
  String get matrixNoBudgetTableHint =>
      'No trip budget — only payer vs. share background colors apply.';

  @override
  String get matrixLegendPaidShort => 'Paid (as payer)';

  @override
  String get matrixLegendShareShort => 'Split share';

  @override
  String get matrixLegendBalanced => 'Paid = share';

  @override
  String get matrixLegendPaidMore => 'Paid more than share';

  @override
  String get matrixLegendShareMore => 'Share higher than paid';

  @override
  String get matrixStatSummaryTitle => 'At a glance';

  @override
  String matrixStatMismatchCells(Object count) {
    return '$count person-day cells where payer total ≠ split share';
  }

  @override
  String matrixStatBudgetProgress(Object budgetPct, Object timePct) {
    return '$budgetPct% of budget used · $timePct% of trip time elapsed';
  }

  @override
  String get matrixStatNoBudgetForProgress =>
      'Set a trip budget to compare spending pace with trip progress.';

  @override
  String get matrixDayBillsRowLabel => 'Day spend';

  @override
  String get matrixCornerLabel => 'People \\ Day';

  @override
  String matrixScrollAlignText(Object firstDayLabel) {
    return 'Day 1 is the first calendar day of this trip ($firstDayLabel).';
  }

  @override
  String get tripMembersTitle => 'Companions';

  @override
  String get cannotRemoveMemberReferencedContent =>
      'This member is referenced in expenses and cannot be removed';

  @override
  String get tripMustKeepAtLeastOneMemberError =>
      'At least one member must remain to record expenses';

  @override
  String get removeMemberDialogTitle => 'Remove member';

  @override
  String confirmRemoveMemberContent(Object personName) {
    return 'Are you sure you want to remove “$personName”?';
  }

  @override
  String get removeMemberButtonLabel => 'Remove';

  @override
  String get addMemberBottomNavLabel => 'Add members';

  @override
  String get addMemberDialogTitle => 'New member';

  @override
  String get memberNameFieldLabel => 'Name';

  @override
  String get memberNameFieldHint => 'e.g. Xiao Wang';

  @override
  String get addMemberDialogAddButtonLabel => 'Add';

  @override
  String addMemberFailedSnack(Object error) {
    return 'Add failed: $error';
  }

  @override
  String get defaultMemberName => 'Me';

  @override
  String get tripNameEmptyToast => 'Please enter a trip name';

  @override
  String get tripDateRangePickToast => 'Please select a date range';

  @override
  String get tripEndBeforeStartToast =>
      'End date cannot be earlier than start date';

  @override
  String get tripBudgetInvalidToast => 'Invalid budget amount format';

  @override
  String get tripMembersEmptyToast =>
      'Please add at least one travel companion';

  @override
  String get tripFormEditTitle => 'Edit trip';

  @override
  String get tripFormNewTitle => 'New trip';

  @override
  String get tripNameLabel => 'Trip name';

  @override
  String get tripNameHintExample => 'e.g. Kyoto spring';

  @override
  String get tripDateSectionTitle => 'Trip dates';

  @override
  String get tripDatePickHint => 'Tap to select';

  @override
  String get currencyPickerLabel => 'Currency';

  @override
  String get totalBudgetOptionalLabel => 'Total budget (optional)';

  @override
  String get totalBudgetOptionalHint => 'Leave empty to only track expenses';

  @override
  String get tripMembersSectionTitle => 'Travel companions';

  @override
  String tripMemberFieldLabel(Object index) {
    return 'Member $index';
  }

  @override
  String get saveTripButtonEditLabel => 'Save';

  @override
  String get createAndEnterButtonLabel => 'Create and enter';

  @override
  String get exportBackupSavedSnack => 'Backup saved';

  @override
  String exportFailedSnack(Object error) {
    return 'Export failed: $error';
  }

  @override
  String errorCenterText(Object error) {
    return 'Error: $error';
  }

  @override
  String get tripNotFoundOrDeletedMessage =>
      'Trip not found or has been deleted';

  @override
  String get returnButtonLabel => 'Back';

  @override
  String get ledgerTooltip => 'Expense ledger';

  @override
  String get exportJsonTooltip => 'Export JSON';

  @override
  String get membersTooltip => 'Members';

  @override
  String get editTripTooltip => 'Edit trip';

  @override
  String get overviewTabLabel => 'Overview';

  @override
  String get byPersonTabLabel => 'By person';

  @override
  String get byDayTabLabel => 'By day';

  @override
  String get matrixTabLabel => 'Matrix';

  @override
  String selectedTripsTitle(Object count) {
    return '$count selected';
  }

  @override
  String get exitMultiSelectTooltip => 'Exit multi-select';

  @override
  String get selectAllButton => 'Select all';

  @override
  String get exportSelectedTooltip => 'Export selected';

  @override
  String get importTripsMenuItem => 'Import trips from file';

  @override
  String get multiExportBackupMenuItem => 'Multi-select / Export backup';

  @override
  String get moreActionsMenuItem => 'More actions';

  @override
  String get aboutMenuItem => 'About';

  @override
  String get donateMenuItem => 'Donate / Support';

  @override
  String get aboutDialogTitle => 'About';

  @override
  String get aboutDialogContent =>
      'Travel Budget\n\nTrack travel expenses locally, and view splits by person and day. Data stays on this device; JSON backups are saved and shared by you.';

  @override
  String get donateDialogTitle => 'Donate / Support';

  @override
  String get donateDialogContent =>
      'Thanks for using Travel Budget. If you\'d like to support ongoing improvements, please leave a review in the app store or recommend the app to friends who need expense tracking and trip splitting.';

  @override
  String loadTripsFailed(Object error) {
    return 'Failed to load: $error';
  }

  @override
  String get emptyTripsTitle => 'No trips yet';

  @override
  String get emptyTripsSubtitle =>
      'Use “New Trip” at the bottom to add your first trip,\nthen start recording expenses and viewing splits.';

  @override
  String get newTripButtonLabel => 'New Trip';

  @override
  String get tripListSearchHint => 'Search trips';

  @override
  String get tripListSortLabel => 'Sort trips';

  @override
  String get tripListSortRecentlyUpdated => 'Recently updated';

  @override
  String get tripListSortStartDate => 'Start date';

  @override
  String get tripListSortBudgetRisk => 'Budget risk';

  @override
  String get exportTripsNoSelectionPrompt =>
      'Please select trips to export first';

  @override
  String importTripsSuccess(Object count) {
    return 'Imported $count trip(s)';
  }

  @override
  String importTripsFailed(Object error) {
    return 'Import failed: $error';
  }

  @override
  String exportTripsFailed(Object error) {
    return 'Export failed: $error';
  }

  @override
  String get deleteTripDialogTitle => 'Delete trip';

  @override
  String get deleteTripDialogContent =>
      'This will delete all expenses and members in this trip and cannot be undone.';

  @override
  String tripCardUsedLabel(Object amount) {
    return 'Used $amount';
  }

  @override
  String tripCardBudgetLabel(Object amount) {
    return 'Budget $amount';
  }

  @override
  String tripCardPerMemberLabel(Object amount) {
    return 'Per member $amount';
  }

  @override
  String tripCardDailyRemainingBudgetLabel(Object amount) {
    return 'Remaining per day $amount';
  }

  @override
  String get tripCardMemberActualSpendTitle => 'Member actual spending';

  @override
  String tripCardMoreMembersHint(Object count) {
    return '+ $count more members';
  }

  @override
  String get tripCardCollapseMembersButton => 'Collapse';

  @override
  String tripCardMemberSummaryTitle(Object name) {
    return '$name recent summary';
  }

  @override
  String tripCardMemberSummaryPaidLabel(Object amount) {
    return 'Recent paid total: $amount';
  }

  @override
  String get tripCardMemberSummaryEmpty => 'No recent records';

  @override
  String tripCardRecordedLabel(Object amount) {
    return 'Recorded $amount';
  }

  @override
  String get tripCardQuickLedger => 'Ledger';

  @override
  String get tripCardQuickEdit => 'Edit';

  @override
  String get tripCardQuickMembers => 'Members';

  @override
  String get tripCardStatsExpandTitle => 'Budget & breakdown';

  @override
  String get importDiagnosticsTitle => 'Import diagnostics';

  @override
  String get importDiagnosticsReady => 'Ready to import';

  @override
  String get importDiagnosticsBlocked => 'Cannot import this file';

  @override
  String importDiagnosticsSummaryTrips(Object count) {
    return 'Trips: $count';
  }

  @override
  String importDiagnosticsSummaryPersons(Object count) {
    return 'Members: $count';
  }

  @override
  String importDiagnosticsSummaryExpenses(Object count) {
    return 'Expenses: $count';
  }

  @override
  String importDiagnosticsSummaryAllocations(Object count) {
    return 'Allocations: $count';
  }

  @override
  String get importDiagnosticsAutoFixApplied =>
      'Auto-fix applied for recoverable issues';

  @override
  String get importDiagnosticsNoAutoFix => 'No auto-fix needed';

  @override
  String get importDiagnosticsIssuesTitle => 'Diagnostics details';

  @override
  String get importDiagnosticsNoIssues => 'No issues found';

  @override
  String get importDiagnosticsImportButton => 'Import data';

  @override
  String get importDiagnosticsImportDisabledButton =>
      'Fix required before import';

  @override
  String get importIssueInvalidJson => 'Invalid JSON format';

  @override
  String get importIssueInvalidRoot => 'Invalid root structure';

  @override
  String get importIssueUnsupportedSchema => 'Unsupported schema version';

  @override
  String get importIssueMissingTrips => 'Missing trips array';

  @override
  String get importIssueEmptyTrips => 'No trips found';

  @override
  String get importIssueSkipInvalidTripItems => 'Skipped invalid trip items';

  @override
  String get importIssueMissingTrip => 'Missing trip object';

  @override
  String get importIssueMissingCoreLists =>
      'Missing persons/expenses/allocations';

  @override
  String get importIssueFixTripName => 'Trip name auto-filled';

  @override
  String get importIssueSkipInvalidPerson => 'Invalid member skipped';

  @override
  String get importIssueFixSelectedToPayerOnly =>
      'Invalid selected split fixed to payer-only';

  @override
  String get importIssueNoValidPerson => 'No valid member left';

  @override
  String get importIssueNoRecoverableTrips => 'No recoverable trips';

  @override
  String get importIssueUnknown => 'Unknown issue';

  @override
  String get tripCardOverSpeedBadge => 'Overspeed spending';

  @override
  String get tripCardSortByAmount => 'Amount';

  @override
  String get tripCardSortByName => 'Name';

  @override
  String get overviewRemainingPerDayLabel => 'Remaining / day';

  @override
  String get trashMenuItem => 'Trash';

  @override
  String get auditMenuItem => 'Recent changes';

  @override
  String get trashTitle => 'Trash';

  @override
  String get trashEmpty => 'Trash is empty';

  @override
  String get restoreButton => 'Restore';

  @override
  String get auditTitle => 'Recent changes';

  @override
  String get auditEmpty => 'No recent changes';

  @override
  String get expenseQuickTemplateTitle => 'Quick templates';

  @override
  String get byPersonFairnessTitle => 'Fairness ranking';

  @override
  String get byDayHeatmapTitle => 'Daily heatmap';

  @override
  String get byDayTrendTitle => 'Daily trend';

  @override
  String get byDayTrendHint =>
      'Dual-line chart: amount and payment count by date';

  @override
  String get byDayTrendAmountLegend => 'Amount';

  @override
  String get byDayTrendCountLegend => 'Count';

  @override
  String byDayTrendPeakLabel(
    Object dayLabel,
    Object amountText,
    Object countText,
  ) {
    return 'Peak amount: $dayLabel · $amountText · peak count $countText';
  }

  @override
  String get byDayTrendTapHint =>
      'Tap the chart for a day’s amount and payment count. Tap the same day again or long-press to clear';

  @override
  String byDayTrendDayDetail(
    Object dayLabel,
    Object amountText,
    Object countText,
  ) {
    return '$dayLabel · $amountText · $countText payments';
  }

  @override
  String get overviewLargestExpenseAttributionLabel =>
      'Largest expense attribution';

  @override
  String overviewCategoryAnomalyText(Object category, Object percent) {
    return 'Top category $category is $percent% higher than historical average';
  }

  @override
  String get dataSelfCheckTooltip => 'Data self-check';

  @override
  String get dataSelfCheckTitle => 'Data consistency check';

  @override
  String get dataSelfCheckPassed => 'All allocations are consistent';

  @override
  String get bulkChangeCategory => 'Bulk change category';

  @override
  String get bulkChangePayer => 'Bulk change payer';

  @override
  String get opsSettingsMenuItem => 'Ops settings';

  @override
  String get opsSettingsTitle => 'Ops settings';

  @override
  String get backupFrequencyTitle => 'Auto backup frequency';

  @override
  String get backupFrequencyHint => 'Choose how often automatic backups run';

  @override
  String get performancePanelTitle => 'Build count panel';

  @override
  String get performancePanelEmpty => 'No build stats yet';

  @override
  String get tripCardSortMenuTooltip => 'Sort members';

  @override
  String get byDayResetFilters => 'Reset';

  @override
  String get tripCardRiskLow => 'Low';

  @override
  String get tripCardRiskMedium => 'Medium';

  @override
  String get tripCardRiskHigh => 'High';

  @override
  String tripCardRiskLabel(Object level) {
    return 'Risk: $level';
  }

  @override
  String get importDiagnosticsImportFixedButton => 'Import with fixes';

  @override
  String get emptyStateActionHint => 'Try changing filters or add new records.';

  @override
  String get planTabLabel => 'Plan';

  @override
  String get planPackingTitle => 'Packing items';

  @override
  String planPackingCountLabel(Object count) {
    return 'Packing $count';
  }

  @override
  String get planPackingEmpty => 'No packing items yet';

  @override
  String get planPackingRequired => 'Required';

  @override
  String get planPackingNote => 'Note';

  @override
  String get planAddPacking => 'Add packing item';

  @override
  String get planEditPacking => 'Edit packing item';

  @override
  String get planChecklistTitle => 'Checklist';

  @override
  String planChecklistCountLabel(Object count) {
    return 'Checklist $count';
  }

  @override
  String get planChecklistEmpty => 'No checklist items';

  @override
  String get planAddChecklist => 'Add checklist item';

  @override
  String get planEditChecklist => 'Edit checklist item';

  @override
  String get planSetReminder => 'Set reminder';

  @override
  String get planReminderNotSet => 'Reminder not set';

  @override
  String planReminderAt(Object timeText) {
    return 'Reminder: $timeText';
  }

  @override
  String get planDefaultReminderEnabled => 'Checklist reminder';

  @override
  String planDefaultReminderAt(Object timeText) {
    return 'Reminder: $timeText';
  }

  @override
  String get planByDayTitle => 'Day-by-day';

  @override
  String get planMasterTitle => 'Trip plan';

  @override
  String get planEditingStatusEditing => 'Editing';

  @override
  String get planEditingStatusSaved => 'Auto-saved';

  @override
  String get planTravelDateTimeLabel => 'Date & time';

  @override
  String get planTravelDateTimeNotSet => 'Not set';

  @override
  String get planTravelPickDateTime => 'Set';

  @override
  String get planTravelClearDateTime => 'Clear';

  @override
  String get planViewAllDaysButton => 'View';

  @override
  String get planViewAllDaysTitle => 'All daily plans';

  @override
  String planDayNotesCountLabel(Object count) {
    return 'Day notes $count';
  }

  @override
  String get planDayEmpty => 'Nothing added for this day yet';

  @override
  String get planEditDayText => 'Edit';

  @override
  String get planDayHint => 'Notes, links, or reminders for this day…';

  @override
  String get planAddImage => 'Add local images';

  @override
  String get planNoImages => 'No images';

  @override
  String get planImageMissing => 'Missing file';

  @override
  String get planRemoveImage => 'Remove image';

  @override
  String get planTodayCardTitle => 'Today\'s plan';

  @override
  String get planTodayLabel => 'Today';

  @override
  String get planFirstDayLabel => 'First day';

  @override
  String get planTripEndedGreeting =>
      'Trip completed. Hope you had a wonderful journey.';

  @override
  String planOptionalItemsHint(Object count) {
    return '$count optional items are hidden from checklist';
  }

  @override
  String get planBatchAddPacking => 'Quick entry';

  @override
  String planPackingNameField(Object index) {
    return 'Item $index';
  }

  @override
  String get planTravelGlobalSectionTitle => 'Travel mode';

  @override
  String get planTravelGlobalIntro =>
      'Applies to the whole trip (not tied to a single day in the list below).';

  @override
  String get planTravelOutboundTitle => 'Outbound';

  @override
  String get planTravelReturnTitle => 'Return';

  @override
  String get planTravelMode_plane => 'Flight';

  @override
  String get planTravelMode_high_speed_rail => 'High-speed train';

  @override
  String get planTravelMode_train => 'Train (conventional)';

  @override
  String get planTravelMode_self_drive => 'Car / driving';

  @override
  String get planTravelMode_tour_group => 'Group tour';

  @override
  String get planTravelMode_other => 'Other';

  @override
  String get planTravelModeNotSet => 'Not set';

  @override
  String get planNotificationReminderHint =>
      'Allow notifications if you want checklist reminders to appear.';

  @override
  String planImagesOnlySummary(Object count) {
    return '$count image(s)';
  }

  @override
  String importDiagnosticsSummaryPlanPacking(Object count) {
    return 'Plan packing: $count';
  }

  @override
  String importDiagnosticsSummaryPlanChecklist(Object count) {
    return 'Plan checklist: $count';
  }

  @override
  String importDiagnosticsSummaryPlanDays(Object count) {
    return 'Plan day notes: $count';
  }

  @override
  String importDiagnosticsSummaryPlanImages(Object count) {
    return 'Plan images: $count';
  }
}
