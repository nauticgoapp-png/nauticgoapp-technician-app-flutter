import 'package:technician/logic/cubits/setting_cubit/change_password_cubit/change_password_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/utils/toast_message.dart';
import 'package:technician/widget/text_fiels.dart';


class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  FocusNode oldFocusNode = FocusNode();
  FocusNode newFocusNode = FocusNode();
  FocusNode confirmFocusNode = FocusNode();

  final _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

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
        bottomNavigationBar: submitButton(_formKey),
        body: _buildMainBody(_formKey)
    );
  }

  //------main - body --------
  _buildMainBody(GlobalKey<FormState> formKey) {
    return SingleChildScrollView(
          child: Form(
            key: formKey,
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

                PasswordTextField(controller: oldPasswordController,
                  currentFocus: oldFocusNode,
                  hintText: AppString.pleaseEnterPassword,
                  nextFocus: newFocusNode,

                ),

                vGap(2.0.h),

                // ----new password -----


                vGap(2.0.h),

                const Text(AppString.newPassword, style: TextStyle(
                    fontSize: FontHelper.size_14,
                    color: ColorHelper.primaryColor)),

                vGap(2.0.h),

                PasswordTextField(controller: newPasswordController,
                    currentFocus: newFocusNode,
                    hintText: AppString.newPassword,
                    nextFocus: confirmFocusNode),

                vGap(2.0.h),


                //-----confirm password------


                vGap(2.0.h),

                const Text(AppString.confirmNewPassword, style: TextStyle(
                    fontSize: FontHelper.size_14,
                    color: ColorHelper.primaryColor)),

                vGap(2.0.h),

                PasswordTextField(controller: confirmPasswordController,
                    currentFocus: confirmFocusNode,
                    hintText: AppString.confirmNewPassword,
                    nextFocus: oldFocusNode),

                vGap(2.0.h),


              ],
            ).paddingAll(DimensHelper.dimens_30),
          ),
        );
  }

  //-------- submit button handler ----
 submitButton(GlobalKey<FormState> formKey){
    return BlocProvider(
      create: (context) => ChangePasswordCubit(),
      child: BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
        builder: (context, state) {
          return CommonButton(
            onPress: () {
              if (formKey.currentState!.validate()) {
                if(newPasswordController.text == confirmPasswordController.text) {
                  context.read<ChangePasswordCubit>().changePasswordApiCall(
                      context: context,
                      oldPasswordController: oldPasswordController,
                      newPasswordController: newPasswordController);
                }
                else{toastMessage(AppString.passwordNotMatch);}
              }
            },
            bgColor: ColorHelper.primaryColor,
            toolTipMessage: AppString.updatePassword,
            buttonMargin: const EdgeInsets.all(DimensHelper.dimens_30),
              child: state is ChangePasswordWaiting ? fixSizeLoader() :
              Text(AppString.updatePassword,
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.w700,
                    color: ColorHelper.whiteColor),
              )
          );
        },
      ),
    );
 }
}


