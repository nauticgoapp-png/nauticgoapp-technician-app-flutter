import 'package:technician/utils/export_files.dart';
import 'package:technician/extension/status_extension.dart';
import 'package:technician/logic/cubits/dashboard_cubit/invoice_cubit/invoice_listing_cubit.dart';
import 'package:technician/widget/date_convertor.dart';
 import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';

class PaymentDisputeScreen extends StatefulWidget {
  const PaymentDisputeScreen({super.key});

  @override
  State<PaymentDisputeScreen> createState() => _PaymentDisputeScreenState();
}

class _PaymentDisputeScreenState extends State<PaymentDisputeScreen> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<InvoiceListingCubit>();
    cubit.fetchInvoices(isInitial: true);

    cubit.scrollController.addListener(() {
      if (cubit.scrollController.position.pixels >= cubit.scrollController.position.maxScrollExtent - 200 &&
          !cubit.isLoadingMore &&
          cubit.hasMoreData) {
        cubit.fetchInvoices();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.paymentDispute,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          vGap(2.0.h),
          Text(
            AppString.paymentDisputeSub,
            style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w400,
              color: ColorHelper.primaryColor,
            ),
          ).paddingSymmetric(horizontal:DimensHelper.dimens_30),
          // vGap(2.0.h),
          BlocBuilder<InvoiceListingCubit, InvoiceListingState>(
            builder: (context, state) {
              final cubit = context.read<InvoiceListingCubit>();

              if (state is InvoiceListingLoading && cubit.pageValue == 1) {
                return Padding(padding: const EdgeInsets.all(DimensHelper.dimens_30),child: buildDataLoadingWidget());
               }

              if (state is InvoiceListingDone) {
                final invoices = state.result.data?.invoices ?? [];

                if (invoices.isEmpty) {
                  return const Center(child: Text("No invoices found"));
                }

                return Expanded(
                  child: ListView.separated(
                    controller: cubit.scrollController,
                    padding: const EdgeInsets.all(DimensHelper.dimens_30),
                    physics: const BouncingScrollPhysics(),
                     itemCount: invoices.length + 1,
                    separatorBuilder: (BuildContext context, int index) => vGap(2.0.h),
                    itemBuilder: (context, index) {
                      if (index < invoices.length) {
                        final invoice = invoices[index];
                        return  GestureDetector(
                          onTap: () => context.pushNamed(
                            RoutePath.disputeDetailScreen,
                            extra: {
                              'invoice': invoice,
                            },
                          ),
                          // onTap: () => context.pushNamed(RoutePath.disputeDetailScreen),
                          child: paymentDisputeCard(
                            labelText1: "Vessel Name",
                            labelText2: "Amount",
                            labelText3: "Sent Date",
                            labelText4: "Status",
                            labelValue1: invoice.vesselName??'',
                            labelValue2: '\$${invoice.finalAmount??'0.00'}',
                            labelValue3:  formatDateWithTime(invoice.sentDate??''),
                            labelValue4: invoice.status??'',
                            id: "Invoice #: ${invoice.invoiceId?.substring(invoice.invoiceId!.length - 4)}",
                          ),
                        );
                          // _buildInvoiceCard(invoice);
                      } else {
                        return cubit.hasMoreData ? fixSizeLoader(color: ColorHelper.primaryColor, size: 30.0) : const SizedBox.shrink();
                      }
                    },
                  ),
                );
              }

              if (state is InvoiceListingError) {
                return const Center(child: Text("Error loading invoices"));
              }

              return const SizedBox();
            },
          ),
        ],
      ),
    );
  }



  // ---- Helpers ----
  Widget titleWidget({String? text}) {
    return Text(
      text ?? '',
      style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_14, fontWeight: FontWeight.w400, color: ColorHelper.greyTitleText),
    );
  }

  Widget subTitleWidget({String? subText, textColor}) {
    return Text(
      subText ?? '',
      style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.w700, color: textColor ?? ColorHelper.primaryColor),
    );
  }

}




Widget paymentDisputeCard(
    {bool noView = false,
    bool noId = false,
    id,
    labelText1,
    labelText2,
    labelText3,
    labelText4,
    labelText5,
    labelText6,
    labelValue1,
    labelValue2,
    labelValue3,
    labelValue4,
    labelValue5,
    labelValue6}) {
   return Container(
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(DimensHelper.dimens_12), color: ColorHelper.whiteColor, boxShadow: [
      BoxShadow(
        offset: const Offset(0, 4),
        blurRadius: 4,
        color: Colors.grey.shade300,
      )
    ]),
    padding: const EdgeInsets.all(DimensHelper.dimens_16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        noId
            ? const SizedBox.shrink()
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(id ?? '#NE-8421 – High',
                      style: AppTextStyles()
                          .nunitoSansTextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.w700, color: ColorHelper.goldColor)),
                  noView
                      ? const SizedBox.shrink()
                      : Row(
                        children: [
                          Text(
                            'View',
                            style: AppTextStyles()
                                .nunitoSansTextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.bold, color: ColorHelper.primaryColor),
                          ),
                          const Icon(Icons.chevron_right, color: ColorHelper.primaryColor),
                        ],
                      ),
                ],
              ),
        noId
            ? const SizedBox.shrink()
            : Container(
                margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_14),
                width: double.maxFinite,
                height: 1.4,
                color: ColorHelper.grey200,
              ),
        Row(
          children: [
            _buildGridItem(
              // icon: AppImages.vesselIcon,
              label: labelText1 ?? '',
              value: labelValue1 ?? '',
            ),
            hGap(4.0.w),
            _buildGridItem(
              // icon: AppImages.yachtIcon,
              label: labelText2 ?? '',
              value: labelValue2 ?? '',
            ),
          ],
        ),
        vGap(DimensHelper.dimens_10),
        Visibility(
          visible: labelText3 != null || labelText4 != null,
          child: Row(
            children: [
              _buildGridItem(
                // icon: AppImages.typeIcon,
                label: labelText3 ?? '',
                value: labelValue3 ?? '',
              ),
              hGap(4.0.w),
              _buildGridItem(
                label:labelText4 ?? '',
                value: invoiceStatusFromString(labelValue4).label,
                color: invoiceStatusFromString(labelValue4).color
                // labelValue4 ?? '',
              ),
            ],
          ),
        ),
        vGap(DimensHelper.dimens_10),
        Visibility(
          visible: labelText5 != null || labelText6 != null,
          child: Row(
            children: [
              _buildGridItem(
                // icon: AppImages.typeIcon,
                label: labelText5 ?? '',
                value: labelValue5 ?? '',
              ),
              hGap(4.0.w),
              _buildGridItem(
                // icon: AppImages.typeIcon,
                label: labelText6 ?? '',
                value: labelValue6 ?? '',
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _buildGridItem({required String label, required String value, color}) {
   return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_12, fontWeight: FontWeight.w600, color: ColorHelper.greyTitleText)),
        const SizedBox(height: 4),
        Text(value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.w600, color: color?? ColorHelper
                .primaryColor)),
        // const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    ),
  );
}
