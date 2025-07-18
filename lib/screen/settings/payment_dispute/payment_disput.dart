import 'package:technician/utils/export_files.dart';

class PaymentDisputeScreen extends StatelessWidget {
  const PaymentDisputeScreen({super.key});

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

      body: _buildMainBody(context),
    );
  }

  //------build main body -----

  _buildMainBody(BuildContext context){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppString.paymentDisputeSub,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w400,
            color: ColorHelper.primaryColor,
          ),
        ),
        vGap(2.0.h),

        GestureDetector(
          onTap: () => context.pushNamed(RoutePath.disputeDetailScreen),
          child: paymentDisputeCard(
            labelText1: "Vessel Name",
            labelText2: "Amount",
            labelText3: "Sent Date",
            labelText4: "Status",
              labelValue1: "Aegean Pearl",
              labelValue2: "\$305.00",
              labelValue3: "5 July 2025",
              labelValue4: "Disputed",
              id: "Invoice #: INV-8421",
          ),
        ),
      ],
    ).paddingAll(DimensHelper.dimens_30);
  }

}




Widget paymentDisputeCard ({bool noView = false,bool noId = false, id,labelText1,labelText2,labelText3,labelText4,labelText5,labelText6, labelValue1,
  labelValue2,
  labelValue3,
  labelValue4, labelValue5, labelValue6}){
  return Container(
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
        color: ColorHelper.whiteColor,
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 4,
            color: Colors.grey.shade300,
          )
        ]
    ),
    padding: const EdgeInsets.all(DimensHelper.dimens_16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        noId ? const SizedBox.shrink() :
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(id ?? '#NE-8421 – High',
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.w700,
                    color: ColorHelper.goldColor)
            ),
            noView ? const SizedBox.shrink() :  GestureDetector(
              onTap: () {},
              child: Row(
                children:  [
                  Text(
                    'View',
                    style: AppTextStyles().nunitoSansTextStyle(
                        fontSize: FontHelper.size_16,
                        fontWeight: FontWeight.bold,
                        color: ColorHelper.primaryColor),
                  ),
                  const Icon(Icons.chevron_right,color: ColorHelper.primaryColor),
                ],
              ),
            ),
          ],
        ),
        noId ? const SizedBox.shrink() :
        Container(
          margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_14),
          width: double.maxFinite,
          height: 1.4,
          color:  ColorHelper.grey200,
        ),
        Row(
          children: [
            _buildGridItem(
              // icon: AppImages.vesselIcon,
              label: labelText1??  '',
              value: labelValue1 ??'',
            ),
            hGap(4.0.w),
            _buildGridItem(
              // icon: AppImages.yachtIcon,
              label: labelText2 ?? '',
              value: labelValue2 ??'',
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
                // icon: AppImages.typeIcon,
                label: labelText4 ?? '',
                value: labelValue4 ?? '',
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

Widget _buildGridItem({required String label, required String value}) {
  return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_12,
            fontWeight: FontWeight.w600,
            color: ColorHelper.greyTitleText)
        ),
        const SizedBox(height: 4),
        Text(value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style:AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w600,
                color: ColorHelper.primaryColor)),
        // const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    ),
  );
}


