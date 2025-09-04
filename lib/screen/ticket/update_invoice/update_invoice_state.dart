part of 'update_invoice_cubit.dart';

@immutable
sealed class UpdateInvoiceState {}

final class UpdateInvoiceInitial extends UpdateInvoiceState {}
final class UpdateInvoiceWait extends UpdateInvoiceState {}
final class UpdateInvoiceSuccess extends UpdateInvoiceState {
  final UpdateInvoiceModel invoiceResponse;
  UpdateInvoiceSuccess(this.invoiceResponse);
}
final class UpdateInvoiceIssue extends UpdateInvoiceState {}
