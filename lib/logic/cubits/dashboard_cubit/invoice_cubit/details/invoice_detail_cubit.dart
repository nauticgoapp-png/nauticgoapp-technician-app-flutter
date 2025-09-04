import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/invoice_model/invoice_detail_model.dart';
import 'package:technician/model/invoice_model/payment_status_model.dart';
import 'package:technician/model/invoice_model/summary.dart';
import 'package:technician/network_manager/client_service.dart';

part 'invoice_detail_state.dart';

class InvoiceDetailCubit extends Cubit<InvoiceDetailState> {
  InvoiceDetailCubit() : super(InvoiceDetailInitial());

  detailModule({String? ticketId}){
    ClientRequest.invoiceDetailsModule(sid: ticketId).then((val){ emit(InvoiceDetailDone(val));}).onError((error, stackTrace){emit
      (InvoiceDetailIssue());});
  }
  detailSummaryModule({String? invoiceId}){
    emit(InvoiceSummaryWait());
    ClientRequest.invoiceSummaryModule(sid: invoiceId).then((val){emit(InvoiceSummaryDone(val));}).onError((error, stackTrace){emit(InvoiceSummaryIssue());});
  }
  paymentStatusModule({String? invoiceId}){
    emit(InvoiceStatusWait());
    ClientRequest.paymentStatusModule(sid: invoiceId).then((val){emit(InvoiceStatusDone(val));}).onError((error, stackTrace){emit(InvoiceStatusIssue());});
  }





}
