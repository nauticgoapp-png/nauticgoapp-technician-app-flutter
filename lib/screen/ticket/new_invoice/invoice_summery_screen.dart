import 'package:technician/screen/ticket/new_invoice/invoice_summery_card_widget.dart';
import 'package:technician/utils/export_files.dart';

class InvoiceSummeryScreen extends StatelessWidget {
  const InvoiceSummeryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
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
      floatingActionButton: CommonButton(onPress: () => context.pushNamed(RoutePath.navigateToLocationScreen),
      bgColor: ColorHelper.primaryColor,
        toolTipMessage: AppString.awaitingClientApproval,
      buttonText: AppString.awaitingClientApproval.toUpperCase(),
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
          AppString.invoiceSummarySub,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w400,
            color: ColorHelper.primaryColor,
          ),
        ),
        vGap(2.0.h),

        InvoiceSummeryCard(
            vessel: "Bavaria Cruiser 44",
            id: "#NE-8421 – High",
            issueCategory: "Engine Failure",
            client: "Andreas Nikolaou",
            location: "37.21° N, 23.63° E",
            amount: "200",
            onEdit: () => print("Edit tapped"),
            onDelete: () => print("Delete tapped")
        ),


      ],
    ).paddingAll(DimensHelper.dimens_30);
}

}
