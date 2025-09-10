import 'package:technician/logic/cubits/dashboard_cubit/invoice_cubit/details/invoice_detail_cubit.dart';
import 'package:technician/screen/ticket/new_invoice/invoice_summery_card_widget.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/model/invoice_model/payment_status_model.dart';
import 'package:technician/utils/toast_message.dart';
import 'package:technician/widget/date_convertor.dart';
import 'package:technician/widget/report_dispute_sheet.dart';

class PaymentStatus extends StatefulWidget {
  final String? invoiceId;

  const PaymentStatus({super.key, this.invoiceId});

  @override
  State<PaymentStatus> createState() => _PaymentStatusState();
}

class _PaymentStatusState extends State<PaymentStatus> {

  @override
  void initState() {
    // TODO: implement initState
    context.read<InvoiceDetailCubit>().paymentStatusModule(invoiceId: widget.invoiceId ?? '');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(0.0, 5.0.h),
          child: buildAppBar(
            context: context,
            title: AppString.paymentStatus,
            style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_18, fontWeight: FontWeight.w700, color: ColorHelper.goldColor),
          )),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildFABs(context, widget.invoiceId ?? ''),
      body: BlocBuilder<InvoiceDetailCubit, InvoiceDetailState>(
        builder: (context, state) {
          if (state is InvoiceDetailInitial || state is InvoiceStatusWait) {
            return fixSizeLoader(color: ColorHelper.primaryColor, size: 40.0);
          } else if (state is InvoiceStatusDone) {
            return _buildMainBody(state.response.data);
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }

  //------main - body --------
  Widget _buildMainBody(Data? data) {
    final issue = data?.issueDetails;
    final financial = data?.financialDetails;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppString.paymentStatusSub,
            style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w400,
              color: ColorHelper.primaryColor,
            ),
          ),
          vGap(2.0.h),
          InvoiceSummeryCard(
            labelText1: "Labor",
            labelText2: "Parts",
            labelText3: "Travel",
            labelText4: "VAT(${financial?.fees?.vat ?? 0}%)",
            vessel: "\$${financial?.labourDetails?.total ?? 0}",
            id: "#${data?.invoiceDetails?.invoiceNumber ?? '-'}",
            issueCategory: "\$${financial?.parts?.cost ?? 0}",
            client: "\$${financial?.fees?.travel ?? 0}",
            location: "\$${financial?.fees?.vatAmount?.toStringAsFixed(2) ?? '0.00'}",
            amount: financial?.totals?.grandTotal?.toStringAsFixed(2) ?? '0.00',
            onEdit: () => print("Edit tapped"),
            onDelete: () => print("Delete tapped"),
          ),

          vGap(2.0.h),

          // ✅ Issue Details
          Text(
            AppString.issueDetails,
            style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w700,
              color: ColorHelper.primaryColor,
            ),
          ),
          vGap(1.0.h),

          _buildIssueDetail(issue),
          vGap(30.0.h),
        ],
      ).paddingAll(DimensHelper.dimens_30),
    );
  }

  //--------_buildIssueDetail-------
  Widget _buildIssueDetail(IssueDetails? issue) {
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
        border: Border.all(color: ColorHelper.grey200),
      ),
      padding: const EdgeInsets.all(DimensHelper.dimens_14),
      margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          vGap(1.0.h),
          titleWidget(text: "Reported"),
          subTitleWidget(subText: formatDateWithTime(issue?.reportDate ?? "-")),

          vGap(1.0.h),
          titleWidget(text: 'Urgency'),
          subTitleWidget(subText: issue?.status ?? "-"),

          vGap(1.0.h),
          titleWidget(text: 'Description'),
          subTitleWidget(subText: issue?.issueDescription ?? "-"),

          vGap(1.0.h),
          titleWidget(text: 'Attachments'),
          vGap(1.0.h),
          // _buildAttachments(issue?.attachments ?? []),
        ],
      ),
    );
  }

  Widget _buildAttachments(List<Attachments> attachments) {
    return SizedBox(
      height: DimensHelper.dimens_120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: attachments.length,
        separatorBuilder: (_, __) => SizedBox(width: 4.0.w),
        itemBuilder: (context, index) {
          final file = attachments[index];
          return ClipRRect(
            borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
            child: Image.network(
              file.uploadedPath ?? "",
              fit: BoxFit.cover,
            ),
          );
        },
      ),
    );
  }

  Widget _buildFABs(BuildContext context, String invoiceId) {
    return Column(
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
                          Navigator.pop(ctx); // Close the dialog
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
                              context.read<InvoiceDetailCubit>().sendRmModule(invoiceId: invoiceId);
                            },
                            child:Text("Confirm"),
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
        CommonButton(
          toolTipMessage: AppString.reportDisputeToAdmin,
          bgColor: ColorHelper.primaryColor,
          onPress: () {
            _showReportDisputeSheet(
              context,
              sid: context
                  .read<InvoiceDetailCubit>()
                  .invoiceSid,
            );
          },
          buttonText: AppString.reportDisputeToAdmin,
        ),
      ],
    ).paddingSymmetric(horizontal: DimensHelper.dimens_30);
  }
}

comTile({String? text, subText, icon, h}) {
  return ListTile(
    contentPadding: EdgeInsets.zero,
    leading: customAssetImage(imgName: icon, height: h ?? 3.0.h),
    title: titleWidget(text: text),
    subtitle: subTitleWidget(subText: subText),
  );
}

Widget titleWidget({String? text}) {
  return Text(
    text ?? AppString.vesselName,
    style: AppTextStyles()
        .nunitoSansTextStyle(fontSize: FontHelper.size_14, height: 0.2.h, fontWeight: FontWeight.w400, color: ColorHelper.greyTitleText),
  );
}

Widget subTitleWidget({String? subText}) {
  return Text(
    subText ?? 'Ion Spirit – Bavaria Cruiser 46',
    style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.w700, color: ColorHelper.primaryColor),
  );
}

Widget infoContent({String? title, subTitle}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title ?? "Name",
        style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_14, fontWeight: FontWeight.w400, color: ColorHelper.greyTitleText),
      ),
      // vGap(1.0.h),
      Text(
        subTitle ?? "George Petros",
        style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.w700, color: ColorHelper.primaryColor),
      ),
    ],
  );
}

Widget etsText({title, titleStyle, subTitle, subStyle}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title ?? 'Service Fee',
        style: titleStyle ??
            AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_14, fontWeight: FontWeight.w500, color: ColorHelper.goldColor),
      ),
      Text(
        subTitle ?? '100.00',
        style:
        subStyle ?? AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_14, fontWeight: FontWeight.w700, color: ColorHelper.goldColor),
      ),
    ],
  ).paddingOnly(bottom: DimensHelper.dimens_14);
}

_showReportDisputeSheet(BuildContext context, {String? sid}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) =>
        BlocProvider(
          create: (context) => InvoiceDetailCubit(),
          child: ReportDisputeSheet(sid: sid ?? ''),
        ),
  ).then((res) {
    if (res == true) {
      context.pop(true);
    }
  });
}
