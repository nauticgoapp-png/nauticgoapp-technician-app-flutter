import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:technician/screen/ticket/update_invoice/update_invoice_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/utils/toast_message.dart';
import 'package:technician/widget/text_fiels.dart';

class NewInvoiceScreen extends StatelessWidget {
  final String ticketSid;
  final String clientId;
  final String roomId;
  final String? invoiceId;
  final String? messageId;

  // Prefill fields
  final String? laborHours;
  final String? laborRate;
  final String? partName;
  final String? partCost;
  final String? travelFee;
  final String? vat;
  final String? invoiceNotes;

  NewInvoiceScreen({
    super.key,
    required this.ticketSid,
    required this.clientId,
    required this.roomId,
    this.invoiceId,
    this.messageId,
    this.laborHours,
    this.laborRate,
    this.partName,
    this.partCost,
    this.travelFee,
    this.vat,
    this.invoiceNotes,
  });

// class NewInvoiceScreen extends StatelessWidget {
//   final String ticketSid;
//   final String clientId;
//   final String roomId;
//
//   NewInvoiceScreen({super.key, required this.ticketSid, required this.clientId, required this.roomId});

  @override
  Widget build(BuildContext context) {
     return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.newInvoice,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      body: _buildMainBody(),
    );
  }

  Widget _buildMainBody() {
    return BlocBuilder<UpdateInvoiceCubit, UpdateInvoiceState>(
      builder: (context, state) {
        final cubit = context.read<UpdateInvoiceCubit>();


// Prefill only if controllers are empty
        if (cubit.laborHrsController.text.isEmpty && laborHours != null) {
          cubit.laborHrsController.text = laborHours!;
          cubit.laborRateController.text = laborRate ?? '';
          cubit.partNameController.text = partName ?? '';
          cubit.partCostController.text = partCost ?? '';
          cubit.travelFeeController.text = travelFee ?? '';
          cubit.vatPerController.text = vat ?? '';
          cubit.invoiceNoteController.text = invoiceNotes ?? '';
        }



        return SingleChildScrollView(
          child: Form(
            key: form,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppString.newInvoiceSub,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(2.0.h),


                //------laborHours -----

                Text(
                  AppString.laborHours,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),

                CommonTextField(
                  controller: cubit.laborHrsController,
                  currentFocus: cubit.laborFocus,
                  nextFocus: cubit.laborRateFocus,
                  textInputFormatter: [FilteringTextInputFormatter.digitsOnly],
                  hintText: "Enter ${AppString.laborHours}",
                  errorMessage: "please enter ${AppString.laborHours}",
                ),

                vGap(2.0.h),
                //------labor rate  -----

                Text(
                  AppString.laborRate,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),

                vGap(1.0.h),
                CommonTextField(
                  controller: cubit.laborRateController,
                  currentFocus: cubit.laborRateFocus,
                  textInputFormatter: [FilteringTextInputFormatter.digitsOnly],
                  nextFocus: cubit.partNameFocus,
                  hintText: AppString.enterLaborRate,
                  errorMessage: "please enter ${AppString.enterLaborRate}",
                ),
                vGap(2.0.h),
                //------part name  -----

                Text(
                  AppString.partName,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),
                CommonTextField(
                    controller: cubit.partNameController,
                    currentFocus: cubit.partNameFocus,
                    nextFocus: cubit.partCostFocus,
                    errorMessage: "please enter ${AppString.enterPartName}",
                    hintText: AppString.enterPartName),
                vGap(2.0.h),

                //------part cost -----

                Text(
                  AppString.partCost,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),

                CommonTextField(
                    controller: cubit.partCostController,
                    currentFocus: cubit.partCostFocus,
                    nextFocus: cubit.travelFeeFocus,
                    textInputFormatter: [FilteringTextInputFormatter.digitsOnly],
                    errorMessage: "please enter ${AppString.enterPartCost}",
                    hintText: AppString.enterPartCost),

                vGap(2.0.h),
                //------travel fee -----

                Text(
                  AppString.travelFee,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),

                CommonTextField(
                    controller: cubit.travelFeeController,
                    currentFocus: cubit.travelFeeFocus,
                    nextFocus: cubit.vatPerFocus,
                    textInputFormatter: [FilteringTextInputFormatter.digitsOnly],
                    errorMessage: "please enter ${AppString.travelFee}",
                    hintText: AppString.travelFee),


                vGap(2.0.h),
                //------var % -----

                Text(
                  AppString.vat,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),

                CommonTextField(
                    controller: cubit.vatPerController,
                    currentFocus: cubit.vatPerFocus,
                    textInputFormatter: [FilteringTextInputFormatter.digitsOnly],
                    nextFocus: cubit.invoiceNoteFocus,
                    hintText: AppString.entreVat),



                vGap(2.0.h),
                // //------var % -----

                Text(
                  AppString.invoiceNote,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),

                CommonTextField(
                    maxLine: 3,
                    controller: cubit.invoiceNoteController,
                    currentFocus: cubit.invoiceNoteFocus,
                    nextFocus: cubit.laborFocus,
                    errorMessage: "please enter ${AppString.enterInvoiceNote}",
                    hintText: AppString.enterInvoiceNote),


                vGap(4.0.h),

                _buildSubmit(context: context),

                vGap(10.0.h),

              ],
            ),
          ),
        );
      },
    ).paddingAll(DimensHelper.dimens_30);
  }

  final form = GlobalKey<FormState>();

  _buildSubmit({required BuildContext context}) {
    return BlocConsumer<UpdateInvoiceCubit, UpdateInvoiceState>(
      listener: (context, state) {},
      builder: (context, state) {
        return CommonButton(
          toolTipMessage: AppString.submitText,
          bgColor: ColorHelper.primaryColor,
          onPress: () {
            if (form.currentState!.validate()) {
              context.read<UpdateInvoiceCubit>().invoiceModule(
                  context: context,
                ticketId: ticketSid,
                clientId: clientId,
                roomId: roomId,
                invoiceId: invoiceId,
                messageId: messageId,
              );
            }
          },
          child: state is UpdateInvoiceWait
              ? fixSizeLoader(color: ColorHelper.goldColor)
              : Text(
            AppString.submitText,
            style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w700,
              color: ColorHelper.whiteColor,
            ),
          ),
        );
      },
    );
  }



}

