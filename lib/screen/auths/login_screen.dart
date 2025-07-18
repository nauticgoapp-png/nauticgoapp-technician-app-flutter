import '../../utils/export_files.dart';
import '../../widget/text_fiels.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {


  @override
  void initState() {
    super.initState();
    emailFocusNode.addListener(() {if (mounted) {setState(() {});}});
    passwordFocusNode.addListener(() {if (mounted) {setState(() {});}});
  }



  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode passwordFocusNode = FocusNode();


  bool rememberMe = false;

  void toggleRememberMe() {
    setState(() {
      rememberMe = !rememberMe;
    });
  }



  final _formKey = GlobalKey<FormState>();



  @override
  void dispose() {
    if (mounted) {
      emailFocusNode.dispose();
      passwordFocusNode.dispose();
    }
    super.dispose();
  }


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

  _buildMain(){
    return Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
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

              Text(AppString.loginTitleSub,style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_16,
                  fontWeight: FontWeight.w400,
                  color: ColorHelper.primaryColor),),

              vGap(4.0.h),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(AppString.emailAddress,style: TextStyle(
                    fontSize: FontHelper.size_14,
                    color: ColorHelper.primaryColor)),
              ),



              vGap(2.0.h),

              EmailTextField(
                readOnly: false,
                controller: emailController,
                currentFocus: emailFocusNode,
                nextFocus:  passwordFocusNode,
              ),

              vGap(2.0.h),


              const Align(
                 alignment: Alignment.centerLeft,
                 child: Text(AppString.password,style: TextStyle(
                    fontSize: FontHelper.size_14,
                    color: ColorHelper.primaryColor)),
               ),

              vGap(2.0.h),

              PasswordTextField(controller: passwordController,
                  currentFocus: passwordFocusNode,
                  hintText: AppString.pleaseEnterPassword,
                  nextFocus: emailFocusNode),

              vGap(2.0.h),

              _buildRememberMe(),
              vGap(8.0.h),

              CommonButton(
                bgColor: ColorHelper.primaryColor,
                onPress: () => context.go(RoutePath.homePage),
                // => context.pushNamed(RoutePath.verificationEmailScreen),
                buttonText: AppString.logIn,
              ),
            ],
          ),
        )
    ).paddingAll(DimensHelper.dimens_30);
  }



/* -----remember me button-------- */

  _buildRememberMe(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: toggleRememberMe,
          child: Row(
            children: [
              hGap(6.0),
              Container(
                height: DimensHelper.dimens_20,
                width: DimensHelper.dimens_20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: rememberMe
                      ? ColorHelper.primaryColor
                      : Colors.transparent,
                  border: Border.all(
                    color: rememberMe
                        ? ColorHelper.primaryColor
                        : ColorHelper.greyColor,
                    width: 1.5,
                  ),
                ),
                child: rememberMe
                    ? const Icon(
                  Icons.check,
                  size: 14,
                  color: ColorHelper.whiteColor,
                )
                    : const SizedBox(),
              ),
              hGap(8.0),
              Text(
                  AppString.rememberMe,style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_14,
                  fontWeight: FontWeight.w600,
                  color: ColorHelper.greyColor)),
            ],
          ),
        ),
        GestureDetector(
          onTap: ()  => context.pushNamed(RoutePath.forgotScreen),
          child: Text(
              AppString.forgotPass,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_14,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor)),
        ),
      ],
    );
  }



}





