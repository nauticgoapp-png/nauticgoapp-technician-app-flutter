import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:technician/logic/cubits/dashboard_cubit/invoice_cubit/details/invoice_detail_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/utils/toast_message.dart';
import 'package:technician/widget/text_fiels.dart';

class ReportDisputeSheet extends StatefulWidget {
  final String sid;

  const ReportDisputeSheet({super.key, required this.sid});

  @override
  State<ReportDisputeSheet> createState() => _ReportDisputeSheetState();
}

class _ReportDisputeSheetState extends State<ReportDisputeSheet> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _disputeController = TextEditingController();
  final TextEditingController _disputeReasonController = TextEditingController();
  final FocusNode _disputeFocusNode = FocusNode();
  final FocusNode _disputeReasonFocusNode = FocusNode();

  @override
  void dispose() {
    _disputeController.dispose();
    _disputeFocusNode.dispose();
    _disputeReasonController.dispose();
    _disputeReasonFocusNode.dispose();
    super.dispose();
  }

   String? _validateDisputeNote(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a note.';
    }
    if (value.trim().length < 4) {
      return 'note must be at least 4 characters long';
    }
    return null;
  }

   String? _validateDisputeReason(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter a dispute reason';
    }
    if (value.trim().length < 10) {
      return 'Dispute reason must be at least 10 characters long';
    }
    return null;
  }



  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Title
              Text(
                AppString.reportDisputeToAdmin,
                style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.bold,
                  color: ColorHelper.goldColor,
                ),
                textAlign: TextAlign.center,
              ),
              vGap( 2.0.h),
              // Subtitle
              Text(
                AppString.reportDisputeToAdminSub,
                textAlign: TextAlign.center,
                style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_16,
                  fontWeight: FontWeight.w400,
                  color: ColorHelper.primaryColor,
                ),
              ),
              vGap(3.0.h),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  AppString.technicianNote,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
              ),
              vGap( 1.0.h),
               CommonTextField(
                readOnly: false,
                controller: _disputeController,
                currentFocus: _disputeFocusNode,
                nextFocus: _disputeReasonFocusNode,
                hintText: 'please enter ${AppString.technicianNote.toLowerCase()}',
                validator: _validateDisputeNote,
                textInputAction: TextInputAction.done,
                // onFieldSubmitted: (_) {
                //   if (_formKey.currentState!.validate()) {
                //     context.read<InvoiceDetailCubit>().confirmDisputeModule(
                //       isDisputed: true,
                //       invoiceId: widget.sid,
                //       disputeNotes: _disputeController.text.trim(),
                //     );
                //   }
                // },
              ),
              vGap( 4.0.h),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  AppString.disputeReason,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
              ),
              vGap( 1.0.h),
              CommonTextField(
                readOnly: false,
                controller: _disputeReasonController,
                currentFocus: _disputeReasonFocusNode,
                nextFocus: _disputeFocusNode,
                maxLine: 3,
                hintText: 'please enter ${AppString.disputeReason.toLowerCase()}',
                validator: _validateDisputeReason,
                textInputAction: TextInputAction.done,
                // onFieldSubmitted: (_) {
                //   if (_formKey.currentState!.validate()) {
                //     context.read<InvoiceDetailCubit>().confirmDisputeModule(
                //       isDisputed: true,
                //       invoiceId: widget.sid,
                //       disputeNotes: _disputeController.text.trim(),
                //     );
                //   }
                // },
              ),
              vGap( 4.0.h),
               BlocProvider(
                create: (context) => InvoiceDetailCubit(),
                child: BlocConsumer<InvoiceDetailCubit, InvoiceDetailState>(
                  listener: (context, state) {
                    if (state is DisputeDone) {
                      toastMessage('Dispute reported successfully');
                      context.pop(true);
                    } else if (state is DisputeError) {
                      // toastMessage(decodeError['message']??'',color: ColorHelper.unusedColor,position:  DelightSnackbarPosition.top);
                     }
                  },
                  builder: (context, state) {
                    return CommonButton(
                      bgColor: ColorHelper.whiteColor,
                      borderColor: ColorHelper.goldColor,
                      borderWidth: 1.0,
                      onPress: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<InvoiceDetailCubit>().confirmDisputeModule(
                            isDisputed: true,
                            invoiceId: widget.sid,
                            disputeNotes: _disputeController.text.trim(),
                            disputeReason: _disputeReasonController.text.trim(),
                          );
                        } else {
                          toastMessage('Please fill in a valid dispute reason',color: ColorHelper.unusedColor,position:  DelightSnackbarPosition.top);
                         }
                      },
                      child: state is DisputePending
                          ? fixSizeLoader(color: ColorHelper.primaryColor)
                          : Text(
                        AppString.confirmDispute,
                        style: AppTextStyles().nunitoSansTextStyle(
                          fontSize: FontHelper.size_18,
                          fontWeight: FontWeight.bold,
                          color: ColorHelper.goldColor,
                        ),
                      ),
                    );
                  },
                ),
              ),
              vGap( 2.0.h),
              // Cancel Button
              CommonButton(
                bgColor: ColorHelper.primaryColor,
                onPress: () => context.pop(),
                buttonText: AppString.cancel,
              ),
              vGap( 2.0.h),
            ],
          ).paddingAll(DimensHelper.dimens_20),
        ),
      ).paddingOnly(bottom: MediaQuery.of(context).viewInsets.bottom),
    );
  }
}