part of 'invoice_detail_cubit.dart';

@immutable
sealed class InvoiceDetailState {}

final class InvoiceDetailInitial extends InvoiceDetailState {}
final class InvoiceDetailWait extends InvoiceDetailState {}
final class InvoiceSummaryWait extends InvoiceDetailState {}
final class InvoiceStatusWait extends InvoiceDetailState {}
final class InvoiceDetailDone extends InvoiceDetailState {
  final dynamic response;
  InvoiceDetailDone(this.response);
}
final class InvoiceSummaryDone extends InvoiceDetailState {
  final InvoiceSummaryModel response;
  InvoiceSummaryDone(this.response);
}
final class InvoiceStatusDone extends InvoiceDetailState {
  final PaymentStatusModel response;
  InvoiceStatusDone(this.response);
}
final class InvoiceDetailIssue extends InvoiceDetailState {}
final class InvoiceSummaryIssue extends InvoiceDetailState {}
final class InvoiceStatusIssue extends InvoiceDetailState {}

final class  DisputePending extends InvoiceDetailState {}
final class  DisputeDone extends InvoiceDetailState {
  final dynamic res;
  DisputeDone(this.res);
}
final class  DisputeIssue extends InvoiceDetailState {}
final class  SendRMLoading extends InvoiceDetailState {}
final class  SendRMDone extends InvoiceDetailState {}
final class  SendRMError extends InvoiceDetailState {}
final class  DisputeError extends InvoiceDetailState {}
