import 'package:technician/logic/cubits/dashboard_cubit/invoice_cubit/details/invoice_detail_cubit.dart';
import 'package:technician/model/invoice_model/invoice_listing_model.dart';
import 'package:technician/screen/settings/payment_dispute/payment_disput.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/utils/toast_message.dart';
import 'package:technician/widget/date_convertor.dart';

class DisputeDetailScreen extends StatelessWidget {
  final Invoices? invoice;

  const DisputeDetailScreen({super.key, this.invoice});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.disputeDetailView,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CommonButton(
            toolTipMessage: AppString.sendReminderEmail,
            bgColor: ColorHelper.whiteColor,
            borderColor: ColorHelper.goldColor,
            borderWidth: 1.0,
            onPress: () {
              showDialog(
                context: context,
                builder: (BuildContext ctx) {
                  return  BlocProvider(
                    create: (context) => InvoiceDetailCubit(),
                    child: BlocBuilder<InvoiceDetailCubit, InvoiceDetailState>(
                      builder: (context, state) {
                        if (state is SendRMDone) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            Navigator.pop(ctx);
                            toastMessage('Reminder email sent successfully');
                          });
                        }
                        return
                          state is SendRMLoading ? fixSizeLoader(color: ColorHelper.primaryColor, size: 40.0) :
                          AlertDialog(
                            elevation: 0,
                            backgroundColor: ColorHelper.whiteColor,
                            title: Text(
                              'Confirm Action',
                              style: AppTextStyles().nunitoSansTextStyle(
                                fontSize: FontHelper.size_18,
                                fontWeight: FontWeight.bold,
                                color: ColorHelper.primaryColor,
                              ),
                            ),
                            content: Text(
                              'Are you sure you want to send a reminder email?',
                              style: AppTextStyles().nunitoSansTextStyle(
                                fontSize: FontHelper.size_16,
                                color: ColorHelper.primaryColor,
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text("Cancel"),
                              ),
                              TextButton(
                                onPressed: () {
                                  context.read<InvoiceDetailCubit>().sendRmModule(invoiceId: invoice?.invoiceId??'');
                                },
                                child:const Text("Confirm"),
                              )
                            ],
                          );
                      },
                    ),
                  );
                },
              );
            },
            child: Text(
              AppString.sendReminderEmail,
              style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_18,
                fontWeight: FontWeight.bold,
                color: ColorHelper.goldColor,
              ),
            ),
          ),
          vGap(2.0.h),
          CommonButton(onPress: () => context.pushNamed(RoutePath.contactAdminScreen),
            buttonText: AppString.contactAdmin.toUpperCase(),
            bgColor: ColorHelper.primaryColor,
          )
        ],
      ).paddingAll(DimensHelper.dimens_30),

     body: _buildMainBody(),
    );
  }


  //------build main body -----

  _buildMainBody(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppString.disputeDetailViewSub,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w400,
            color: ColorHelper.primaryColor,
          ),
        ),
        vGap(2.0.h),


        paymentDisputeCard(
          labelText1: "Viewed",
          labelText2: "Current Status",
          labelValue1: formatDateWithTime(invoice?.viewedAt??'_'),
          labelValue2: "Under Review",
            id: "Invoice #: ${invoice?.invoiceId != null && invoice!.invoiceId!.length >= 4
                ? invoice!.invoiceId!.substring(invoice!.invoiceId!.length - 4)
                : 'N/A'}",
            noView: true
        ),


    vGap(2.0.h),
        paymentDisputeCard(
          labelText1: "Vessel Name",
          labelText2: "Amount",
          labelText3: "Sent Date",
          labelText4: "Status",
          labelText5: "Dispute Reason",
          labelText6: "Payment Method",

          labelValue1: invoice?.vesselName ?? 'N/A',
          labelValue2: "\$${invoice?.finalAmount ?? '0.00'}",
          labelValue3: formatDateWithTime(invoice?.sentDate??'_'),
          labelValue4: invoice?.status ?? 'N/A',
            labelValue5: invoice?.disputeReason ?? 'N/A',
            labelValue6: invoice?.paymentMethod ?? 'N/A',
            noId: true,
          noView: true
        ),

        vGap(2.0.h),

        Text(
          AppString.technicalNotes,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w400,
            color: ColorHelper.primaryColor,
          ),
        ),


        vGap(1.0.h),

        Text(
          invoice?.technicianNotes??'',
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w700,
            color: ColorHelper.primaryColor,
          ),
        ),



      ],
    ).paddingAll(DimensHelper.dimens_30);
  }

}





