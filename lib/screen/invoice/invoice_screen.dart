import 'package:technician/extension/status_extension.dart';
import 'package:technician/logic/cubits/dashboard_cubit/invoice_cubit/invoice_listing_cubit.dart';
import 'package:technician/model/invoice_model/invoice_listing_model.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';

class InvoicePage extends StatefulWidget {
  const InvoicePage({super.key});

  @override
  State<InvoicePage> createState() => _InvoicePageState();
}

class _InvoicePageState extends State<InvoicePage> {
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
      body: BlocBuilder<InvoiceListingCubit, InvoiceListingState>(
        builder: (context, state) {
          final cubit = context.read<InvoiceListingCubit>();

          if (state is InvoiceListingLoading && cubit.pageValue == 1) {
            return Padding(padding: const EdgeInsets.all(DimensHelper.dimens_30),
            child: buildDataLoadingWidget(),
            );
            // return fixSizeLoader(color: ColorHelper.primaryColor, size: 40.0);
          }

          if (state is InvoiceListingDone) {
            final invoices = state.result.data?.invoices ?? [];

            if (invoices.isEmpty) {
              return const Center(child: Text("No invoices found"));
            }

            return ListView.separated(
              controller: cubit.scrollController,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(DimensHelper.dimens_30),
              itemCount: invoices.length + 1,
              separatorBuilder: (BuildContext context, int index) => vGap(2.0.h),
              itemBuilder: (context, index) {
                if (index < invoices.length) {
                  final invoice = invoices[index];
                  return _buildInvoiceCard(invoice);
                } else {
                  return cubit.hasMoreData ? fixSizeLoader(color: ColorHelper.primaryColor, size: 30.0) : const SizedBox.shrink();
                }
              },
            );
          }

          if (state is InvoiceListingError) {
            return const Center(child: Text("Error loading invoices"));
          }

          return const SizedBox();
        },
      ),
    );
  }

  // ---- Invoice Card ----
  Widget _buildInvoiceCard(Invoices invoice) {
    return Container(
      decoration: BoxDecoration(
        color: ColorHelper.whiteColor,
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 2),
            blurRadius: 5,
            color: Colors.grey.shade200,
          )
        ],
        borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
      ),
      padding: const EdgeInsets.all(DimensHelper.dimens_16),
      child: Column(
        children: [
          // Top Row: Invoice ID + View Details
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: ColorHelper.goldColor,
                  borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                ),
                child: Text(
                  ' #${invoice.invoiceId?.substring(invoice.invoiceId!.length - 4)}',
                  style:
                      AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_14, fontWeight: FontWeight.w600, color: ColorHelper.whiteColor),
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.pushNamed(
                    RoutePath.invoiceViewDetail,
                    queryParameters: {'ticketId': invoice.ticketId ?? "", 'invoiceId': invoice.invoiceId ?? ""},
                  );
                },
                child: Row(
                  children: [
                    Text(
                      'View Invoice',
                      style: AppTextStyles()
                          .nunitoSansTextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.bold, color: ColorHelper.primaryColor),
                    ),
                    const Icon(Icons.chevron_right, color: ColorHelper.primaryColor),
                  ],
                ),
              ),
            ],
          ),
          vGap(2.0.h),
          const Divider(thickness: DimensHelper.dimens_2, color: ColorHelper.textFieldFillColor, height: 0.0),

          // Bottom Row: Amount + Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Amount
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  titleWidget(text: "Amount (\$)"),
                  subTitleWidget(subText: "\$${invoice.finalAmount ?? '0.00'}"),
                ],
              ),
              Container(width: 2, color: ColorHelper.textFieldFillColor, height: DimensHelper.dimens_40),
              // Status
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      titleWidget(text: "Status"),
                      subTitleWidget(
                        subText: invoiceStatusFromString(invoice.status).label,
                        textColor: invoiceStatusFromString(invoice.status).color,
                      ),
                    ],
                  ),
                  hGap(2.0.w),
                  customAssetImage(
                    imgName: AppImages.statusIcon,
                    height: DimensHelper.dimens_20,
                    bgColor: _getStatusColor(invoice.status),
                  ),
                ],
              ),
            ],
          ).paddingSymmetric(horizontal: DimensHelper.dimens_10),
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

  // Status color based on value
  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case "approved":
        return Colors.green;
      case "rejected":
        return Colors.red;
      case "pending":
      default:
        return ColorHelper.goldColor;
    }
  }
}
