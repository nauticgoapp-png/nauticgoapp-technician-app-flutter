import 'package:technician/utils/export_files.dart';

class ChangePasswordSuccessSheet extends StatelessWidget {
  const ChangePasswordSuccessSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.all(DimensHelper.dimens_30),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            customAssetImage(imgName: AppImages.subSuccessIcon, height: DimensHelper.dimens_100),
            vGap(3.0.h),
            Text(AppString.passwordChange, style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w500,
                color: ColorHelper.primaryColor)),
            vGap(1.0.h),

            Text(AppString.passwordChangeSub,
                textAlign: TextAlign.center,
                style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.greyColor)),
            vGap(4.0.h),
            // OutlinedButton(
            //   onPressed: () => context.pop(),
            //   style: OutlinedButton.styleFrom(
            //     foregroundColor: Colors.brown.shade400,
            //     side: BorderSide(color: Colors.brown.shade300),
            //     minimumSize: const Size(double.infinity, 48),
            //   ),
            //   child: const Text(""),
            // ),


           vGap(2.0.h),


            CommonButton(
              bgColor: ColorHelper.primaryColor,
              onPress: () => context.go(RoutePath.loginScreen),
              buttonText: AppString.viewPlanDetail,
              child:  Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.arrow_back_ios_new_rounded,color: ColorHelper.whiteColor),
                  Text(AppString.backToLogin,
                    style: AppTextStyles().nunitoSansTextStyle(
                        fontSize: FontHelper.size_18,
                        fontWeight: FontWeight.bold,
                        color: ColorHelper.whiteColor),
                  ),
                  const Icon(Icons.arrow_back_ios_new_rounded,color: Colors.transparent),
                ],
              ).paddingSymmetric(horizontal: DimensHelper.dimens_10),
            ),


            vGap(2.0.h)
          ],
        ),
      ),
    );
  }
}
