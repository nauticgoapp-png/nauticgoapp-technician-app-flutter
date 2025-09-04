import 'dart:async';
import 'package:flutter/services.dart';
import 'package:technician/logic/cubits/auth_cubit/resend_otp/resend_otp_cubit.dart';
import 'package:technician/logic/cubits/auth_cubit/verify_otp/verify_otp_cubit.dart';
import 'package:technician/utils/toast_message.dart';
import '../../utils/export_files.dart';
import '../../widget/text_fiels.dart';

class VerificationEmailScreen extends StatefulWidget {
  final String? email;
  final String? type;
  const VerificationEmailScreen({super.key, this.email, this.type});

  @override
  State<VerificationEmailScreen> createState() => _VerificationEmailScreenState();
}

class _VerificationEmailScreenState extends State<VerificationEmailScreen> {


  @override
  void initState() {
    super.initState();
    startTimer();
    // codeFocusNode.addListener(() {if (mounted) {setState(() {});}});
  }


  final StreamController<int> _controller = StreamController<int>.broadcast();

  final TextEditingController codeController = TextEditingController();
  final FocusNode codeFocusNode = FocusNode();


  final _formKey = GlobalKey<FormState>();
  Timer? _timer;
  int _secondsLeft = 60;


  @override
  void dispose() {
    if (mounted) {
      _timer?.cancel();
      _controller.close();
      codeFocusNode.dispose();
    }
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _buildMain(
        ),
      ),
      // bottomNavigationBar: updateButton(),
    );

  }

  //------build_main_screen--------

  _buildMain(){
    return Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const BackButtonWidget(),

            vGap(4.0.h),

            Text(AppString.verifyEmail,style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_18,
                fontWeight: FontWeight.w700,
                color: ColorHelper.goldColor),),

            Text('${AppString.verifyEmailSub} ${widget.email}',style: AppTextStyles().nunitoSansTextStyle(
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
              maxLength: 6,
              nextFocus:  codeFocusNode,
              textInputFormatter: [
                LengthLimitingTextInputFormatter(6),
                FilteringTextInputFormatter.digitsOnly
              ],
              hintText: AppString.enterCode,
            ),


            vGap(8.0.h),

            verifyButton(),

            vGap(2.0.h),
            // _buildSpanText(),

            Column(
              children: [

                BlocProvider(
                  create: (_) => ResendOtpCubit(),
                  child: BlocBuilder<ResendOtpCubit, ResendOtpState>(
                      builder: (context, state) {
                        return
                          Align(
                              alignment: Alignment.center,
                              child: StreamBuilder<int>(
                                  stream: _controller.stream,
                                  builder: (context, snapshot) {
                                    if(_secondsLeft != 0){
                                      return Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                           const Text(AppString.resendCode,
                                            style: TextStyle(color: ColorHelper.black,
                                                fontWeight: FontHelper.medium, fontSize:
                                                FontHelper.size_16),),
                                          Text(' 0:$_secondsLeft',
                                            style: const TextStyle(color: ColorHelper.primaryColor,
                                                fontSize: FontHelper.size_16,
                                                fontWeight: FontHelper.regular),),
                                        ],
                                      );
                                    }else{
                                      return GestureDetector(
                                        onTap: (){
                                          _secondsLeft = 60;
                                          startTimer();
                                          if(state is ResendOtpLoading){

                                          }else{
                                            context.read<ResendOtpCubit>().resendOtp(widget.email ??"", context);
                                          }

                                        },
                                        child:AbsorbPointer(child:  _buildSpanText()),
                                      );
                                    }

                                  }
                              ));
                      }
                  ),
                ),

                // const SizedBox(height: DimensHelper.dimens_30,),


                // verifyButton(),

              ],
            )


          ],
        )
    ).paddingAll(DimensHelper.dimens_30);
  }

  Widget verifyButton () {
    return BlocProvider(
      create: (_) => VerifyOtpCubit(),
      child: BlocBuilder<VerifyOtpCubit, VerifyOtpState>(
          builder: (context, state) {
            return CommonButton(
                onPress: (){
                  if(codeController.text.length >= 6){
                    if(state is VerifyOtpLoading){}else{
                      context.read<VerifyOtpCubit>().verifyOtp(
                          context: context,
                          type: widget.type,
                          email: widget.email,
                          otp: int.parse(codeController.text.toString()),
                      );
                    }

                  }else{
                    toastMessage(AppString.enter6DigitOtp);
                  }

                },
                bgColor: ColorHelper.primaryColor,
                child: state is VerifyOtpLoading ? fixSizeLoader() :
                Text(AppString.VerifyOTP,
                  style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_16,
                      fontWeight: FontWeight.w700,
                      color: ColorHelper.whiteColor),
                ));
          }
      ),
    );
  }




  //-------span widget-------

  _buildSpanText() {
    return GestureDetector(
      onTap: () {},
      // => context.pushNamed(RoutePath.registrationScreen),
      child: Center(
        child: Text.rich(
            TextSpan(
                text: AppString.dontHaveCode,
                style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: DimensHelper.dimens_16,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.primaryColor,
                ),
                children: [
                  TextSpan(
                    text: AppString.resendCode,
                    style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: DimensHelper.dimens_16,
                      fontWeight: FontWeight.w700,
                      color: ColorHelper.goldColor,
                    ),
                  )
                ]
            )
        ),
      ),
    );
  }

  //----timer -------

  startTimer () {
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer){
      if (_secondsLeft > 0) {
        setState(() {
          _secondsLeft--;
        });
        _controller.add(_secondsLeft);
      } else {
        _timer?.cancel();
      }
    });
  }

}







