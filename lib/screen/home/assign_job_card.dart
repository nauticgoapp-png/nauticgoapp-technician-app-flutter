import '../../utils/export_files.dart';

class AssignJobCard extends StatelessWidget {
  final String vessel;
  final String issueCategory;
  final String client;
  final String id;
  final String location;
  final VoidCallback cardClick;
  final VoidCallback onEdit;
  final VoidCallback fallBack;
  final VoidCallback onDelete;

  const AssignJobCard({
    super.key,
    required this.vessel,
    required this.issueCategory,
    required this.client,
    required this.id,
    required this.location,
    required this.cardClick,
    required this.onEdit,
    required this.fallBack,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: cardClick??(){},
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
        ),
        padding: const EdgeInsets.all(DimensHelper.dimens_16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    // color: ColorHelper.goldColor,
                    border: Border.all(color: ColorHelper.goldColor),
                    borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                  ),
                  child:  Text(id ?? '#NE-8421 – High',
                      style: AppTextStyles().nunitoSansTextStyle(
                          fontSize: FontHelper.size_14,
                          fontWeight: FontWeight.w600,
                          color: ColorHelper.goldColor)
                  ),
                ),
                GestureDetector(
                  onTap: fallBack ?? (){},
                      // () => context.pushNamed(RoutePath.ticketViewDetail),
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
            Container(
              margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_14),
              width: double.maxFinite,
              height: 1.4,
              color:  ColorHelper.grey200,
            ),
            vessel.isEmpty ? const SizedBox.shrink() :  Row(
              children: [
                _buildGridItem(
                  // icon: AppImages.vesselIcon,
                  label: 'Vessel',
                  value: vessel,
                ),
                hGap(4.0.w),
                _buildGridItem(
                  // icon: AppImages.yachtIcon,
                  label: 'Issue Category',
                  value: issueCategory,
                ),
              ],
            ),
            vessel.isEmpty ? const SizedBox.shrink() : vGap(DimensHelper.dimens_10),
            // const Divider(height: 0.0),
            vGap(DimensHelper.dimens_4),
            Row(
              children: [
                _buildGridItem(
                  // icon: AppImages.typeIcon,
                  label: 'Client',
                  value: client,
                ),
                hGap(4.0.w),
                _buildGridItem(
                  // icon: AppImages.typeIcon,
                  label: 'Location',
                  value: location,
                ),
              ],
            ),
          ],
        ),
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