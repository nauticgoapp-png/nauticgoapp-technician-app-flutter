import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';

part 'new_invoice_state.dart';

class NewInvoiceCubit extends Cubit<NewInvoiceState> {
  NewInvoiceCubit() : super(NewInvoiceInitial());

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

  final form = GlobalKey<FormState>();




}
