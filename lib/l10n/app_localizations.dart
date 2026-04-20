import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel Budget'**
  String get appTitle;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @themeModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeModeLabel;

  /// No description provided for @themeModeSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow system'**
  String get themeModeSystem;

  /// No description provided for @themeModeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeModeLight;

  /// No description provided for @themeModeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeModeDark;

  /// No description provided for @languageName_zhHans.
  ///
  /// In en, this message translates to:
  /// **'Simplified Chinese'**
  String get languageName_zhHans;

  /// No description provided for @languageName_zhHant.
  ///
  /// In en, this message translates to:
  /// **'Traditional Chinese'**
  String get languageName_zhHant;

  /// No description provided for @languageName_en.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName_en;

  /// No description provided for @languageName_ja.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get languageName_ja;

  /// No description provided for @tripDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Day {dayNum} · {monthDay}'**
  String tripDayLabel(Object dayNum, Object monthDay);

  /// No description provided for @tripRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'{startDate} — {endDate}'**
  String tripRangeLabel(Object endDate, Object startDate);

  /// No description provided for @tripCardLine.
  ///
  /// In en, this message translates to:
  /// **'{days} days · {tripRange}'**
  String tripCardLine(Object days, Object tripRange);

  /// No description provided for @currencyLabel_CNY.
  ///
  /// In en, this message translates to:
  /// **'Chinese Yuan (CNY)'**
  String get currencyLabel_CNY;

  /// No description provided for @currencyLabel_USD.
  ///
  /// In en, this message translates to:
  /// **'US Dollar (USD)'**
  String get currencyLabel_USD;

  /// No description provided for @currencyLabel_EUR.
  ///
  /// In en, this message translates to:
  /// **'Euro (EUR)'**
  String get currencyLabel_EUR;

  /// No description provided for @currencyLabel_JPY.
  ///
  /// In en, this message translates to:
  /// **'Japanese Yen (JPY)'**
  String get currencyLabel_JPY;

  /// No description provided for @currencyLabel_HKD.
  ///
  /// In en, this message translates to:
  /// **'Hong Kong Dollar (HKD)'**
  String get currencyLabel_HKD;

  /// No description provided for @expenseCategory_transport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get expenseCategory_transport;

  /// No description provided for @expenseCategory_food.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get expenseCategory_food;

  /// No description provided for @expenseCategory_lodging.
  ///
  /// In en, this message translates to:
  /// **'Lodging'**
  String get expenseCategory_lodging;

  /// No description provided for @expenseCategory_ticket.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get expenseCategory_ticket;

  /// No description provided for @expenseCategory_shopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get expenseCategory_shopping;

  /// No description provided for @expenseCategory_entertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get expenseCategory_entertainment;

  /// No description provided for @expenseCategory_snacks.
  ///
  /// In en, this message translates to:
  /// **'Snacks & drinks'**
  String get expenseCategory_snacks;

  /// No description provided for @expenseCategory_medical.
  ///
  /// In en, this message translates to:
  /// **'Medical'**
  String get expenseCategory_medical;

  /// No description provided for @expenseCategory_communication.
  ///
  /// In en, this message translates to:
  /// **'Comms & data'**
  String get expenseCategory_communication;

  /// No description provided for @expenseCategory_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get expenseCategory_other;

  /// No description provided for @backupJsonLabel.
  ///
  /// In en, this message translates to:
  /// **'Backup JSON'**
  String get backupJsonLabel;

  /// No description provided for @backupShareSubjectTrip.
  ///
  /// In en, this message translates to:
  /// **'Travel Budget Trip Backup'**
  String get backupShareSubjectTrip;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Hi, welcome aboard'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'First time here? We\'ll show a mini walkthrough with the same layout as the real app: Trips → Members → Record expense → Ledger.'**
  String get onboardingWelcomeMessage;

  /// No description provided for @onboardingLaterButton.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get onboardingLaterButton;

  /// No description provided for @onboardingWalkthroughButton.
  ///
  /// In en, this message translates to:
  /// **'Watch demo'**
  String get onboardingWalkthroughButton;

  /// No description provided for @tripImportDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Imported trip'**
  String get tripImportDefaultName;

  /// No description provided for @closeButton.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeButton;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// No description provided for @tripNotFound.
  ///
  /// In en, this message translates to:
  /// **'Trip not found'**
  String get tripNotFound;

  /// No description provided for @expenseEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit expense'**
  String get expenseEditTitle;

  /// No description provided for @expenseNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Record expense'**
  String get expenseNewTitle;

  /// No description provided for @expenseDescriptionEmptyToast.
  ///
  /// In en, this message translates to:
  /// **'Please enter a description'**
  String get expenseDescriptionEmptyToast;

  /// No description provided for @expenseAmountInvalidToast.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get expenseAmountInvalidToast;

  /// No description provided for @expensePayerRequiredToast.
  ///
  /// In en, this message translates to:
  /// **'Please select a payer'**
  String get expensePayerRequiredToast;

  /// No description provided for @expensePayerUnselectedHint.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get expensePayerUnselectedHint;

  /// No description provided for @expenseSplitMembersEmptyToast.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one split member'**
  String get expenseSplitMembersEmptyToast;

  /// No description provided for @expenseDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete expense'**
  String get expenseDeleteDialogTitle;

  /// No description provided for @expenseDeleteDialogContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this record?'**
  String get expenseDeleteDialogContent;

  /// No description provided for @expenseMembersEmptyState.
  ///
  /// In en, this message translates to:
  /// **'Please add members first'**
  String get expenseMembersEmptyState;

  /// No description provided for @expenseAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get expenseAmountLabel;

  /// No description provided for @expenseTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get expenseTitleLabel;

  /// No description provided for @expenseTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Lunch, taxi…'**
  String get expenseTitleHint;

  /// No description provided for @expenseTitleOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get expenseTitleOptionalHint;

  /// No description provided for @expenseUntitledFallback.
  ///
  /// In en, this message translates to:
  /// **'Untitled expense'**
  String get expenseUntitledFallback;

  /// No description provided for @expenseCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get expenseCategoryLabel;

  /// No description provided for @expenseDayDropdownLabel.
  ///
  /// In en, this message translates to:
  /// **'Date (within the trip)'**
  String get expenseDayDropdownLabel;

  /// No description provided for @expensePayerDropdownLabel.
  ///
  /// In en, this message translates to:
  /// **'Payer'**
  String get expensePayerDropdownLabel;

  /// No description provided for @expenseSplitMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Split method'**
  String get expenseSplitMethodLabel;

  /// No description provided for @expenseSplitAllLabel.
  ///
  /// In en, this message translates to:
  /// **'All members'**
  String get expenseSplitAllLabel;

  /// No description provided for @expenseSplitSelectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Specified'**
  String get expenseSplitSelectedLabel;

  /// No description provided for @expenseSplitSingleLabel.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get expenseSplitSingleLabel;

  /// No description provided for @expenseSingleSplitHint.
  ///
  /// In en, this message translates to:
  /// **'Only the payer bears this expense'**
  String get expenseSingleSplitHint;

  /// No description provided for @expenseSelectedMembersHint.
  ///
  /// In en, this message translates to:
  /// **'Select members to split'**
  String get expenseSelectedMembersHint;

  /// No description provided for @expenseSplitPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Split preview'**
  String get expenseSplitPreviewTitle;

  /// No description provided for @expenseSplitPreviewExpandButton.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get expenseSplitPreviewExpandButton;

  /// No description provided for @expenseSplitPreviewCollapseButton.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get expenseSplitPreviewCollapseButton;

  /// No description provided for @expenseSplitPreviewSelectMembersHint.
  ///
  /// In en, this message translates to:
  /// **'Select split members to preview'**
  String get expenseSplitPreviewSelectMembersHint;

  /// No description provided for @expenseSplitPreviewEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'No split data to preview yet'**
  String get expenseSplitPreviewEmptyHint;

  /// No description provided for @expenseSplitPreviewTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get expenseSplitPreviewTotalLabel;

  /// No description provided for @expenseSplitPreviewOthers.
  ///
  /// In en, this message translates to:
  /// **'+ {count} others'**
  String expenseSplitPreviewOthers(Object count);

  /// No description provided for @expenseSplitPreviewTotalMismatchHint.
  ///
  /// In en, this message translates to:
  /// **'Split total does not match the expense amount'**
  String get expenseSplitPreviewTotalMismatchHint;

  /// No description provided for @saveExpenseButtonEditLabel.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveExpenseButtonEditLabel;

  /// No description provided for @saveExpenseButtonNewLabel.
  ///
  /// In en, this message translates to:
  /// **'Save record'**
  String get saveExpenseButtonNewLabel;

  /// No description provided for @expenseListTitle.
  ///
  /// In en, this message translates to:
  /// **'Expense ledger'**
  String get expenseListTitle;

  /// No description provided for @expenseListSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by description'**
  String get expenseListSearchHint;

  /// No description provided for @expenseListDayFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Day filter'**
  String get expenseListDayFilterLabel;

  /// No description provided for @emptyExpenseListTitle.
  ///
  /// In en, this message translates to:
  /// **'No expenses'**
  String get emptyExpenseListTitle;

  /// No description provided for @emptyExpenseListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add your first record using “Record expense” below.'**
  String get emptyExpenseListSubtitle;

  /// No description provided for @addExpenseBottomNavLabel.
  ///
  /// In en, this message translates to:
  /// **'Record expense'**
  String get addExpenseBottomNavLabel;

  /// No description provided for @pleaseAddMembersFirst.
  ///
  /// In en, this message translates to:
  /// **'Please add members first'**
  String get pleaseAddMembersFirst;

  /// No description provided for @overviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip rhythm'**
  String get overviewTitle;

  /// No description provided for @overviewSpentLabel.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get overviewSpentLabel;

  /// No description provided for @overviewSpentByDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily spending (up to today)'**
  String get overviewSpentByDayTitle;

  /// No description provided for @overviewTripNotStartedYet.
  ///
  /// In en, this message translates to:
  /// **'The trip has not started yet'**
  String get overviewTripNotStartedYet;

  /// No description provided for @overviewViewMembersTooltip.
  ///
  /// In en, this message translates to:
  /// **'View member details'**
  String get overviewViewMembersTooltip;

  /// No description provided for @overviewMembersDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Members on {dayLabel}'**
  String overviewMembersDialogTitle(Object dayLabel);

  /// No description provided for @overviewNoMembersData.
  ///
  /// In en, this message translates to:
  /// **'No member spending data'**
  String get overviewNoMembersData;

  /// No description provided for @overviewCollapseDailyButton.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get overviewCollapseDailyButton;

  /// No description provided for @overviewExpandDailyButton.
  ///
  /// In en, this message translates to:
  /// **'Show all...'**
  String get overviewExpandDailyButton;

  /// No description provided for @overviewTotalBudgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Total budget'**
  String get overviewTotalBudgetLabel;

  /// No description provided for @overviewRemainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get overviewRemainingLabel;

  /// No description provided for @overviewBudgetSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Budget status'**
  String get overviewBudgetSectionTitle;

  /// No description provided for @overviewDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get overviewDaysLabel;

  /// No description provided for @overviewMembersLabel.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get overviewMembersLabel;

  /// No description provided for @overviewCategoryStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Category statistics'**
  String get overviewCategoryStatsTitle;

  /// No description provided for @overviewNoCategoryData.
  ///
  /// In en, this message translates to:
  /// **'No category data yet'**
  String get overviewNoCategoryData;

  /// No description provided for @overviewCategorySharePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String overviewCategorySharePercent(Object percent);

  /// No description provided for @overviewExtraStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'More statistics'**
  String get overviewExtraStatsTitle;

  /// No description provided for @overviewAvgPerMemberLabel.
  ///
  /// In en, this message translates to:
  /// **'Average per member'**
  String get overviewAvgPerMemberLabel;

  /// No description provided for @overviewAvgPerSpentDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Average per spending day'**
  String get overviewAvgPerSpentDayLabel;

  /// No description provided for @overviewRecordedExpensesCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Recorded expenses'**
  String get overviewRecordedExpensesCountLabel;

  /// No description provided for @overviewTopSpendingDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Highest spending day'**
  String get overviewTopSpendingDayLabel;

  /// No description provided for @overviewTodaySpentLabel.
  ///
  /// In en, this message translates to:
  /// **'Spent today'**
  String get overviewTodaySpentLabel;

  /// No description provided for @overviewLargestExpenseLabel.
  ///
  /// In en, this message translates to:
  /// **'Largest expense'**
  String get overviewLargestExpenseLabel;

  /// No description provided for @overviewBudgetUsedPercentLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget used'**
  String get overviewBudgetUsedPercentLabel;

  /// No description provided for @overviewSpendingPaceLabel.
  ///
  /// In en, this message translates to:
  /// **'Spending pace'**
  String get overviewSpendingPaceLabel;

  /// No description provided for @overviewPaceCompareTitle.
  ///
  /// In en, this message translates to:
  /// **'Pace comparison'**
  String get overviewPaceCompareTitle;

  /// No description provided for @overviewTimeProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get overviewTimeProgressLabel;

  /// No description provided for @overviewBudgetProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get overviewBudgetProgressLabel;

  /// No description provided for @overviewPaceFasterLabel.
  ///
  /// In en, this message translates to:
  /// **'{percent}% faster than trip schedule'**
  String overviewPaceFasterLabel(Object percent);

  /// No description provided for @overviewPaceSlowerLabel.
  ///
  /// In en, this message translates to:
  /// **'{percent}% slower than trip schedule'**
  String overviewPaceSlowerLabel(Object percent);

  /// No description provided for @overviewSuggestionTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggested per person/day quota (grid split)'**
  String get overviewSuggestionTitle;

  /// No description provided for @overviewHintTitle.
  ///
  /// In en, this message translates to:
  /// **'Tip'**
  String get overviewHintTitle;

  /// No description provided for @overviewHintBody.
  ///
  /// In en, this message translates to:
  /// **'Use “Matrix” for a people × days table: in each cell, compare what someone paid that day with their split share. Header rows show day totals and labels. Trip budget adds a gentle over-quota tint.'**
  String get overviewHintBody;

  /// No description provided for @byPersonSettlementHintTitle.
  ///
  /// In en, this message translates to:
  /// **'Settlement suggestions'**
  String get byPersonSettlementHintTitle;

  /// No description provided for @byPersonHideSettlementButton.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get byPersonHideSettlementButton;

  /// No description provided for @byPersonShowSettlementButton.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get byPersonShowSettlementButton;

  /// No description provided for @byPersonCopySettlementButton.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get byPersonCopySettlementButton;

  /// No description provided for @byPersonSettlementCopiedToast.
  ///
  /// In en, this message translates to:
  /// **'Settlement suggestions copied'**
  String get byPersonSettlementCopiedToast;

  /// No description provided for @byPersonSettlementTransferLine.
  ///
  /// In en, this message translates to:
  /// **'{fromName} pays {toName} {amount}'**
  String byPersonSettlementTransferLine(
    Object fromName,
    Object toName,
    Object amount,
  );

  /// No description provided for @byPersonPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid: {amount}'**
  String byPersonPaidLabel(Object amount);

  /// No description provided for @byPersonShouldShareLabel.
  ///
  /// In en, this message translates to:
  /// **'Should share: {amount}'**
  String byPersonShouldShareLabel(Object amount);

  /// No description provided for @byPersonSplitMembersLabel.
  ///
  /// In en, this message translates to:
  /// **'Split: {names}'**
  String byPersonSplitMembersLabel(Object names);

  /// No description provided for @byPersonRolePaidAndShared.
  ///
  /// In en, this message translates to:
  /// **'Paid + shared'**
  String get byPersonRolePaidAndShared;

  /// No description provided for @byPersonRolePaidOnly.
  ///
  /// In en, this message translates to:
  /// **'Paid only'**
  String get byPersonRolePaidOnly;

  /// No description provided for @byPersonRoleSharedOnly.
  ///
  /// In en, this message translates to:
  /// **'Shared only'**
  String get byPersonRoleSharedOnly;

  /// No description provided for @byPersonNetReceivableLabel.
  ///
  /// In en, this message translates to:
  /// **'Receivable: {amount}'**
  String byPersonNetReceivableLabel(Object amount);

  /// No description provided for @byPersonNetPayableLabel.
  ///
  /// In en, this message translates to:
  /// **'Payable: {amount}'**
  String byPersonNetPayableLabel(Object amount);

  /// No description provided for @byPersonNetSettledLabel.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get byPersonNetSettledLabel;

  /// No description provided for @byPersonSettlementCopyTitle.
  ///
  /// In en, this message translates to:
  /// **'Settlement suggestions for {tripName}'**
  String byPersonSettlementCopyTitle(Object tripName);

  /// No description provided for @byPersonPercentLine.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of recorded expenses for this trip'**
  String byPersonPercentLine(Object percent);

  /// No description provided for @byDaySortLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort details'**
  String get byDaySortLabel;

  /// No description provided for @byDaySortAmountDesc.
  ///
  /// In en, this message translates to:
  /// **'Amount (high to low)'**
  String get byDaySortAmountDesc;

  /// No description provided for @byDaySortAmountAsc.
  ///
  /// In en, this message translates to:
  /// **'Amount (low to high)'**
  String get byDaySortAmountAsc;

  /// No description provided for @byDaySortLatestFirst.
  ///
  /// In en, this message translates to:
  /// **'Latest first'**
  String get byDaySortLatestFirst;

  /// No description provided for @byDayFilterCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category filter'**
  String get byDayFilterCategoryLabel;

  /// No description provided for @byDayFilterAllOption.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get byDayFilterAllOption;

  /// No description provided for @byDayFilterPayerLabel.
  ///
  /// In en, this message translates to:
  /// **'Payer filter'**
  String get byDayFilterPayerLabel;

  /// No description provided for @byDayNoMatchingExpenses.
  ///
  /// In en, this message translates to:
  /// **'No expenses match current filters'**
  String get byDayNoMatchingExpenses;

  /// No description provided for @byDaySplitMembersLabel.
  ///
  /// In en, this message translates to:
  /// **'Split: {names}'**
  String byDaySplitMembersLabel(Object names);

  /// No description provided for @matrixTableTitle.
  ///
  /// In en, this message translates to:
  /// **'People × days'**
  String get matrixTableTitle;

  /// No description provided for @matrixTableIntro.
  ///
  /// In en, this message translates to:
  /// **'Each cell: top = that member’s out-of-pocket total as payer that day; bottom = their split share that day. Colors compare the two. The row under the day labels shows total logged spend per day.'**
  String get matrixTableIntro;

  /// No description provided for @matrixBudgetHintLine.
  ///
  /// In en, this message translates to:
  /// **'Budget guide: about {moneyText} per person-day · split line gets an extra tint when over'**
  String matrixBudgetHintLine(Object moneyText);

  /// No description provided for @matrixNoBudgetTableHint.
  ///
  /// In en, this message translates to:
  /// **'No trip budget — only payer vs. share background colors apply.'**
  String get matrixNoBudgetTableHint;

  /// No description provided for @matrixLegendPaidShort.
  ///
  /// In en, this message translates to:
  /// **'Paid (as payer)'**
  String get matrixLegendPaidShort;

  /// No description provided for @matrixLegendShareShort.
  ///
  /// In en, this message translates to:
  /// **'Split share'**
  String get matrixLegendShareShort;

  /// No description provided for @matrixLegendBalanced.
  ///
  /// In en, this message translates to:
  /// **'Paid = share'**
  String get matrixLegendBalanced;

  /// No description provided for @matrixLegendPaidMore.
  ///
  /// In en, this message translates to:
  /// **'Paid more than share'**
  String get matrixLegendPaidMore;

  /// No description provided for @matrixLegendShareMore.
  ///
  /// In en, this message translates to:
  /// **'Share higher than paid'**
  String get matrixLegendShareMore;

  /// No description provided for @matrixStatSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'At a glance'**
  String get matrixStatSummaryTitle;

  /// No description provided for @matrixStatMismatchCells.
  ///
  /// In en, this message translates to:
  /// **'{count} person-day cells where payer total ≠ split share'**
  String matrixStatMismatchCells(Object count);

  /// No description provided for @matrixStatBudgetProgress.
  ///
  /// In en, this message translates to:
  /// **'{budgetPct}% of budget used · {timePct}% of trip time elapsed'**
  String matrixStatBudgetProgress(Object budgetPct, Object timePct);

  /// No description provided for @matrixStatNoBudgetForProgress.
  ///
  /// In en, this message translates to:
  /// **'Set a trip budget to compare spending pace with trip progress.'**
  String get matrixStatNoBudgetForProgress;

  /// No description provided for @matrixDayBillsRowLabel.
  ///
  /// In en, this message translates to:
  /// **'Day spend'**
  String get matrixDayBillsRowLabel;

  /// No description provided for @matrixCornerLabel.
  ///
  /// In en, this message translates to:
  /// **'People \\ Day'**
  String get matrixCornerLabel;

  /// No description provided for @matrixScrollAlignText.
  ///
  /// In en, this message translates to:
  /// **'Day 1 is the first calendar day of this trip ({firstDayLabel}).'**
  String matrixScrollAlignText(Object firstDayLabel);

  /// No description provided for @tripMembersTitle.
  ///
  /// In en, this message translates to:
  /// **'Companions'**
  String get tripMembersTitle;

  /// No description provided for @cannotRemoveMemberReferencedContent.
  ///
  /// In en, this message translates to:
  /// **'This member is referenced in expenses and cannot be removed'**
  String get cannotRemoveMemberReferencedContent;

  /// No description provided for @tripMustKeepAtLeastOneMemberError.
  ///
  /// In en, this message translates to:
  /// **'At least one member must remain to record expenses'**
  String get tripMustKeepAtLeastOneMemberError;

  /// No description provided for @removeMemberDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove member'**
  String get removeMemberDialogTitle;

  /// No description provided for @confirmRemoveMemberContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove “{personName}”?'**
  String confirmRemoveMemberContent(Object personName);

  /// No description provided for @removeMemberButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeMemberButtonLabel;

  /// No description provided for @addMemberBottomNavLabel.
  ///
  /// In en, this message translates to:
  /// **'Add members'**
  String get addMemberBottomNavLabel;

  /// No description provided for @addMemberDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'New member'**
  String get addMemberDialogTitle;

  /// No description provided for @memberNameFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get memberNameFieldLabel;

  /// No description provided for @memberNameFieldHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Xiao Wang'**
  String get memberNameFieldHint;

  /// No description provided for @addMemberDialogAddButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addMemberDialogAddButtonLabel;

  /// No description provided for @addMemberFailedSnack.
  ///
  /// In en, this message translates to:
  /// **'Add failed: {error}'**
  String addMemberFailedSnack(Object error);

  /// No description provided for @defaultMemberName.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get defaultMemberName;

  /// No description provided for @tripNameEmptyToast.
  ///
  /// In en, this message translates to:
  /// **'Please enter a trip name'**
  String get tripNameEmptyToast;

  /// No description provided for @tripDateRangePickToast.
  ///
  /// In en, this message translates to:
  /// **'Please select a date range'**
  String get tripDateRangePickToast;

  /// No description provided for @tripEndBeforeStartToast.
  ///
  /// In en, this message translates to:
  /// **'End date cannot be earlier than start date'**
  String get tripEndBeforeStartToast;

  /// No description provided for @tripBudgetInvalidToast.
  ///
  /// In en, this message translates to:
  /// **'Invalid budget amount format'**
  String get tripBudgetInvalidToast;

  /// No description provided for @tripMembersEmptyToast.
  ///
  /// In en, this message translates to:
  /// **'Please add at least one travel companion'**
  String get tripMembersEmptyToast;

  /// No description provided for @tripFormEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit trip'**
  String get tripFormEditTitle;

  /// No description provided for @tripFormNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New trip'**
  String get tripFormNewTitle;

  /// No description provided for @tripNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Trip name'**
  String get tripNameLabel;

  /// No description provided for @tripNameHintExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. Kyoto spring'**
  String get tripNameHintExample;

  /// No description provided for @tripDateSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip dates'**
  String get tripDateSectionTitle;

  /// No description provided for @tripDatePickHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to select'**
  String get tripDatePickHint;

  /// No description provided for @currencyPickerLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currencyPickerLabel;

  /// No description provided for @totalBudgetOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total budget (optional)'**
  String get totalBudgetOptionalLabel;

  /// No description provided for @totalBudgetOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to only track expenses'**
  String get totalBudgetOptionalHint;

  /// No description provided for @tripMembersSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel companions'**
  String get tripMembersSectionTitle;

  /// No description provided for @tripMemberFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Member {index}'**
  String tripMemberFieldLabel(Object index);

  /// No description provided for @saveTripButtonEditLabel.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveTripButtonEditLabel;

  /// No description provided for @createAndEnterButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Create and enter'**
  String get createAndEnterButtonLabel;

  /// No description provided for @exportBackupSavedSnack.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get exportBackupSavedSnack;

  /// No description provided for @exportFailedSnack.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String exportFailedSnack(Object error);

  /// No description provided for @errorCenterText.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorCenterText(Object error);

  /// No description provided for @tripNotFoundOrDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'Trip not found or has been deleted'**
  String get tripNotFoundOrDeletedMessage;

  /// No description provided for @returnButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get returnButtonLabel;

  /// No description provided for @ledgerTooltip.
  ///
  /// In en, this message translates to:
  /// **'Expense ledger'**
  String get ledgerTooltip;

  /// No description provided for @exportJsonTooltip.
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get exportJsonTooltip;

  /// No description provided for @membersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get membersTooltip;

  /// No description provided for @editTripTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit trip'**
  String get editTripTooltip;

  /// No description provided for @overviewTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overviewTabLabel;

  /// No description provided for @byPersonTabLabel.
  ///
  /// In en, this message translates to:
  /// **'By person'**
  String get byPersonTabLabel;

  /// No description provided for @byDayTabLabel.
  ///
  /// In en, this message translates to:
  /// **'By day'**
  String get byDayTabLabel;

  /// No description provided for @matrixTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Matrix'**
  String get matrixTabLabel;

  /// No description provided for @selectedTripsTitle.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedTripsTitle(Object count);

  /// No description provided for @exitMultiSelectTooltip.
  ///
  /// In en, this message translates to:
  /// **'Exit multi-select'**
  String get exitMultiSelectTooltip;

  /// No description provided for @selectAllButton.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAllButton;

  /// No description provided for @exportSelectedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Export selected'**
  String get exportSelectedTooltip;

  /// No description provided for @importTripsMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get importTripsMenuItem;

  /// No description provided for @multiExportBackupMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get multiExportBackupMenuItem;

  /// No description provided for @moreActionsMenuItem.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moreActionsMenuItem;

  /// No description provided for @aboutMenuItem.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutMenuItem;

  /// No description provided for @donateMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Donate / Support'**
  String get donateMenuItem;

  /// No description provided for @aboutDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutDialogTitle;

  /// No description provided for @aboutDialogContent.
  ///
  /// In en, this message translates to:
  /// **'Travel Budget\n\nTrack travel expenses locally, and view splits by person and day. Data stays on this device; JSON backups are saved and shared by you.'**
  String get aboutDialogContent;

  /// No description provided for @donateDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Donate / Support'**
  String get donateDialogTitle;

  /// No description provided for @donateDialogContent.
  ///
  /// In en, this message translates to:
  /// **'Thanks for using Travel Budget. If you\'d like to support ongoing improvements, please leave a review in the app store or recommend the app to friends who need expense tracking and trip splitting.'**
  String get donateDialogContent;

  /// No description provided for @loadTripsFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load: {error}'**
  String loadTripsFailed(Object error);

  /// No description provided for @emptyTripsTitle.
  ///
  /// In en, this message translates to:
  /// **'No trips yet'**
  String get emptyTripsTitle;

  /// No description provided for @emptyTripsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use “New Trip” at the bottom to add your first trip,\nthen start recording expenses and viewing splits.'**
  String get emptyTripsSubtitle;

  /// No description provided for @newTripButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'New Trip'**
  String get newTripButtonLabel;

  /// No description provided for @tripListSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search trips'**
  String get tripListSearchHint;

  /// No description provided for @tripListSortLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort trips'**
  String get tripListSortLabel;

  /// No description provided for @tripListSortRecentlyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Recently updated'**
  String get tripListSortRecentlyUpdated;

  /// No description provided for @tripListSortStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get tripListSortStartDate;

  /// No description provided for @tripListSortBudgetRisk.
  ///
  /// In en, this message translates to:
  /// **'Budget risk'**
  String get tripListSortBudgetRisk;

  /// No description provided for @exportTripsNoSelectionPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please select trips to export first'**
  String get exportTripsNoSelectionPrompt;

  /// No description provided for @importTripsSuccess.
  ///
  /// In en, this message translates to:
  /// **'Imported {count} trip(s)'**
  String importTripsSuccess(Object count);

  /// No description provided for @importTripsFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String importTripsFailed(Object error);

  /// No description provided for @exportTripsFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String exportTripsFailed(Object error);

  /// No description provided for @deleteTripDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete trip'**
  String get deleteTripDialogTitle;

  /// No description provided for @deleteTripDialogContent.
  ///
  /// In en, this message translates to:
  /// **'This will delete all expenses and members in this trip and cannot be undone.'**
  String get deleteTripDialogContent;

  /// No description provided for @tripCardUsedLabel.
  ///
  /// In en, this message translates to:
  /// **'Used {amount}'**
  String tripCardUsedLabel(Object amount);

  /// No description provided for @tripCardBudgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget {amount}'**
  String tripCardBudgetLabel(Object amount);

  /// No description provided for @tripCardPerMemberLabel.
  ///
  /// In en, this message translates to:
  /// **'Per member {amount}'**
  String tripCardPerMemberLabel(Object amount);

  /// No description provided for @tripCardDailyRemainingBudgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining per day {amount}'**
  String tripCardDailyRemainingBudgetLabel(Object amount);

  /// No description provided for @tripCardMemberActualSpendTitle.
  ///
  /// In en, this message translates to:
  /// **'Member actual spending'**
  String get tripCardMemberActualSpendTitle;

  /// No description provided for @tripCardMoreMembersHint.
  ///
  /// In en, this message translates to:
  /// **'+ {count} more members'**
  String tripCardMoreMembersHint(Object count);

  /// No description provided for @tripCardCollapseMembersButton.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get tripCardCollapseMembersButton;

  /// No description provided for @tripCardMemberSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} recent summary'**
  String tripCardMemberSummaryTitle(Object name);

  /// No description provided for @tripCardMemberSummaryPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Recent paid total: {amount}'**
  String tripCardMemberSummaryPaidLabel(Object amount);

  /// No description provided for @tripCardMemberSummaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No recent records'**
  String get tripCardMemberSummaryEmpty;

  /// No description provided for @tripCardRecordedLabel.
  ///
  /// In en, this message translates to:
  /// **'Recorded {amount}'**
  String tripCardRecordedLabel(Object amount);

  /// No description provided for @tripCardQuickLedger.
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get tripCardQuickLedger;

  /// No description provided for @tripCardQuickEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get tripCardQuickEdit;

  /// No description provided for @tripCardQuickMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get tripCardQuickMembers;

  /// No description provided for @tripCardStatsExpandTitle.
  ///
  /// In en, this message translates to:
  /// **'Budget & breakdown'**
  String get tripCardStatsExpandTitle;

  /// No description provided for @importDiagnosticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Import diagnostics'**
  String get importDiagnosticsTitle;

  /// No description provided for @importDiagnosticsReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to import'**
  String get importDiagnosticsReady;

  /// No description provided for @importDiagnosticsBlocked.
  ///
  /// In en, this message translates to:
  /// **'Cannot import this file'**
  String get importDiagnosticsBlocked;

  /// No description provided for @importDiagnosticsSummaryTrips.
  ///
  /// In en, this message translates to:
  /// **'Trips: {count}'**
  String importDiagnosticsSummaryTrips(Object count);

  /// No description provided for @importDiagnosticsSummaryPersons.
  ///
  /// In en, this message translates to:
  /// **'Members: {count}'**
  String importDiagnosticsSummaryPersons(Object count);

  /// No description provided for @importDiagnosticsSummaryExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses: {count}'**
  String importDiagnosticsSummaryExpenses(Object count);

  /// No description provided for @importDiagnosticsSummaryAllocations.
  ///
  /// In en, this message translates to:
  /// **'Allocations: {count}'**
  String importDiagnosticsSummaryAllocations(Object count);

  /// No description provided for @importDiagnosticsAutoFixApplied.
  ///
  /// In en, this message translates to:
  /// **'Auto-fix applied for recoverable issues'**
  String get importDiagnosticsAutoFixApplied;

  /// No description provided for @importDiagnosticsNoAutoFix.
  ///
  /// In en, this message translates to:
  /// **'No auto-fix needed'**
  String get importDiagnosticsNoAutoFix;

  /// No description provided for @importDiagnosticsIssuesTitle.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics details'**
  String get importDiagnosticsIssuesTitle;

  /// No description provided for @importDiagnosticsNoIssues.
  ///
  /// In en, this message translates to:
  /// **'No issues found'**
  String get importDiagnosticsNoIssues;

  /// No description provided for @importDiagnosticsImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import data'**
  String get importDiagnosticsImportButton;

  /// No description provided for @importDiagnosticsImportDisabledButton.
  ///
  /// In en, this message translates to:
  /// **'Fix required before import'**
  String get importDiagnosticsImportDisabledButton;

  /// No description provided for @importIssueInvalidJson.
  ///
  /// In en, this message translates to:
  /// **'Invalid JSON format'**
  String get importIssueInvalidJson;

  /// No description provided for @importIssueInvalidRoot.
  ///
  /// In en, this message translates to:
  /// **'Invalid root structure'**
  String get importIssueInvalidRoot;

  /// No description provided for @importIssueUnsupportedSchema.
  ///
  /// In en, this message translates to:
  /// **'Unsupported schema version'**
  String get importIssueUnsupportedSchema;

  /// No description provided for @importIssueMissingTrips.
  ///
  /// In en, this message translates to:
  /// **'Missing trips array'**
  String get importIssueMissingTrips;

  /// No description provided for @importIssueEmptyTrips.
  ///
  /// In en, this message translates to:
  /// **'No trips found'**
  String get importIssueEmptyTrips;

  /// No description provided for @importIssueSkipInvalidTripItems.
  ///
  /// In en, this message translates to:
  /// **'Skipped invalid trip items'**
  String get importIssueSkipInvalidTripItems;

  /// No description provided for @importIssueMissingTrip.
  ///
  /// In en, this message translates to:
  /// **'Missing trip object'**
  String get importIssueMissingTrip;

  /// No description provided for @importIssueMissingCoreLists.
  ///
  /// In en, this message translates to:
  /// **'Missing persons/expenses/allocations'**
  String get importIssueMissingCoreLists;

  /// No description provided for @importIssueFixTripName.
  ///
  /// In en, this message translates to:
  /// **'Trip name auto-filled'**
  String get importIssueFixTripName;

  /// No description provided for @importIssueSkipInvalidPerson.
  ///
  /// In en, this message translates to:
  /// **'Invalid member skipped'**
  String get importIssueSkipInvalidPerson;

  /// No description provided for @importIssueFixSelectedToPayerOnly.
  ///
  /// In en, this message translates to:
  /// **'Invalid selected split fixed to payer-only'**
  String get importIssueFixSelectedToPayerOnly;

  /// No description provided for @importIssueNoValidPerson.
  ///
  /// In en, this message translates to:
  /// **'No valid member left'**
  String get importIssueNoValidPerson;

  /// No description provided for @importIssueNoRecoverableTrips.
  ///
  /// In en, this message translates to:
  /// **'No recoverable trips'**
  String get importIssueNoRecoverableTrips;

  /// No description provided for @importIssueUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown issue'**
  String get importIssueUnknown;

  /// No description provided for @tripCardOverSpeedBadge.
  ///
  /// In en, this message translates to:
  /// **'Overspeed spending'**
  String get tripCardOverSpeedBadge;

  /// No description provided for @tripCardSortByAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get tripCardSortByAmount;

  /// No description provided for @tripCardSortByName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get tripCardSortByName;

  /// No description provided for @overviewRemainingPerDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining / day'**
  String get overviewRemainingPerDayLabel;

  /// No description provided for @trashMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get trashMenuItem;

  /// No description provided for @auditMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Recent changes'**
  String get auditMenuItem;

  /// No description provided for @trashTitle.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get trashTitle;

  /// No description provided for @trashEmpty.
  ///
  /// In en, this message translates to:
  /// **'Trash is empty'**
  String get trashEmpty;

  /// No description provided for @restoreButton.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreButton;

  /// No description provided for @auditTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent changes'**
  String get auditTitle;

  /// No description provided for @auditEmpty.
  ///
  /// In en, this message translates to:
  /// **'No recent changes'**
  String get auditEmpty;

  /// No description provided for @auditEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'This list records delete and restore actions for trips and expenses on this device. After you delete or restore an item, an entry appears here.'**
  String get auditEmptySubtitle;

  /// No description provided for @trashEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Deleted trips and expenses are kept here for a limited time so you can restore them from the list below.'**
  String get trashEmptySubtitle;

  /// No description provided for @expenseQuickTemplateTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick templates'**
  String get expenseQuickTemplateTitle;

  /// No description provided for @byPersonFairnessTitle.
  ///
  /// In en, this message translates to:
  /// **'Fairness ranking'**
  String get byPersonFairnessTitle;

  /// No description provided for @byDayHeatmapTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily heatmap'**
  String get byDayHeatmapTitle;

  /// No description provided for @byDayTrendTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily trend'**
  String get byDayTrendTitle;

  /// No description provided for @byDayTrendHint.
  ///
  /// In en, this message translates to:
  /// **'Bar height is total spent that day; tap a bar for amount and payment count'**
  String get byDayTrendHint;

  /// No description provided for @byDayTrendAmountLegend.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get byDayTrendAmountLegend;

  /// No description provided for @byDayTrendCountLegend.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get byDayTrendCountLegend;

  /// No description provided for @byDayTrendPeakLabel.
  ///
  /// In en, this message translates to:
  /// **'Peak amount: {dayLabel} · {amountText} · peak count {countText}'**
  String byDayTrendPeakLabel(
    Object dayLabel,
    Object amountText,
    Object countText,
  );

  /// No description provided for @byDayTrendTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the chart for a day’s amount and payment count. Tap the same day again or long-press to clear'**
  String get byDayTrendTapHint;

  /// No description provided for @byDayTrendYAxisLabel.
  ///
  /// In en, this message translates to:
  /// **'Vertical: amount'**
  String get byDayTrendYAxisLabel;

  /// No description provided for @byDayTrendXAxisLabel.
  ///
  /// In en, this message translates to:
  /// **'Horizontal: day'**
  String get byDayTrendXAxisLabel;

  /// No description provided for @byDayTrendDayDetail.
  ///
  /// In en, this message translates to:
  /// **'{dayLabel} · {amountText} · {countText} payments'**
  String byDayTrendDayDetail(
    Object dayLabel,
    Object amountText,
    Object countText,
  );

  /// No description provided for @overviewLargestExpenseAttributionLabel.
  ///
  /// In en, this message translates to:
  /// **'Largest expense attribution'**
  String get overviewLargestExpenseAttributionLabel;

  /// No description provided for @overviewCategoryAnomalyText.
  ///
  /// In en, this message translates to:
  /// **'Top category {category} is {percent}% higher than historical average'**
  String overviewCategoryAnomalyText(Object category, Object percent);

  /// No description provided for @dataSelfCheckTooltip.
  ///
  /// In en, this message translates to:
  /// **'Data self-check'**
  String get dataSelfCheckTooltip;

  /// No description provided for @dataSelfCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Data consistency check'**
  String get dataSelfCheckTitle;

  /// No description provided for @dataSelfCheckPassed.
  ///
  /// In en, this message translates to:
  /// **'All allocations are consistent'**
  String get dataSelfCheckPassed;

  /// No description provided for @bulkChangeCategory.
  ///
  /// In en, this message translates to:
  /// **'Bulk change category'**
  String get bulkChangeCategory;

  /// No description provided for @bulkChangePayer.
  ///
  /// In en, this message translates to:
  /// **'Bulk change payer'**
  String get bulkChangePayer;

  /// No description provided for @opsSettingsMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Ops settings'**
  String get opsSettingsMenuItem;

  /// No description provided for @opsSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Ops settings'**
  String get opsSettingsTitle;

  /// No description provided for @backupFrequencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto backup frequency'**
  String get backupFrequencyTitle;

  /// No description provided for @backupFrequencyHint.
  ///
  /// In en, this message translates to:
  /// **'Choose how often automatic backups run'**
  String get backupFrequencyHint;

  /// No description provided for @userFacingNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your connection and try again.'**
  String get userFacingNetworkError;

  /// No description provided for @syncSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Cloud sync'**
  String get syncSectionTitle;

  /// No description provided for @syncLastSuccessNever.
  ///
  /// In en, this message translates to:
  /// **'No successful cloud sync on this device yet.'**
  String get syncLastSuccessNever;

  /// No description provided for @syncLastSuccessAt.
  ///
  /// In en, this message translates to:
  /// **'Last successful cloud sync: {dateTime}'**
  String syncLastSuccessAt(Object dateTime);

  /// No description provided for @syncNowButton.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNowButton;

  /// No description provided for @syncUnavailableNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Supabase is not configured in this build (missing dart-define).'**
  String get syncUnavailableNotConfigured;

  /// No description provided for @syncUnavailableNeedSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync with the cloud.'**
  String get syncUnavailableNeedSignIn;

  /// No description provided for @syncUnavailableNeedEmailVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify your email to enable cloud sync.'**
  String get syncUnavailableNeedEmailVerify;

  /// No description provided for @syncCompletedSnack.
  ///
  /// In en, this message translates to:
  /// **'Cloud sync finished.'**
  String get syncCompletedSnack;

  /// No description provided for @syncFailedSnack.
  ///
  /// In en, this message translates to:
  /// **'Cloud sync did not complete. Check your connection and try again.'**
  String get syncFailedSnack;

  /// No description provided for @performancePanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Build count panel'**
  String get performancePanelTitle;

  /// No description provided for @performancePanelEmpty.
  ///
  /// In en, this message translates to:
  /// **'No build stats yet'**
  String get performancePanelEmpty;

  /// No description provided for @tripCardSortMenuTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sort members'**
  String get tripCardSortMenuTooltip;

  /// No description provided for @byDayResetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get byDayResetFilters;

  /// No description provided for @tripCardRiskLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get tripCardRiskLow;

  /// No description provided for @tripCardRiskMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get tripCardRiskMedium;

  /// No description provided for @tripCardRiskHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get tripCardRiskHigh;

  /// No description provided for @tripCardRiskLabel.
  ///
  /// In en, this message translates to:
  /// **'Risk: {level}'**
  String tripCardRiskLabel(Object level);

  /// No description provided for @importDiagnosticsImportFixedButton.
  ///
  /// In en, this message translates to:
  /// **'Import with fixes'**
  String get importDiagnosticsImportFixedButton;

  /// No description provided for @emptyStateActionHint.
  ///
  /// In en, this message translates to:
  /// **'Try changing filters or add new records.'**
  String get emptyStateActionHint;

  /// No description provided for @planTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get planTabLabel;

  /// No description provided for @planPackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Packing items'**
  String get planPackingTitle;

  /// No description provided for @planPackingCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Packing {count}'**
  String planPackingCountLabel(Object count);

  /// No description provided for @planPackingEmpty.
  ///
  /// In en, this message translates to:
  /// **'No packing items yet'**
  String get planPackingEmpty;

  /// No description provided for @planPackingRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get planPackingRequired;

  /// No description provided for @planPackingNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get planPackingNote;

  /// No description provided for @planAddPacking.
  ///
  /// In en, this message translates to:
  /// **'Add packing item'**
  String get planAddPacking;

  /// No description provided for @planEditPacking.
  ///
  /// In en, this message translates to:
  /// **'Edit packing item'**
  String get planEditPacking;

  /// No description provided for @planChecklistTitle.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get planChecklistTitle;

  /// No description provided for @planChecklistCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Checklist {count}'**
  String planChecklistCountLabel(Object count);

  /// No description provided for @planChecklistEmpty.
  ///
  /// In en, this message translates to:
  /// **'No checklist items'**
  String get planChecklistEmpty;

  /// No description provided for @planAddChecklist.
  ///
  /// In en, this message translates to:
  /// **'Add checklist item'**
  String get planAddChecklist;

  /// No description provided for @planEditChecklist.
  ///
  /// In en, this message translates to:
  /// **'Edit checklist item'**
  String get planEditChecklist;

  /// No description provided for @planSetReminder.
  ///
  /// In en, this message translates to:
  /// **'Set reminder'**
  String get planSetReminder;

  /// No description provided for @planReminderNotSet.
  ///
  /// In en, this message translates to:
  /// **'Reminder not set'**
  String get planReminderNotSet;

  /// No description provided for @planReminderAt.
  ///
  /// In en, this message translates to:
  /// **'Reminder: {timeText}'**
  String planReminderAt(Object timeText);

  /// No description provided for @planDefaultReminderEnabled.
  ///
  /// In en, this message translates to:
  /// **'Checklist reminder'**
  String get planDefaultReminderEnabled;

  /// No description provided for @planDefaultReminderAt.
  ///
  /// In en, this message translates to:
  /// **'Reminder: {timeText}'**
  String planDefaultReminderAt(Object timeText);

  /// No description provided for @planByDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Day-by-day'**
  String get planByDayTitle;

  /// No description provided for @planMasterTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip plan'**
  String get planMasterTitle;

  /// No description provided for @planEditingStatusEditing.
  ///
  /// In en, this message translates to:
  /// **'Editing'**
  String get planEditingStatusEditing;

  /// No description provided for @planEditingStatusSaved.
  ///
  /// In en, this message translates to:
  /// **'Auto-saved'**
  String get planEditingStatusSaved;

  /// No description provided for @planTravelDateTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Date & time'**
  String get planTravelDateTimeLabel;

  /// No description provided for @planTravelDateTimeNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get planTravelDateTimeNotSet;

  /// No description provided for @planTravelPickDateTime.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get planTravelPickDateTime;

  /// No description provided for @planTravelClearDateTime.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get planTravelClearDateTime;

  /// No description provided for @planViewAllDaysButton.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get planViewAllDaysButton;

  /// No description provided for @planViewAllDaysTitle.
  ///
  /// In en, this message translates to:
  /// **'All daily plans'**
  String get planViewAllDaysTitle;

  /// No description provided for @planDayNotesCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Day notes {count}'**
  String planDayNotesCountLabel(Object count);

  /// No description provided for @planDayEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing added for this day yet'**
  String get planDayEmpty;

  /// No description provided for @planEditDayText.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get planEditDayText;

  /// No description provided for @planDayHint.
  ///
  /// In en, this message translates to:
  /// **'Notes, links, or reminders for this day…'**
  String get planDayHint;

  /// No description provided for @planAddImage.
  ///
  /// In en, this message translates to:
  /// **'Add local images'**
  String get planAddImage;

  /// No description provided for @planNoImages.
  ///
  /// In en, this message translates to:
  /// **'No images'**
  String get planNoImages;

  /// No description provided for @planImageMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing file'**
  String get planImageMissing;

  /// No description provided for @planRemoveImage.
  ///
  /// In en, this message translates to:
  /// **'Remove image'**
  String get planRemoveImage;

  /// No description provided for @planImageNoCloudHint.
  ///
  /// In en, this message translates to:
  /// **'Images stay on this device only and are not shared with trip members.'**
  String get planImageNoCloudHint;

  /// No description provided for @planTodayCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan'**
  String get planTodayCardTitle;

  /// No description provided for @planTodayLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get planTodayLabel;

  /// No description provided for @planFirstDayLabel.
  ///
  /// In en, this message translates to:
  /// **'First day'**
  String get planFirstDayLabel;

  /// No description provided for @planTripEndedGreeting.
  ///
  /// In en, this message translates to:
  /// **'Trip completed. Hope you had a wonderful journey.'**
  String get planTripEndedGreeting;

  /// No description provided for @planOptionalItemsHint.
  ///
  /// In en, this message translates to:
  /// **'{count} optional items are hidden from checklist'**
  String planOptionalItemsHint(Object count);

  /// No description provided for @planBatchAddPacking.
  ///
  /// In en, this message translates to:
  /// **'Quick entry'**
  String get planBatchAddPacking;

  /// No description provided for @planPackingNameField.
  ///
  /// In en, this message translates to:
  /// **'Item {index}'**
  String planPackingNameField(Object index);

  /// No description provided for @planTravelGlobalSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Travel mode'**
  String get planTravelGlobalSectionTitle;

  /// No description provided for @planTravelGlobalIntro.
  ///
  /// In en, this message translates to:
  /// **'Applies to the whole trip (not tied to a single day in the list below).'**
  String get planTravelGlobalIntro;

  /// No description provided for @planTravelOutboundTitle.
  ///
  /// In en, this message translates to:
  /// **'Outbound'**
  String get planTravelOutboundTitle;

  /// No description provided for @planTravelReturnTitle.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get planTravelReturnTitle;

  /// No description provided for @planTravelMode_plane.
  ///
  /// In en, this message translates to:
  /// **'Flight'**
  String get planTravelMode_plane;

  /// No description provided for @planTravelMode_high_speed_rail.
  ///
  /// In en, this message translates to:
  /// **'High-speed train'**
  String get planTravelMode_high_speed_rail;

  /// No description provided for @planTravelMode_train.
  ///
  /// In en, this message translates to:
  /// **'Train (conventional)'**
  String get planTravelMode_train;

  /// No description provided for @planTravelMode_self_drive.
  ///
  /// In en, this message translates to:
  /// **'Car / driving'**
  String get planTravelMode_self_drive;

  /// No description provided for @planTravelMode_tour_group.
  ///
  /// In en, this message translates to:
  /// **'Group tour'**
  String get planTravelMode_tour_group;

  /// No description provided for @planTravelMode_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get planTravelMode_other;

  /// No description provided for @planTravelModeNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get planTravelModeNotSet;

  /// No description provided for @planNotificationReminderHint.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications if you want checklist reminders to appear.'**
  String get planNotificationReminderHint;

  /// No description provided for @planImagesOnlySummary.
  ///
  /// In en, this message translates to:
  /// **'{count} image(s)'**
  String planImagesOnlySummary(Object count);

  /// No description provided for @importDiagnosticsSummaryPlanPacking.
  ///
  /// In en, this message translates to:
  /// **'Plan packing: {count}'**
  String importDiagnosticsSummaryPlanPacking(Object count);

  /// No description provided for @importDiagnosticsSummaryPlanChecklist.
  ///
  /// In en, this message translates to:
  /// **'Plan checklist: {count}'**
  String importDiagnosticsSummaryPlanChecklist(Object count);

  /// No description provided for @importDiagnosticsSummaryPlanDays.
  ///
  /// In en, this message translates to:
  /// **'Plan day notes: {count}'**
  String importDiagnosticsSummaryPlanDays(Object count);

  /// No description provided for @importDiagnosticsSummaryPlanImages.
  ///
  /// In en, this message translates to:
  /// **'Plan images: {count}'**
  String importDiagnosticsSummaryPlanImages(Object count);

  /// No description provided for @authPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get authPageTitle;

  /// No description provided for @authConfigMissingHint.
  ///
  /// In en, this message translates to:
  /// **'Supabase is not configured. Start app with SUPABASE_URL and SUPABASE_ANON_KEY.'**
  String get authConfigMissingHint;

  /// No description provided for @authLoginTab.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get authLoginTab;

  /// No description provided for @authRegisterTab.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get authRegisterTab;

  /// No description provided for @authEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmailLabel;

  /// No description provided for @authPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password (>= 6)'**
  String get authPasswordLabel;

  /// No description provided for @authRegisterSuccessCheckEmail.
  ///
  /// In en, this message translates to:
  /// **'Registration success. Check email to verify.'**
  String get authRegisterSuccessCheckEmail;

  /// No description provided for @authRateLimitExceeded.
  ///
  /// In en, this message translates to:
  /// **'Too many emails sent. Please try again later.'**
  String get authRateLimitExceeded;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get authInvalidCredentials;

  /// No description provided for @authFailed.
  ///
  /// In en, this message translates to:
  /// **'Auth failed: {error}'**
  String authFailed(Object error);

  /// No description provided for @authEmailVerifyRequiredHint.
  ///
  /// In en, this message translates to:
  /// **'Email verification is required before cloud sync starts.'**
  String get authEmailVerifyRequiredHint;

  /// No description provided for @loginRequired.
  ///
  /// In en, this message translates to:
  /// **'Please login first'**
  String get loginRequired;

  /// No description provided for @emailVerifyRequired.
  ///
  /// In en, this message translates to:
  /// **'Please verify email first'**
  String get emailVerifyRequired;

  /// No description provided for @inviteCodeCreatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite code created'**
  String get inviteCodeCreatedTitle;

  /// No description provided for @inviteCodeCopiedBody.
  ///
  /// In en, this message translates to:
  /// **'Code: {code}\n\nCopied to clipboard.'**
  String inviteCodeCopiedBody(Object code);

  /// No description provided for @createInviteFailed.
  ///
  /// In en, this message translates to:
  /// **'Create invite failed: {error}'**
  String createInviteFailed(Object error);

  /// No description provided for @shareTripMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Share trip'**
  String get shareTripMenuItem;

  /// No description provided for @joinTripMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Join Trip'**
  String get joinTripMenuItem;

  /// No description provided for @joinTripDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Join Trip'**
  String get joinTripDialogTitle;

  /// No description provided for @joinTripCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Invite code'**
  String get joinTripCodeHint;

  /// No description provided for @joinButton.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get joinButton;

  /// No description provided for @tripJoinedSyncing.
  ///
  /// In en, this message translates to:
  /// **'Trip joined. Syncing...'**
  String get tripJoinedSyncing;

  /// No description provided for @joinTripProgressMessage.
  ///
  /// In en, this message translates to:
  /// **'Joining trip and syncing…'**
  String get joinTripProgressMessage;

  /// No description provided for @joinTripSuccessSnack.
  ///
  /// In en, this message translates to:
  /// **'Trip added. Sync finished.'**
  String get joinTripSuccessSnack;

  /// No description provided for @homeProfileTooltip.
  ///
  /// In en, this message translates to:
  /// **'Profile & account'**
  String get homeProfileTooltip;

  /// No description provided for @homeSettingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get homeSettingsTooltip;

  /// No description provided for @homeSyncTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sync & backup'**
  String get homeSyncTooltip;

  /// No description provided for @homeSyncSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync & backup'**
  String get homeSyncSheetTitle;

  /// No description provided for @homeSettingsSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get homeSettingsSheetTitle;

  /// No description provided for @joinFailed.
  ///
  /// In en, this message translates to:
  /// **'Join failed: {error}'**
  String joinFailed(Object error);

  /// No description provided for @joinInviteCodeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Invite code not found'**
  String get joinInviteCodeNotFound;

  /// No description provided for @joinInviteInvalidData.
  ///
  /// In en, this message translates to:
  /// **'Invalid invite data'**
  String get joinInviteInvalidData;

  /// No description provided for @joinInviteAlreadyUsed.
  ///
  /// In en, this message translates to:
  /// **'This invite was already used by another account.'**
  String get joinInviteAlreadyUsed;

  /// No description provided for @joinInviteExpired.
  ///
  /// In en, this message translates to:
  /// **'This invite has expired.'**
  String get joinInviteExpired;

  /// No description provided for @joinTripAlreadyMember.
  ///
  /// In en, this message translates to:
  /// **'You\'re already in this trip.'**
  String get joinTripAlreadyMember;

  /// No description provided for @loginRegisterMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Login / Register'**
  String get loginRegisterMenuItem;

  /// No description provided for @logoutMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutMenuItem;

  /// No description provided for @loggedOutToast.
  ///
  /// In en, this message translates to:
  /// **'Logged out'**
  String get loggedOutToast;

  /// No description provided for @logoutFailed.
  ///
  /// In en, this message translates to:
  /// **'Logout failed: {error}'**
  String logoutFailed(Object error);

  /// No description provided for @logoutDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logoutDialogTitle;

  /// No description provided for @logoutDialogBody.
  ///
  /// In en, this message translates to:
  /// **'You will be signed out of your account on this device. Trip data remains on this device unless you choose to delete it below.'**
  String get logoutDialogBody;

  /// No description provided for @logoutDeleteLocalCheckboxLabel.
  ///
  /// In en, this message translates to:
  /// **'Also delete this account\'s local database on this device'**
  String get logoutDeleteLocalCheckboxLabel;

  /// No description provided for @logoutConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logoutConfirmButton;

  /// No description provided for @authSessionExpiredSnack.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Your data remains on this device; sign in again to sync to the cloud.'**
  String get authSessionExpiredSnack;

  /// No description provided for @tripShareVipRequired.
  ///
  /// In en, this message translates to:
  /// **'VIP subscription required to share a trip or join with an invite code.'**
  String get tripShareVipRequired;

  /// No description provided for @profileMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileMenuItem;

  /// No description provided for @profilePageTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profilePageTitle;

  /// No description provided for @profileSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileSectionAccount;

  /// No description provided for @profileSectionVip.
  ///
  /// In en, this message translates to:
  /// **'⭐ VIP'**
  String get profileSectionVip;

  /// No description provided for @profileEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get profileEmailLabel;

  /// No description provided for @profileEmailVerifiedLabel.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get profileEmailVerifiedLabel;

  /// No description provided for @profileEmailUnverifiedLabel.
  ///
  /// In en, this message translates to:
  /// **'Not verified'**
  String get profileEmailUnverifiedLabel;

  /// No description provided for @profileVipActiveUntil.
  ///
  /// In en, this message translates to:
  /// **'VIP until {date}'**
  String profileVipActiveUntil(Object date);

  /// No description provided for @profileVipInactive.
  ///
  /// In en, this message translates to:
  /// **'VIP inactive'**
  String get profileVipInactive;

  /// No description provided for @profileDisplayNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get profileDisplayNameLabel;

  /// No description provided for @profileSaveDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Save display name'**
  String get profileSaveDisplayName;

  /// No description provided for @profileDisplayNameSaved.
  ///
  /// In en, this message translates to:
  /// **'Display name saved'**
  String get profileDisplayNameSaved;

  /// No description provided for @profileChangePasswordTile.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get profileChangePasswordTile;

  /// No description provided for @profileChangePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get profileChangePasswordTitle;

  /// No description provided for @profileNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password (>= 6)'**
  String get profileNewPasswordLabel;

  /// No description provided for @profileConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get profileConfirmPasswordLabel;

  /// No description provided for @profilePasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get profilePasswordMismatch;

  /// No description provided for @profilePasswordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get profilePasswordUpdated;

  /// No description provided for @profileActivationTile.
  ///
  /// In en, this message translates to:
  /// **'Activation code'**
  String get profileActivationTile;

  /// No description provided for @activationPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Activate VIP'**
  String get activationPageTitle;

  /// No description provided for @activationCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Activation code'**
  String get activationCodeLabel;

  /// No description provided for @activationRedeemButton.
  ///
  /// In en, this message translates to:
  /// **'Redeem'**
  String get activationRedeemButton;

  /// No description provided for @activationRedeemSuccess.
  ///
  /// In en, this message translates to:
  /// **'VIP activated'**
  String get activationRedeemSuccess;

  /// No description provided for @activationHelpFallback.
  ///
  /// In en, this message translates to:
  /// **'Contact the operator to obtain an activation code.'**
  String get activationHelpFallback;

  /// No description provided for @activationCodeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter an activation code'**
  String get activationCodeEmpty;

  /// No description provided for @activationErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Invalid activation code'**
  String get activationErrorNotFound;

  /// No description provided for @activationErrorUsed.
  ///
  /// In en, this message translates to:
  /// **'This code was already used'**
  String get activationErrorUsed;

  /// No description provided for @activationErrorExpired.
  ///
  /// In en, this message translates to:
  /// **'This code has expired'**
  String get activationErrorExpired;

  /// No description provided for @authForgotPasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPasswordButton;

  /// No description provided for @authForgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get authForgotPasswordTitle;

  /// No description provided for @authForgotPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'We will email you a reset link.'**
  String get authForgotPasswordHint;

  /// No description provided for @authResetEmailSent.
  ///
  /// In en, this message translates to:
  /// **'Check your email for the reset link'**
  String get authResetEmailSent;

  /// No description provided for @homeMoreSectionPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get homeMoreSectionPreferences;

  /// No description provided for @homeMoreSectionTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get homeMoreSectionTools;

  /// No description provided for @homeMoreSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get homeMoreSectionAbout;

  /// No description provided for @expenseLastEditedByYou.
  ///
  /// In en, this message translates to:
  /// **'Last edited by you'**
  String get expenseLastEditedByYou;

  /// No description provided for @expenseLastEditedByUser.
  ///
  /// In en, this message translates to:
  /// **'Last edited · collaborator {userIdPrefix}'**
  String expenseLastEditedByUser(Object userIdPrefix);

  /// No description provided for @auditActionDeleteTrip.
  ///
  /// In en, this message translates to:
  /// **'Deleted trip'**
  String get auditActionDeleteTrip;

  /// No description provided for @auditActionRestoreTrip.
  ///
  /// In en, this message translates to:
  /// **'Restored trip from trash'**
  String get auditActionRestoreTrip;

  /// No description provided for @auditActionDeleteExpense.
  ///
  /// In en, this message translates to:
  /// **'Deleted expense'**
  String get auditActionDeleteExpense;

  /// No description provided for @auditActionRestoreExpense.
  ///
  /// In en, this message translates to:
  /// **'Restored expense'**
  String get auditActionRestoreExpense;

  /// No description provided for @auditActionUnknown.
  ///
  /// In en, this message translates to:
  /// **'Action: {action}'**
  String auditActionUnknown(Object action);

  /// No description provided for @backupCsvLabel.
  ///
  /// In en, this message translates to:
  /// **'CSV'**
  String get backupCsvLabel;

  /// No description provided for @backupShareSubjectTripCsv.
  ///
  /// In en, this message translates to:
  /// **'Trip expenses CSV'**
  String get backupShareSubjectTripCsv;

  /// No description provided for @exportSavedDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'File saved'**
  String get exportSavedDialogTitle;

  /// No description provided for @exportSavedDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Your export finished successfully. If you used the share sheet, you can save the file to Files or another app from there.'**
  String get exportSavedDialogBody;

  /// No description provided for @expenseListSortMenuTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sort order'**
  String get expenseListSortMenuTooltip;

  /// No description provided for @expenseListSortDateDesc.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get expenseListSortDateDesc;

  /// No description provided for @expenseListSortAmountDesc.
  ///
  /// In en, this message translates to:
  /// **'Amount · high to low'**
  String get expenseListSortAmountDesc;

  /// No description provided for @expenseListSortAmountAsc.
  ///
  /// In en, this message translates to:
  /// **'Amount · low to high'**
  String get expenseListSortAmountAsc;

  /// No description provided for @expenseListFilteredEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching expenses'**
  String get expenseListFilteredEmptyTitle;

  /// No description provided for @expenseListFilteredEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try changing search or filters, or clear them to see the full list.'**
  String get expenseListFilteredEmptySubtitle;

  /// No description provided for @expenseListClearFiltersButton.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get expenseListClearFiltersButton;

  /// No description provided for @activeTripCardBadge.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get activeTripCardBadge;

  /// No description provided for @activeTripCardSpentLine.
  ///
  /// In en, this message translates to:
  /// **'Spent {spent} · budget {budget}'**
  String activeTripCardSpentLine(Object spent, Object budget);

  /// No description provided for @activeTripCardSpentLineNoBudget.
  ///
  /// In en, this message translates to:
  /// **'Spent {spent}'**
  String activeTripCardSpentLineNoBudget(Object spent);

  /// No description provided for @activeTripCardOpenTrip.
  ///
  /// In en, this message translates to:
  /// **'Open trip'**
  String get activeTripCardOpenTrip;

  /// No description provided for @activeTripCardRecordExpense.
  ///
  /// In en, this message translates to:
  /// **'Record expense'**
  String get activeTripCardRecordExpense;

  /// No description provided for @homeOngoingCarouselSemantic.
  ///
  /// In en, this message translates to:
  /// **'Trips in progress. Swipe sideways to switch between them.'**
  String get homeOngoingCarouselSemantic;

  /// No description provided for @tripTabsOnboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'How this trip screen is organized'**
  String get tripTabsOnboardingTitle;

  /// No description provided for @tripTabsOnboardingBody.
  ///
  /// In en, this message translates to:
  /// **'Overview: budget and pacing.\nPlan: notes, packing, reminders.\nBy person: balances and suggested settlements.\nBy day: daily totals, bar chart, and the person × day matrix.\nTip: use the ⋮ menu for export and more.'**
  String get tripTabsOnboardingBody;

  /// No description provided for @tripTabsOnboardingGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get tripTabsOnboardingGotIt;

  /// No description provided for @dataSelfCheckIssueLine.
  ///
  /// In en, this message translates to:
  /// **'{title}: total {expenseAmount}, splits add to {allocAmount}'**
  String dataSelfCheckIssueLine(
    Object title,
    Object expenseAmount,
    Object allocAmount,
  );

  /// No description provided for @exportCsvMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsvMenuItem;

  /// No description provided for @tripDetailJumpMatrixMenuItem.
  ///
  /// In en, this message translates to:
  /// **'Expense matrix (By day tab)'**
  String get tripDetailJumpMatrixMenuItem;

  /// No description provided for @profileCloudFeaturesTitle.
  ///
  /// In en, this message translates to:
  /// **'Cloud & collaboration'**
  String get profileCloudFeaturesTitle;

  /// No description provided for @profileCloudFeaturesBody.
  ///
  /// In en, this message translates to:
  /// **'After sign-in and email verification: automatic sync across devices, share trips with invite codes (VIP), and safer backups together with JSON export.\nSet a display name above so collaborators see who edited an expense.'**
  String get profileCloudFeaturesBody;

  /// No description provided for @expenseLastEditedByDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Last edited by {name}'**
  String expenseLastEditedByDisplayName(Object name);

  /// No description provided for @expenseLastEditedByCollaboratorAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Last edited by another signed-in collaborator'**
  String get expenseLastEditedByCollaboratorAnonymous;

  /// No description provided for @byDayHeatmapCellSemantics.
  ///
  /// In en, this message translates to:
  /// **'{dayLabel}, spent {amount}'**
  String byDayHeatmapCellSemantics(Object dayLabel, Object amount);

  /// No description provided for @shortcutRecordExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Record expense'**
  String get shortcutRecordExpenseTitle;

  /// No description provided for @joinTripSuccessDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Joined trip'**
  String get joinTripSuccessDialogTitle;

  /// No description provided for @joinTripSuccessDialogBody.
  ///
  /// In en, this message translates to:
  /// **'The trip will appear in your list after sync. Pull to refresh or reopen the app if you do not see it yet.'**
  String get joinTripSuccessDialogBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
