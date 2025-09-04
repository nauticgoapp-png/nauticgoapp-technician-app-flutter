import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/invoice_model/invoice_listing_model.dart';
import 'package:technician/network_manager/client_service.dart';

part 'invoice_listing_state.dart';


class InvoiceListingCubit extends Cubit<InvoiceListingState> {
  InvoiceListingCubit() : super(InvoiceListingInitial());

  int pageValue = 1;
  int limitValue = 6;

  bool isLoadingMore = false;
  bool hasMoreData = true;

  final ScrollController scrollController = ScrollController();

  List<Invoices> _invoices = [];

  Future<void> fetchInvoices({
    bool isInitial = false,
    int? pageNo,
  }) async {
    if (isLoadingMore || !hasMoreData) return;

    if (isInitial) {
      emit(InvoiceListingLoading());
      pageValue = 1;
      _invoices = [];
      hasMoreData = true;
    } else {
      isLoadingMore = true;
    }

    try {
      final res = await ClientRequest.invoiceListingModule(
        page: pageNo ?? pageValue,
        limit: limitValue,
      );

      if (isClosed) return;

      final newInvoices = res.data?.invoices ?? [];
      final pagination = res.data?.pagination;
      final summary = res.data?.summary;

      if (isInitial) {
        _invoices = List<Invoices>.from(newInvoices);
      } else {
        _invoices.addAll(newInvoices);
      }

      if (pagination != null) {
        hasMoreData = pagination.currentPage! < pagination.totalPages!;
      } else {
        hasMoreData = newInvoices.isNotEmpty;
      }

      if (newInvoices.isNotEmpty) {
        pageValue++;
      }

      emit(InvoiceListingDone(
        InvoiceListingModel(
          success: res.success,
          statusCode: res.statusCode,
          codeMessage: res.codeMessage,
          message: res.message,
          data: InvoiceData(
            invoices: List<Invoices>.from(_invoices),
            pagination: pagination,
            summary: summary,
          ),
        ),
      ));
    } catch (e) {
      if (isClosed) return;
      emit(InvoiceListingError());
    } finally {
      isLoadingMore = false;
    }
  }

  Future<void> refreshInvoices() async {
    pageValue = 1;
    hasMoreData = true;
    await fetchInvoices(isInitial: true, pageNo: 1);
  }
}

