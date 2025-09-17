import 'package:technician/model/invoice_model/update_invoice_model.dart';
import 'package:technician/screen/ticket/new_invoice/invoice_summery_card_widget.dart';
import 'package:technician/utils/export_files.dart';

// class InvoiceSummeryScreen extends StatelessWidget {
//   final String? total;
//   final String? labour;
//   final String? part;
//   final String? vat;
//   final String? travel;
//   const InvoiceSummeryScreen({super.key, this.total, this.labour, this.part, this.vat, this.travel});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size(0.0, 5.0.h),
//         child: buildAppBar(
//           context: context,
//           title: AppString.invoiceSummary,
//           style: AppTextStyles().nunitoSansTextStyle(
//             fontSize: FontHelper.size_18,
//             fontWeight: FontWeight.w700,
//             color: ColorHelper.goldColor,
//           ),
//         ),
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: CommonButton(onPress: () => context.pushNamed(RoutePath.navigateToLocationScreen),
//       bgColor: ColorHelper.primaryColor,
//         toolTipMessage: AppString.awaitingClientApproval,
//       buttonText: AppString.awaitingClientApproval.toUpperCase(),
//       ).paddingAll(DimensHelper.dimens_30),
//       body: _buildMainBody(
//           total:total,
//           labour:labour,
//           part:part,
//           vat:vat,
//           travel:travel,
//       ),
//     );
//   }
//
//
//   //------build main body -----
//
// _buildMainBody({String? total,labour, part, vat, travel}){
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           AppString.invoiceSummarySub,
//           style: AppTextStyles().nunitoSansTextStyle(
//             fontSize: FontHelper.size_16,
//             fontWeight: FontWeight.w400,
//             color: ColorHelper.primaryColor,
//           ),
//         ),
//         vGap(2.0.h),
//
//         InvoiceSummeryCard(
//             labelText1: "Labor",
//             labelText2: "Parts",
//             vessel: labour??'',
//             id: "#NE-8421 – High",
//             issueCategory: "Engine Failure",
//             client: "Andreas Nikolaou",
//             location: "37.21° N, 23.63° E",
//             amount: "200",
//             onEdit: () => print("Edit tapped"),
//             onDelete: () => print("Delete tapped")
//         ),
//
//
//       ],
//     ).paddingAll(DimensHelper.dimens_30);
// }
//
// }

class InvoiceSummeryScreen extends StatelessWidget {
  final String? total;
  final String? labour;
  final String? part;
  final String? vat;
  final String? travel;

  const InvoiceSummeryScreen({
    super.key,
    this.total,
    this.labour,
    this.part,
    this.vat,
    this.travel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: buildAppBar(
          context: context,
          title: AppString.invoiceSummary,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: CommonButton(
        onPress: () {},
        // => context.pushNamed(RoutePath.navigateToLocationScreen),
        bgColor: ColorHelper.primaryColor,
        toolTipMessage: AppString.awaitingClientApproval,
        buttonText: AppString.awaitingClientApproval.toUpperCase(),
      ).paddingAll(DimensHelper.dimens_30),
      body: _buildMainBody(),
    );
  }

  Widget _buildMainBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppString.invoiceSummarySub,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w400,
            color: ColorHelper.primaryColor,
          ),
        ),
        vGap(20),
        InvoiceSummeryCard(
          labelText1: "Labor",
          labelText2: "Parts",
          labelText3: "Travel",
          labelText4: "VAT(24%)",
          vessel: labour ?? 'N/A',
          id: "Invoice #: INV-000",
          issueCategory: part ?? '',
          client: travel ??'',
          location: vat??'',
          amount: total ?? '0',
          onEdit: () => print("Edit tapped"),
          onDelete: () => print("Delete tapped"),
        ),
      ],
    ).paddingAll(DimensHelper.dimens_30);
  }
}
