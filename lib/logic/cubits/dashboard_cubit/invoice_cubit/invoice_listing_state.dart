part of 'invoice_listing_cubit.dart';

@immutable
sealed class InvoiceListingState {}

final class InvoiceListingInitial extends InvoiceListingState {}
final class InvoiceListingLoading extends InvoiceListingState {}
final class InvoiceListingDataCheck extends InvoiceListingState {}
final class InvoiceListingDataIssue extends InvoiceListingState {}
final class InvoiceListingDone extends InvoiceListingState {
  final InvoiceListingModel result;
  InvoiceListingDone(this.result);
}
final class InvoiceListingSuccess extends InvoiceListingState {}
final class InvoiceListingError extends InvoiceListingState {}
