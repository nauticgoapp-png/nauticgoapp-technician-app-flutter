import 'package:technician/utils/export_files.dart';

class RequestSentSheet extends StatelessWidget {
  const RequestSentSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppString.requestSent, style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_18,
                fontWeight: FontWeight.bold,
                color: ColorHelper.goldColor)),

            vGap(3.0.h),
            customAssetImage(imgName: AppImages.subSuccessIcon, height: DimensHelper.dimens_100),
            vGap(3.0.h),
            Text(AppString.backToYou, style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w500,
                color: ColorHelper.primaryColor)),
            vGap(1.0.h),

            Text(AppString.backToYouSub,
                textAlign: TextAlign.center,
                style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.greyColor)),

            vGap(4.0.h),

            CommonButton(
              bgColor: ColorHelper.primaryColor,
              onPress: () {},
              buttonText: AppString.backToSetting,
            ),


            vGap(2.0.h)
          ],
        ),
      ),
    );
  }
}
