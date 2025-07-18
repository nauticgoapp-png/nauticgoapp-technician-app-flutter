import 'package:technician/cubits/setting_cubit/change_password/change_password_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/text_fiels.dart';


class ChangePassword extends StatelessWidget {
  const ChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(0.0, 5.0.h),
            child: buildAppBar(context: context,
              title: AppString.changePassword,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor),
            )),
        bottomNavigationBar: CommonButton(
          onPress: (){},
          bgColor: ColorHelper.primaryColor,
          buttonText: AppString.updatePassword,
          toolTipMessage: AppString.updatePassword,
          buttonMargin: const EdgeInsets.all(DimensHelper.dimens_30),
        ),
        body: _buildMainBody()
    );
  }

  //------main - body --------
  _buildMainBody() {
    return BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
      builder: (context, state) {
        ChangePasswordCubit cubit = context.read<ChangePasswordCubit>();
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppString.securePasswordText,
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor),
              ),
              vGap(2.0.h),


              //-----old password----

              const Text(AppString.password, style: TextStyle(
                  fontSize: FontHelper.size_14,
                  color: ColorHelper.primaryColor)),

              vGap(2.0.h),

              PasswordTextField(controller: cubit.oldPasswordController,
                  currentFocus: cubit.oldFocusNode,
                  hintText: AppString.pleaseEnterPassword,
                  nextFocus: cubit.newFocusNode),

              vGap(2.0.h),

              // ----new password -----


              vGap(2.0.h),

              const Text(AppString.newPassword, style: TextStyle(
                  fontSize: FontHelper.size_14,
                  color: ColorHelper.primaryColor)),

              vGap(2.0.h),

              PasswordTextField(controller: cubit.newPasswordController,
                  currentFocus: cubit.newFocusNode,
                  hintText: AppString.newPassword,
                  nextFocus: cubit.confirmFocusNode),

              vGap(2.0.h),


              //-----confirm password------



              vGap(2.0.h),

              const Text(AppString.confirmNewPassword, style: TextStyle(
                  fontSize: FontHelper.size_14,
                  color: ColorHelper.primaryColor)),

              vGap(2.0.h),

              PasswordTextField(controller: cubit.confirmPasswordController,
                  currentFocus: cubit.confirmFocusNode,
                  hintText: AppString.confirmNewPassword,
                  nextFocus: cubit.oldFocusNode),

              vGap(2.0.h),



            ],
          ).paddingAll(DimensHelper.dimens_30),
        );
      },
    );
  }

}


