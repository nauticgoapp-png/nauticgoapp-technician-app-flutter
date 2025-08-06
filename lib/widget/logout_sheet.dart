import "package:technician/logic/cubits/auth_cubit/log_out/logout_cubit.dart";
import "package:technician/logic/cubits/auth_cubit/log_out/logout_state.dart";
import "package:technician/utils/export_files.dart";

class LogoutSheet extends StatelessWidget {
  const LogoutSheet({super.key});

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
            Text(AppString.logout, style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_18,
                fontWeight: FontWeight.bold,
                color: ColorHelper.goldColor)),
            vGap(1.0.h),

            customAssetImage(imgName: AppImages.logOutLogoIcon, height: DimensHelper.dimens_80).paddingSymmetric(vertical: 3.0.h),

            Text(
              AppString.logoutSub,
              textAlign: TextAlign.center,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_16,
                  fontWeight: FontWeight.w400,
                  color: ColorHelper.primaryColor),
            ).paddingSymmetric(vertical: DimensHelper.dimens_20, horizontal: DimensHelper.dimens_20),


            Row(children: [
              Expanded(
                child: BlocProvider(
                  create: (context) => LogoutCubit(),
                  child: BlocBuilder<LogoutCubit, LogoutState>(
                    builder: (context, state) {
                      return CommonButton(
                        bgColor: ColorHelper.whiteColor,
                        borderColor: ColorHelper.goldColor,
                        borderWidth: 1.0,
                        onPress: () {
                          if(state is LogoutLoading){}
                          else{context.read<LogoutCubit>().logoutApiCalling();}
                        },
                        child: state is LogoutLoading ? fixSizeLoader(color: ColorHelper.primaryColor)  :
                        Text(AppString.yes,
                          style: AppTextStyles().nunitoSansTextStyle(
                              fontSize: FontHelper.size_18,
                              fontWeight: FontWeight.bold,
                              color: ColorHelper.goldColor),
                        ),
                      );
                    },
                  ),
                ),
              ),

              hGap(4.0.w),
              Expanded(
                child: CommonButton(
                  bgColor: ColorHelper.primaryColor,
                  onPress: () => context.pop(),
                  buttonText: AppString.cancel,
                ),
              ),
            ],),

            vGap(2.0.h)
          ],
        ),
      ),
    );
  }
}
