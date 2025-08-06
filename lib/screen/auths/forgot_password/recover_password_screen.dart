import 'package:technician/logic/cubits/auth_cubit/reset_password/reset_password_cubit.dart';
import 'package:technician/utils/toast_message.dart';
import '../../../utils/export_files.dart';
import '../../../widget/text_fiels.dart';

class RecoverPasswordScreen extends StatefulWidget {
  final String? email;
  const RecoverPasswordScreen({super.key, this.email});

  @override
  State<RecoverPasswordScreen> createState() => _RecoverPasswordScreenState();
}

class _RecoverPasswordScreenState extends State<RecoverPasswordScreen> {


  late final TextEditingController emailController;
  final TextEditingController passWordController = TextEditingController();
  final TextEditingController confirmPassWordController = TextEditingController();
  final TextEditingController codeController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passWordFocusNode = FocusNode();
  final FocusNode confirmPassWordFocusNode = FocusNode();
  final FocusNode codeFocusNode = FocusNode();

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    emailController = TextEditingController(text: widget.email??'');
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _buildMain(),
      ),
    );
  }

  //------build_main_screen--------

  _buildMain() {
    return Form(
        key: _formKey,
        child: ListView(
          children: [

            const Align(
                alignment: Alignment.topLeft,
                child: BackButtonWidget()),

            vGap(4.0.h),

            Text(AppString.setNewPassword, style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_18,
                fontWeight: FontWeight.w700,
                color: ColorHelper.goldColor),),

            Text(AppString.setNewPasswordSub, style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor),),

            vGap(4.0.h),


            const Text(AppString.newPassword, style: TextStyle(
                fontSize: FontHelper.size_14,
                color: ColorHelper.primaryColor)),

            vGap(2.0.h),

            PasswordTextField(controller: passWordController,
                currentFocus: passWordFocusNode,
                hintText: AppString.enterNewPassword,
                nextFocus: confirmPassWordFocusNode),


            vGap(2.0.h),

            const Text(AppString.confirmPassword, style: TextStyle(
                fontSize: FontHelper.size_14,
                color: ColorHelper.primaryColor)),

            vGap(2.0.h),

            PasswordTextField(controller: confirmPassWordController,
                currentFocus: confirmPassWordFocusNode,
                hintText: AppString.enterConfirmNewPassword,
                nextFocus: emailFocusNode),

            // vGap(2.0.h),
            //
            // buildSpanText(context: context,
            //     onTap: () {},
            //     title: "Note:", sub: ' A verification email will be sent'),

            vGap(4.0.h),


            BlocProvider(
              create: (context) => ResetPasswordCubit(),
              child: BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
                builder: (context, state) {
                  return CommonButton(
                    bgColor: ColorHelper.primaryColor,
                    onPress: () {
                      if (passWordController.text.toString() != confirmPassWordController.text.toString()) {
                        setState(() => toastMessage("please check password is not match"));
                      }
                      else {
                        if (_formKey.currentState!.validate()) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            context.read<ResetPasswordCubit>().resetPasswordApiCall(
                                password:  passWordController.text.toString(),
                                confirmPassword:  confirmPassWordController.text.toString(),
                                context: context
                            );
                          });
                        }
                      }
                    },
                    child:
                    state is ResetPasswordLoading ? fixSizeLoader() :
                    Text(AppString.updatedPassword.toUpperCase(),
                      style: AppTextStyles().nunitoSansTextStyle(
                          fontSize: FontHelper.size_16,
                          fontWeight: FontWeight.w700,
                          color: ColorHelper.whiteColor),
                    )
                  );
                },
              ),
            ),

          ],
        )
    ).paddingOnly(left: DimensHelper.dimens_30, right: DimensHelper.dimens_30,
        top: DimensHelper.dimens_30);
  }


}
//-------span widget-------

buildSpanText({BuildContext? context, String? title, sub, titleStyle, subStyle, onTap}) {
  return GestureDetector(
    onTap: onTap ?? () => context?.pop(),
    child: Text.rich(
        TextSpan(
            text: title ?? AppString.alreadyHaveAccount,
            style: titleStyle ?? AppTextStyles().nunitoSansTextStyle(
              fontSize: DimensHelper.dimens_16,
              fontWeight: FontWeight.w700,
              color: ColorHelper.primaryColor,
            ),
            children: [
              TextSpan(
                text: sub ?? AppString.signIn,
                style: subStyle ?? AppTextStyles().nunitoSansTextStyle(
                  fontSize: DimensHelper.dimens_16,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor,
                ),
              )
            ]
        )
    ),
  );
}




