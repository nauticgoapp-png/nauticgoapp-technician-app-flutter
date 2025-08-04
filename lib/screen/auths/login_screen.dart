import 'package:technician/common%20/scaffold_toster.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/cubits/auth_cubit/login/login_cubit.dart';
import 'package:technician/main.dart';
import 'package:technician/utils/toast_message.dart';
import '../../utils/export_files.dart';
import '../../widget/text_fiels.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {


  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode passwordFocusNode = FocusNode();

  final formKey = GlobalKey<FormState>();


  // @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: _buildMain(),
      ),
      // bottomNavigationBar: updateButton(),
    );
  }

  //------build_main_screen--------
  _buildMain() {
    // return BlocBuilder<LoginCubit, LoginState>(
    //   builder: (context, state) {
    //     LoginCubit cubit = context.read<LoginCubit>();
        return Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const Align(
                      alignment: Alignment.topLeft,
                      child: BackButtonWidget()),

                  vGap(2.0.h),
                  customAssetImage(
                      imgName: AppImages.appLogo,
                      height: 8.0.h
                  ),
                  vGap(2.0.h),

                  Text(AppString.loginTitle,
                    style: AppTextStyles().nunitoSansTextStyle(
                        fontSize: FontHelper.size_18,
                        fontWeight: FontWeight.w700,
                        color: ColorHelper.goldColor),),

                  Text(AppString.loginTitleSub, style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_16,
                      fontWeight: FontWeight.w400,
                      color: ColorHelper.primaryColor),),

                  vGap(4.0.h),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(AppString.emailAddress,
                        style: TextStyle(
                            fontSize: FontHelper.size_14,
                            color: ColorHelper.primaryColor)),
                  ),


                  vGap(2.0.h),

                  EmailTextField(
                    readOnly: false,
                    controller: emailController,
                    currentFocus: emailFocusNode,
                    nextFocus: passwordFocusNode,
                  ),

                  vGap(2.0.h),


                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(AppString.password, style: TextStyle(
                        fontSize: FontHelper.size_14,
                        color: ColorHelper.primaryColor)),
                  ),

                  vGap(2.0.h),

                  PasswordTextField(controller:passwordController,
                      currentFocus: passwordFocusNode,
                      nextFocus: emailFocusNode,
                      hintText: AppString.pleaseEnterPassword
                  ),

                  vGap(2.0.h),

                  _buildRememberMe(),

                  vGap(8.0.h),

                  _loginButton()

                ],
              ),
            )
        )
    //     ;
    //   },
    // )
        .paddingAll(DimensHelper.dimens_30);
  }




  //-------login handler -------
  _loginButton() {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocBuilder<LoginCubit, LoginState>(
        builder: (context, state) {
          if (state is LoginLoaded) {
            // toastMessage(state.resData.message??'');
            // context.go(RoutePath.homePage);
          }
          return CommonButton(
              bgColor: ColorHelper.primaryColor,
              onPress: () {
                setState(() {});
                if (formKey.currentState!.validate()) {
                  context.read<LoginCubit>().loginApi(context: context,
                      email: emailController.text,
                      pass: passwordController.text
                  );
                }else{}
              },
              child:
              state is LoginLoading ? fixSizeLoader() :
              Text(AppString.logIn,
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.w700,
                    color: ColorHelper.whiteColor),
              ));
        },
      ),
    );
  }

/* -----remember me button-------- */
  _buildRememberMe() {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        LoginCubit cubit = context.read<LoginCubit>();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: cubit.toggleRememberMe,
              child: Row(
                children: [
                  hGap(6.0),
                  Container(
                    height: DimensHelper.dimens_20,
                    width: DimensHelper.dimens_20,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: cubit.rememberMe
                          ? ColorHelper.primaryColor
                          : Colors.transparent,
                      border: Border.all(
                        color: cubit.rememberMe
                            ? ColorHelper.primaryColor
                            : ColorHelper.greyColor,
                        width: 1.5,
                      ),
                    ),
                    child: cubit.rememberMe
                        ? const Icon(
                      Icons.check,
                      size: 14,
                      color: ColorHelper.whiteColor,
                    )
                        : const SizedBox(),
                  ),
                  hGap(8.0),
                  Text(
                      AppString.rememberMe, style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_14,
                      fontWeight: FontWeight.w600,
                      color: ColorHelper.greyColor)),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => context.pushNamed(RoutePath.forgotScreen),
              child: Text(
                  AppString.forgotPass,
                  style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_14,
                      fontWeight: FontWeight.w700,
                      color: ColorHelper.goldColor)),
            ),
          ],
        );
      },
    );
  }
}





