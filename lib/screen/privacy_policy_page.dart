import 'package:technician/utils/export_files.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(0.0, 5.0.h),
            child: buildAppBar(context: context,
              title: AppString.privacyPolicy,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor),
            )),

        body: SafeArea(
            child: _buildMainBody())
    );
  }


  //-----MainBody ------

_buildMainBody(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppString.privacyPolicySub,
          style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w400,
              color: ColorHelper.primaryColor),
        ),

        vGap(2.0.h),
        Text( AppString.privacyPolicySub1,
          style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_18,
              fontWeight: FontWeight.w700,
              color: ColorHelper.goldColor)),
        vGap(2.0.h),
        Text(AppString.dummyText,
          style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_14,
              fontWeight: FontWeight.w400,
              color: ColorHelper.emptyGrayColor),
        ),

        vGap(2.0.h),


      ],
    ).paddingAll(DimensHelper.dimens_30);
}


}
