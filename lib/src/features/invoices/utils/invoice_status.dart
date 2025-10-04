import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

enum InvoiceStatus {
  paid,
  unpaid,
  partlyPaid;

  factory InvoiceStatus.fromString(String status) {
    switch (status) {
      case 'PAID':
        return paid;
      case 'UNPAID':
        return unpaid;
      case 'PARTLY PAID':
        return partlyPaid;
      default:
        return unpaid;
    }
  }

  String get stringDB {
    switch (this) {
      case paid:
        return 'PAID';
      case unpaid:
        return 'UNPAID';
      case partlyPaid:
        return 'PARTLY PAID';
    }
  }

  String getString(BuildContext context) {
    switch (this) {
      case paid:
        return context.appLocalizations.paid;
      case unpaid:
        return context.appLocalizations.unpaid;
      case partlyPaid:
        return context.appLocalizations.partlyPaid;
    }
  }
}
