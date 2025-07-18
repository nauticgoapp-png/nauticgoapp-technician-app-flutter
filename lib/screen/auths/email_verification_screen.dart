import '../../utils/export_files.dart';
import '../../widget/text_fiels.dart';

class VerificationEmailScreen extends StatefulWidget {
  const VerificationEmailScreen({super.key});

  @override
  State<VerificationEmailScreen> createState() => _VerificationEmailScreenState();
}

class _VerificationEmailScreenState extends State<VerificationEmailScreen> {


  @override
  void initState() {
    super.initState();
    codeFocusNode.addListener(() {if (mounted) {setState(() {});}});
  }



  final TextEditingController codeController = TextEditingController();
  final FocusNode codeFocusNode = FocusNode();




  final _formKey = GlobalKey<FormState>();



  @override
  void dispose() {
    if (mounted) {
      codeFocusNode.dispose();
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

  _buildMain(){
    return Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const BackButtonWidget(),

            vGap(4.0.h),

            Text(AppString.verifyEmail,style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_18,
                fontWeight: FontWeight.w700,
                color: ColorHelper.goldColor),),

            Text('${AppString.verifyEmailSub} sophia@nauticmail.com',style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor),),

            vGap(4.0.h),

             Text(AppString.code,style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_14,
                color: ColorHelper.primaryColor)),



            vGap(2.0.h),

            CommonTextField(
              readOnly: false,
              controller: codeController,
              currentFocus: codeFocusNode,
              nextFocus:  codeFocusNode,
              hintText: AppString.enterCode,
            ),


            vGap(8.0.h),

            CommonButton(
              bgColor: ColorHelper.primaryColor,
              onPress: (){},
              buttonText: AppString.confirm,
            ),
          ],
        )
    ).paddingAll(DimensHelper.dimens_30);
  }

}





