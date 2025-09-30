import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
 import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/main.dart';
import 'package:technician/model/invoice_model/update_invoice_model.dart';
import 'package:technician/network_manager/client_service.dart';
 import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/toast_message.dart';

part 'update_invoice_state.dart';

class UpdateInvoiceCubit extends Cubit<UpdateInvoiceState> {
  UpdateInvoiceCubit() : super(UpdateInvoiceInitial());
  TextEditingController laborHrsController = TextEditingController();
  TextEditingController laborRateController = TextEditingController();
  TextEditingController partNameController = TextEditingController();
  TextEditingController partCostController = TextEditingController();
  TextEditingController travelFeeController = TextEditingController();
  TextEditingController vatPerController = TextEditingController();
  TextEditingController invoiceNoteController = TextEditingController();

  FocusNode laborFocus = FocusNode();
  FocusNode laborRateFocus = FocusNode();
  FocusNode partNameFocus = FocusNode();
  FocusNode partCostFocus = FocusNode();
  FocusNode travelFeeFocus = FocusNode();
  FocusNode vatPerFocus = FocusNode();
  FocusNode invoiceNoteFocus = FocusNode();



  invoiceModule({ required BuildContext context, String? ticketId, String? clientId, roomId, invoiceId, messageId}) async {
    if (!await isNetworkAvailable()) {
      navigatorKey.currentContext?.showCustomSnackBar("please check internet connection.");
      return;
    }

    final laborHours = num.tryParse(laborHrsController.text) ?? 0.0;
    final laborRate = num.tryParse(laborRateController.text) ?? 0.0;
    final partCost = num.tryParse(partCostController.text) ?? 0;
    final vat = num.tryParse(vatPerController.text) ?? 0;
    final travelFee = num.tryParse(travelFeeController.text) ?? 0;

    if (laborHours <= 0 || laborRate <= 0) {
      // Handle invalid labor hours or rate
      return;
    }


    var params = json.encode({
      "type": invoiceId != null ? "updateInvoice" : "createInvoice",
      "isFinal": invoiceId != null ? true : false,
      "chatRoomId": roomId,
      "invoiceId": invoiceId ?? "",
      "messageId": messageId ?? "",
      "clientUserId": clientId.toString().isEmpty
          ? StorageHelper().getClientId()
          : clientId.toString(),
      "labourDetails": {
        "hoursWorked": laborHours,
        "hourlyRate": laborRate,
      },
      "partNames": partNameController.text,
      "partCost": partCost,
      "vat": vat,
      "travelFee": travelFee,
      "invoiceNotes": invoiceNoteController.text,
    });

    print('paramsparams----->$params');


     emit(UpdateInvoiceWait());
    try {
      final val = await ClientRequest.invoiceModule(body: params, ticketId: ticketId);
      emit(UpdateInvoiceSuccess(val));
      context.pop(true);

      // WidgetsBinding.instance.addPostFrameCallback((_) {
      // context.pushNamed(
      //   RoutePath.invoiceSummeryScreen,
      //   queryParameters: {
      //     "labor": "${val.data?.labourRate ?? ''}",
      //     "part": val.data?.partNames ?? '',
      //     "travel": "${val.data?.travelFee ?? ''}",
      //     "vat": "${val.data?.vat ?? ''}",
      //     "total": "${val.data?.totalCost ?? ''}",
      //   },
      // );

      toastMessage(val.message ?? "Invoice updated successfully");
      // });
    } catch (e) {
      emit(UpdateInvoiceIssue());
      // Log or handle the error
      print('Error updating invoice: $e');
    }
  }


}
