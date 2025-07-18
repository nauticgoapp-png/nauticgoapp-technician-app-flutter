import '../../../utils/export_files.dart';

class InvoiceSummeryCard extends StatelessWidget {
  final labelText1;
  final  labelText2;
  final  labelText3;
  final  labelText4;
  final String vessel;
  final String amount;
  final String issueCategory;
  final String client;
  final String id;
  final String location;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const InvoiceSummeryCard({
    super.key,
     this.labelText1,
     this.labelText2,
     this.labelText3,
     this.labelText4,
    required this.vessel,
    required this.amount,
    required this.issueCategory,
    required this.client,
    required this.id,
    required this.location,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // border: Border.all(color: Colors.grey.shade300),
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
          Text(id ?? '',
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_16,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor)
          ),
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
                label: labelText1??  'Vessel',
                value: vessel,
              ),
              hGap(4.0.w),
              _buildGridItem(
                // icon: AppImages.yachtIcon,
                label: labelText2 ?? 'Issue Category',
                value: issueCategory,
              ),
            ],
          ),
          vGap(DimensHelper.dimens_10),
          Row(
            children: [
              _buildGridItem(
                // icon: AppImages.typeIcon,
                label: labelText3 ?? 'Client',
                value: client,
              ),
              hGap(4.0.w),
              _buildGridItem(
                // icon: AppImages.typeIcon,
                label: labelText4 ?? 'Location',
                value: location,
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_14),
            width: double.maxFinite,
            height: 1.4,
            color:  ColorHelper.grey200,
          ),
          Row(
            children: [
              Text(
                'Total -',
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.bold,
                    color: ColorHelper.primaryColor),
              ),

              Text(
                " \$$amount",
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.bold,
                    color: ColorHelper.goldColor),
              ),
            ]),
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

}