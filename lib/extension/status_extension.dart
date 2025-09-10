import 'package:flutter/material.dart';
import 'package:technician/config/themes/ColorHelper.dart';

enum InvoiceStatus {
  pending,
  completed,
  assigned,
  approved,
  declined,
  paid,
  disputed,
}

extension InvoiceStatusX on InvoiceStatus {
  String get label {
    switch (this) {
      case InvoiceStatus.pending:
        return "Pending";
        case InvoiceStatus.completed:
        return "Completed";
      case InvoiceStatus.approved:
        return "Approved";
        case InvoiceStatus.assigned:
        return "Assigned";
      case InvoiceStatus.declined:
        return "Declined";
      case InvoiceStatus.paid:
        return "Paid";
      case InvoiceStatus.disputed:
        return "Disputed";
    }
  }

  Color get color {
    switch (this) {
      case InvoiceStatus.pending:
        return ColorHelper.inProgressColor;
        case InvoiceStatus.completed:
          return ColorHelper.activeStatusColor;
      case InvoiceStatus.approved:
        return Colors.green;
        case InvoiceStatus.assigned:
        return ColorHelper.goldColor;
      case InvoiceStatus.declined:
        return Colors.red;
      case InvoiceStatus.paid:
        return Colors.blue;
      case InvoiceStatus.disputed:
        return Colors.orange;
    }
  }
}


InvoiceStatus invoiceStatusFromString(String? status) {
  switch (status?.toLowerCase()) {
    case "pending":
      return InvoiceStatus.pending;
      case "completed":
      return InvoiceStatus.completed;
    case "approved":
      return InvoiceStatus.approved;
    case "assigned":
      return InvoiceStatus.assigned;
      case "declined":
      return InvoiceStatus.declined;
    case "paid":
      return InvoiceStatus.paid;
    case "disputed":
      return InvoiceStatus.disputed;
    default:
      return InvoiceStatus.pending;
  }
}


