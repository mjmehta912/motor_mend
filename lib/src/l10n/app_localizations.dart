import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @splashTitle.
  ///
  /// In en, this message translates to:
  /// **'MotorMend'**
  String get splashTitle;

  /// No description provided for @textFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Please Enter {fieldName}'**
  String textFieldHint(String fieldName);

  /// No description provided for @dropDownHint.
  ///
  /// In en, this message translates to:
  /// **'Please Select {fieldName}'**
  String dropDownHint(String fieldName);

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Please Enter this details'**
  String get requiredField;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phone;

  /// No description provided for @nothingToShow.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show'**
  String get nothingToShow;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get signInTitle;

  /// No description provided for @signInSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Hello There, sign in to continue'**
  String get signInSubTitle;

  /// No description provided for @userName.
  ///
  /// In en, this message translates to:
  /// **'User name'**
  String get userName;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @userNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter user name'**
  String get userNameRequired;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter password'**
  String get passwordRequired;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @invoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get invoices;

  /// No description provided for @ledger.
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get ledger;

  /// No description provided for @outstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get outstanding;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search Part No. or Item Name'**
  String get searchHint;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get addToCart;

  /// No description provided for @added.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get added;

  /// No description provided for @totalItems.
  ///
  /// In en, this message translates to:
  /// **'Total Items : {totalItems}'**
  String totalItems(String totalItems);

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String date(String date);

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @selectCompany.
  ///
  /// In en, this message translates to:
  /// **'Select Company'**
  String get selectCompany;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @autoParts.
  ///
  /// In en, this message translates to:
  /// **'Auto Parts'**
  String get autoParts;

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'My Cart'**
  String get cart;

  /// No description provided for @confirmOrder.
  ///
  /// In en, this message translates to:
  /// **'Confirm Order'**
  String get confirmOrder;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @debit.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get debit;

  /// No description provided for @credit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get credit;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @debitShort.
  ///
  /// In en, this message translates to:
  /// **'Db'**
  String get debitShort;

  /// No description provided for @creditShort.
  ///
  /// In en, this message translates to:
  /// **'Cr'**
  String get creditShort;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total: ₹{amount}'**
  String totalAmount(String amount);

  /// No description provided for @paidAmount.
  ///
  /// In en, this message translates to:
  /// **'Paid: ₹{amount}'**
  String paidAmount(String amount);

  /// No description provided for @outstandingAmount.
  ///
  /// In en, this message translates to:
  /// **'Outstanding: ₹{amount}'**
  String outstandingAmount(String amount);

  /// No description provided for @totalOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Total Outstanding: ₹{amount}'**
  String totalOutstanding(String amount);

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @changeCompany.
  ///
  /// In en, this message translates to:
  /// **'Change Company'**
  String get changeCompany;

  /// No description provided for @oldPassword.
  ///
  /// In en, this message translates to:
  /// **'Old Password'**
  String get oldPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @chooseCustomer.
  ///
  /// In en, this message translates to:
  /// **'Choose a customer'**
  String get chooseCustomer;

  /// No description provided for @toPlaceOrder.
  ///
  /// In en, this message translates to:
  /// **'to place an order'**
  String get toPlaceOrder;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @due.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get due;

  /// No description provided for @selectCustomer.
  ///
  /// In en, this message translates to:
  /// **'Select Customer'**
  String get selectCustomer;

  /// No description provided for @pleaseAddQuantity.
  ///
  /// In en, this message translates to:
  /// **'Please add quantity'**
  String get pleaseAddQuantity;

  /// No description provided for @emptyCart.
  ///
  /// In en, this message translates to:
  /// **'Continue Shopping'**
  String get emptyCart;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @invoiceNumber.
  ///
  /// In en, this message translates to:
  /// **'Invoice #'**
  String get invoiceNumber;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @unpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get unpaid;

  /// No description provided for @partlyPaid.
  ///
  /// In en, this message translates to:
  /// **'Partly Paid'**
  String get partlyPaid;

  /// No description provided for @filterInvoice.
  ///
  /// In en, this message translates to:
  /// **'Filter Invoice'**
  String get filterInvoice;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @invoicePdfDownload.
  ///
  /// In en, this message translates to:
  /// **'Invoice PDF successfully downloaded to downloads folder'**
  String get invoicePdfDownload;

  /// No description provided for @invoiceDetails.
  ///
  /// In en, this message translates to:
  /// **'Invoice Details'**
  String get invoiceDetails;

  /// No description provided for @invoiceDetailsDate.
  ///
  /// In en, this message translates to:
  /// **'Date : {date}'**
  String invoiceDetailsDate(String date);

  /// No description provided for @invoiceDetailsInvoiceNumber.
  ///
  /// In en, this message translates to:
  /// **'INVNO : {invoiceNumber}'**
  String invoiceDetailsInvoiceNumber(String invoiceNumber);

  /// No description provided for @invoiceAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount : ₹{amount}'**
  String invoiceAmount(String amount);

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate : ₹{rate}'**
  String rate(String rate);

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity : {quantity}'**
  String quantity(String quantity);

  /// No description provided for @ledgerPdfDownload.
  ///
  /// In en, this message translates to:
  /// **'Ledger PDF successfully downloaded to downloads folder'**
  String get ledgerPdfDownload;

  /// No description provided for @resetPasswordSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password reset successfully'**
  String get resetPasswordSuccess;

  /// No description provided for @passwordNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Password does not match with confirm password'**
  String get passwordNotMatch;

  /// No description provided for @generatePassword.
  ///
  /// In en, this message translates to:
  /// **'Generate Password'**
  String get generatePassword;

  /// No description provided for @generatePasswordSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password generated successfully'**
  String get generatePasswordSuccess;

  /// No description provided for @salesman.
  ///
  /// In en, this message translates to:
  /// **'Salesman'**
  String get salesman;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @outstandingPdfDownload.
  ///
  /// In en, this message translates to:
  /// **'Outstanding PDF successfully downloaded to downloads folder'**
  String get outstandingPdfDownload;

  /// No description provided for @itemStockRate.
  ///
  /// In en, this message translates to:
  /// **'Item Stock & Rate'**
  String get itemStockRate;

  /// No description provided for @itemRate.
  ///
  /// In en, this message translates to:
  /// **'₹{rate}'**
  String itemRate(String rate);

  /// No description provided for @itemStock.
  ///
  /// In en, this message translates to:
  /// **'Stock {stock}'**
  String itemStock(String stock);

  /// No description provided for @itemStockUnit.
  ///
  /// In en, this message translates to:
  /// **'{unit}'**
  String itemStockUnit(String unit);

  /// No description provided for @pdfDownload.
  ///
  /// In en, this message translates to:
  /// **'PDF successfully downloaded to downloads folder'**
  String get pdfDownload;

  /// No description provided for @noInvoicesForDateRange.
  ///
  /// In en, this message translates to:
  /// **'No invoices found for selected date range and customer'**
  String get noInvoicesForDateRange;

  /// No description provided for @noLedgerForDateRange.
  ///
  /// In en, this message translates to:
  /// **'No ledger found for selected date range and customer'**
  String get noLedgerForDateRange;

  /// No description provided for @noOutstandingForCustomer.
  ///
  /// In en, this message translates to:
  /// **'No outstanding found for selected customer'**
  String get noOutstandingForCustomer;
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
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
