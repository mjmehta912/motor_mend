// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get splashTitle => 'MotorMend';

  @override
  String textFieldHint(String fieldName) {
    return 'Please Enter $fieldName';
  }

  @override
  String dropDownHint(String fieldName) {
    return 'Please Select $fieldName';
  }

  @override
  String get search => 'Search';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get update => 'Update';

  @override
  String get requiredField => 'Please Enter this details';

  @override
  String get phone => 'Phone Number';

  @override
  String get nothingToShow => 'Nothing to show';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get signInTitle => 'Welcome';

  @override
  String get signInSubTitle => 'Hello There, sign in to continue';

  @override
  String get userName => 'User name';

  @override
  String get password => 'Password';

  @override
  String get userNameRequired => 'Please enter user name';

  @override
  String get passwordRequired => 'Please enter password';

  @override
  String get login => 'Login';

  @override
  String get invoices => 'Invoices';

  @override
  String get ledger => 'Ledger';

  @override
  String get outstanding => 'Outstanding';

  @override
  String get profile => 'Profile';

  @override
  String get searchHint => 'Search Part No. or Item Name';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String get added => 'Added';

  @override
  String totalItems(String totalItems) {
    return 'Total Items : $totalItems';
  }

  @override
  String date(String date) {
    return '$date';
  }

  @override
  String get download => 'Download';

  @override
  String get selectCompany => 'Select Company';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get autoParts => 'Auto Parts';

  @override
  String get cart => 'My Cart';

  @override
  String get confirmOrder => 'Confirm Order';

  @override
  String get description => 'Description';

  @override
  String get debit => 'Debit';

  @override
  String get credit => 'Credit';

  @override
  String get balance => 'Balance';

  @override
  String get debitShort => 'Db';

  @override
  String get creditShort => 'Cr';

  @override
  String totalAmount(String amount) {
    return 'Total: ₹$amount';
  }

  @override
  String paidAmount(String amount) {
    return 'Paid: ₹$amount';
  }

  @override
  String outstandingAmount(String amount) {
    return 'Outstanding: ₹$amount';
  }

  @override
  String totalOutstanding(String amount) {
    return 'Total Outstanding: ₹$amount';
  }

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get orders => 'Orders';

  @override
  String get changeCompany => 'Change Company';

  @override
  String get oldPassword => 'Old Password';

  @override
  String get newPassword => 'New Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get customer => 'Customer';

  @override
  String get chooseCustomer => 'Choose a customer';

  @override
  String get toPlaceOrder => 'to place an order';

  @override
  String get continueText => 'Continue';

  @override
  String get logout => 'Logout';

  @override
  String get remove => 'Remove';

  @override
  String get due => 'Due';

  @override
  String get selectCustomer => 'Select Customer';

  @override
  String get pleaseAddQuantity => 'Please add quantity';

  @override
  String get emptyCart => 'Continue Shopping';

  @override
  String get apply => 'Apply';

  @override
  String get status => 'Status';

  @override
  String get invoiceNumber => 'Invoice #';

  @override
  String get paid => 'Paid';

  @override
  String get unpaid => 'Unpaid';

  @override
  String get partlyPaid => 'Partly Paid';

  @override
  String get filterInvoice => 'Filter Invoice';

  @override
  String get clearAll => 'Clear All';

  @override
  String get selectAll => 'Select All';

  @override
  String get invoicePdfDownload =>
      'Invoice PDF successfully downloaded to downloads folder';

  @override
  String get invoiceDetails => 'Invoice Details';

  @override
  String invoiceDetailsDate(String date) {
    return 'Date : $date';
  }

  @override
  String invoiceDetailsInvoiceNumber(String invoiceNumber) {
    return 'INVNO : $invoiceNumber';
  }

  @override
  String invoiceAmount(String amount) {
    return 'Amount : ₹$amount';
  }

  @override
  String rate(String rate) {
    return 'Rate : ₹$rate';
  }

  @override
  String quantity(String quantity) {
    return 'Quantity : $quantity';
  }

  @override
  String get ledgerPdfDownload =>
      'Ledger PDF successfully downloaded to downloads folder';

  @override
  String get resetPasswordSuccess => 'Password reset successfully';

  @override
  String get passwordNotMatch =>
      'Password does not match with confirm password';

  @override
  String get generatePassword => 'Generate Password';

  @override
  String get generatePasswordSuccess => 'Password generated successfully';

  @override
  String get salesman => 'Salesman';

  @override
  String get admin => 'Admin';

  @override
  String get outstandingPdfDownload =>
      'Outstanding PDF successfully downloaded to downloads folder';

  @override
  String get itemStockRate => 'Item Stock & Rate';

  @override
  String itemRate(String rate) {
    return '₹$rate';
  }

  @override
  String itemStock(String stock) {
    return 'Stock $stock';
  }

  @override
  String itemStockUnit(String unit) {
    return '$unit';
  }

  @override
  String get pdfDownload => 'PDF successfully downloaded to downloads folder';

  @override
  String get noInvoicesForDateRange =>
      'No invoices found for selected date range and customer';

  @override
  String get noLedgerForDateRange =>
      'No ledger found for selected date range and customer';

  @override
  String get noOutstandingForCustomer =>
      'No outstanding found for selected customer';
}
