import 'package:technician/logic/cubits/auth_cubit/forgot_password/forgot_password_cubit.dart';
import '../../../utils/export_files.dart';
import '../../../widget/text_fiels.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {


  @override
  void initState() {
    super.initState();
    emailFocusNode.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }


  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();


  final _formKey = GlobalKey<FormState>();


  @override
  void dispose() {
    if (mounted) {
      emailFocusNode.dispose();
    }
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _buildMain(),
      ),
      // bottomNavigationBar: updateButton(),
    );
  }

  //------build_main_screen--------

  _buildMain() {
    return Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const BackButtonWidget(),

            vGap(4.0.h),

            Text('Recover Access', style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_18,
                fontWeight: FontWeight.w700,
                color: ColorHelper.goldColor),),

            Text('Enter email to reset your password', style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor),),

            vGap(4.0.h),

            const Text(AppString.emailAddress, style: TextStyle(
                fontSize: FontHelper.size_14,
                color: ColorHelper.primaryColor)),


            vGap(2.0.h),

            EmailTextField(
              readOnly: false,
              controller: emailController,
              currentFocus: emailFocusNode,
              nextFocus: emailFocusNode,
            ),


            vGap(8.0.h),

            BlocProvider(
              create: (context) => ForgotPasswordCubit(),
              child: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                builder: (context, state) {
                  return CommonButton(
                    bgColor: ColorHelper.primaryColor,
                    onPress: () {
                      if (_formKey.currentState!.validate()) {
                        context.read<ForgotPasswordCubit>().forgotPassword(emailController.text.toString()??'', context);
                      }else{}
                      },
                      child: state is ForgotPasswordLoading ? fixSizeLoader() :
                      Text(AppString.sendOtp.toUpperCase(),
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
    ).paddingAll(DimensHelper.dimens_30);
  }

}





