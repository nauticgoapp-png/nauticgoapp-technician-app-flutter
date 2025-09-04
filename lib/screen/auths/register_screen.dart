import 'package:technician/utils/export_files.dart';
import '../../widget/text_fiels.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {


  @override
  void initState() {
    super.initState();
    // codeFocusNode.addListener(() {if (mounted) {setState(() {});}});
  }



  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passWordController = TextEditingController();
  final TextEditingController confirmPassWordController = TextEditingController();
  final TextEditingController codeController = TextEditingController();
  final FocusNode nameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passWordFocusNode = FocusNode();
  final FocusNode confirmPassWordFocusNode = FocusNode();
  final FocusNode codeFocusNode = FocusNode();




  final _formKey = GlobalKey<FormState>();


  @override
  void dispose() {

    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // floatingActionButton:  _buildSpanText(),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: SafeArea(
        child: _buildMain(),
      ),
    );
  }

  //------build_main_screen--------

  _buildMain(){
    return Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          children: [

            const Align(
                alignment: Alignment.topLeft,
                child: BackButtonWidget()),

            vGap(4.0.h),

            Text('AppString.joinNauticGO', style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_18,
                fontWeight: FontWeight.w700,
                color: ColorHelper.goldColor),),

            Text('AppString.joinNauticGOSub', style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor),),

            vGap(4.0.h),

            const Text(AppString.fullName,style: TextStyle(
                fontSize: FontHelper.size_14,
                color: ColorHelper.primaryColor)),

            vGap(2.0.h),

            CommonTextField(
              readOnly: false,
              controller: nameController,
              currentFocus: nameFocusNode,
              nextFocus:  emailFocusNode,
              hintText: AppString.enterFullName,
            ),



            vGap(2.0.h),

            const Text(AppString.emailAddress,style: TextStyle(
                fontSize: FontHelper.size_14,
                color: ColorHelper.primaryColor)),

            vGap(2.0.h),

            EmailTextField(
              readOnly: false,
              controller: emailController,
              currentFocus: emailFocusNode,
              nextFocus:  codeFocusNode,
            ),

            vGap(2.0.h),

            const Text(AppString.password,style: TextStyle(
                fontSize: FontHelper.size_14,
                color: ColorHelper.primaryColor)),

            vGap(2.0.h),

            PasswordTextField(controller: passWordController,
                currentFocus: passWordFocusNode,
                hintText: AppString.pleaseEnterPassword,
                nextFocus: confirmPassWordFocusNode),


            vGap(2.0.h),

            const Text(AppString.confirmPassword,style: TextStyle(
                fontSize: FontHelper.size_14,
                color: ColorHelper.primaryColor)),

            vGap(2.0.h),

            PasswordTextField(controller: confirmPassWordController,
                currentFocus: confirmPassWordFocusNode,
                hintText: AppString.pleaseEnterPassword,
                nextFocus: nameFocusNode),

            vGap(2.0.h),

            buildSpanText(context: context,
                onTap: (){},
                title: "Note:", sub: ' A verification email will be sent'),

            vGap(4.0.h),

            CommonButton(
              bgColor: ColorHelper.primaryColor,
              onPress: () {},
              // => context.pushNamed(RoutePath.personalInfoScreen),
              buttonText: AppString.register,
            ),
            vGap(8.0.h),
            Align(
              child: buildSpanText(context: context,onTap: (){}),
            ),

          ],
        )
    ).paddingOnly(left:  DimensHelper.dimens_30,right:  DimensHelper.dimens_30,
        top: DimensHelper.dimens_30);
  }



}
//-------span widget-------

buildSpanText({BuildContext? context,  String? title, sub, titleStyle, subStyle, onTap}){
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




