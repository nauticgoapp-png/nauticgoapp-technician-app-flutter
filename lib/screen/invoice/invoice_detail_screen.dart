import 'package:technician/logic/cubits/dashboard_cubit/invoice_cubit/details/invoice_detail_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';
import '../../model/invoice_model/summary.dart';
import '../ticket/new_invoice/invoice_summery_card_widget.dart';

class InvoiceViewDetail extends StatelessWidget {
  final String? sId;

  const InvoiceViewDetail({super.key, this.sId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.invoiceDetail,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildFab(context),
      body: BlocBuilder<InvoiceDetailCubit, InvoiceDetailState>(
        builder: (context, state) {
          if (state is InvoiceSummaryWait) {
            // return
            // Padding(padding: const EdgeInsets.all(DimensHelper.dimens_30),
            // child:  buildDataLoadingWidget(itemCount: 2, hight: 20.h));
            return fixSizeLoader(color: ColorHelper.primaryColor, size: 40.0);
          } else if (state is InvoiceSummaryDone) {
            return _buildMainBody(data: state.response.data);
          } else {
            return const Center(child: Text("Something went wrong!"));
          }
        },
      ),
    );
  }

  Widget _buildFab(BuildContext context) {
    return BlocBuilder<InvoiceDetailCubit, InvoiceDetailState>(
      builder: (context, state) {
        if (state is InvoiceSummaryDone) {
          return state.response.data?.invoice?.status.toString().toLowerCase() == "disputed"
              ? const SizedBox.shrink()
              : Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CommonButton(
                      bgColor: state.response.data?.invoice?.status.toString().toLowerCase() != 'pending'
                          ? ColorHelper.primaryColor
                          : ColorHelper.conventedStatusColor,
                      borderWidth: 1.0,
                      onPress: () {},
                      // => context.pushNamed(RoutePath.paymentStatus, queryParameters: {'invoiceId': state.response.data?.invoice?.sId??''}),
                      child: Text(
                        state.response.data?.invoice?.status.toString().toUpperCase() ?? '',
                        // AppString.pending,
                        style: AppTextStyles().nunitoSansTextStyle(
                          fontSize: FontHelper.size_18,
                          fontWeight: FontWeight.bold,
                          color: ColorHelper.whiteColor,
                        ),
                      ),
                    ),
                    vGap(2.0.h),
                    CommonButton(
                      toolTipMessage: AppString.trackPayment,
                      bgColor: ColorHelper.primaryColor,
                      onPress: () => context
                          .pushNamed(RoutePath.paymentStatus, queryParameters: {'invoiceId': state.response.data?.invoice?.sId ?? ''}).then((yes) {
                        if (yes == true) {
                          context.read<InvoiceDetailCubit>().detailSummaryModule(invoiceId: state.response.data?.invoice?.sId ?? '');
                        }
                      }),
                      buttonText: AppString.trackPayment,
                    ),
                    vGap(2.0.h),
                  ],
                );
        }
        return const SizedBox.shrink();
      },
    ).paddingSymmetric(horizontal: DimensHelper.dimens_30);
  }

  // Pass API response data here
  Widget _buildMainBody({Data? data}) {
    if (data == null) return const Center(child: Text("No data available"));

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppString.invoiceDetailSub,
              style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor,
              )),
          vGap(2.0.h),

          // Client Info
          Text(AppString.clientInfo,
              style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor,
              )),
          _buildInfoSummary(data.clientInfo),
          vGap(2.0.h),

          // Vessel Info
          Text(AppString.vessel,
              style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor,
              )),

          _buildVesselInfo(data.vesselInfo),
          // _buildTechInfo(data.vesselInfo, data.technicianInfo),
          vGap(2.0.h),

          // Invoice Summary
          InvoiceSummeryCard(
            labelText1: "Labor",
            labelText2: "Parts",
            labelText3: "Travel",
            labelText4: "VAT (${data.invoiceDetails?.fees?.vat ?? 0}%)",
            vessel: "\$${data.invoiceDetails?.labourDetails?.total ?? 0}",
            id: data.invoice?.invoiceNumber ?? "-",
            issueCategory: "\$${data.invoiceDetails?.parts?.cost ?? 0}",
            client: data.invoiceDetails?.parts?.names ?? "-",
            location: "\$${data.invoiceDetails?.fees?.travel ?? 0}",
            amount: "\$${(data.invoiceDetails?.totals?.grandTotal ?? 0).toStringAsFixed(2)}",
            onEdit: () => print("Edit tapped"),
            onDelete: () => print("Delete tapped"),
          ),
          vGap(30.0.h),
        ],
      ).paddingAll(DimensHelper.dimens_30),
    );
  }

  Widget _buildInfoSummary(ClientInfo? clientInfo) {
    if (clientInfo == null) return const SizedBox();

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
        border: Border.all(color: ColorHelper.grey200),
      ),
      padding: const EdgeInsets.all(DimensHelper.dimens_14),
      margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          comTile(icon: AppImages.personIcon, h: 26.0, text: "Name", subText: clientInfo.fullname ?? "-"),
          comTile(icon: AppImages.emailFileIcon, h: 22.0, text: 'Email Address', subText: clientInfo.email ?? "-"),
          comTile(icon: AppImages.phoneIcon, h: 26.0, text: 'Contact Number', subText: clientInfo.phoneNumber ?? "-"),
        ],
      ),
    );
  }

  Widget _buildVesselInfo(VesselInfo? vesselInfo) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
        border: Border.all(color: ColorHelper.grey200),
      ),
      padding: const EdgeInsets.all(DimensHelper.dimens_20),
      margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: infoContent(title: "Name", subTitle: vesselInfo?.vesselName ?? "-"),
          ),
          hGap(4.0.w),

          Expanded(
            child: infoContent(title: "Vessel Id", subTitle: '# ${vesselInfo?.vesselId?.substring(0,4) ?? "-"}'),
          ),


        ],
      ),
    );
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
