import 'package:technician/utils/export_files.dart';

class HomePlanCard extends StatelessWidget {
  const HomePlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorHelper.primaryColor,
        // border: Border.all(color: ColorHelper.goldColor),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppString.upgradePremium,
                  style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_15,
                      fontWeight: FontWeight.w500,
                      color: ColorHelper.whiteColor),
                ),
                Text(
                  AppString.viewPlans,
                  style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_14,
                      fontWeight: FontWeight.w400,
                      color: ColorHelper.whiteColor),
                ),
              ],
            ),
          ),
         hGap(2.0.w),
         BackButtonWidget(onPress: (){}, icon: Icons.arrow_forward),
        ],
      ),
    );
  }


}