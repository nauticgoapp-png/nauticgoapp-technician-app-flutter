import 'package:technician/utils/export_files.dart';

class NavigateToLocationScreen extends StatelessWidget {
  const NavigateToLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.navigateToLocation,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      body: _buildMainBody(),
    );
  }


  //------build main body -----

  _buildMainBody(){
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppString.navigateToLocationSub,
            style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w400,
              color: ColorHelper.primaryColor,
            ),
          ),
          vGap(2.0.h),
          titleWidget(text: 'GPS Coordinates'),
          subTitleWidget(subText: '37.7321° N, 23.4563° E'),
           Divider(color: ColorHelper.textFieldFillColor,thickness: DimensHelper.dimens_2,height: 3.0.h),
      
          titleWidget(text: 'Route'),
          subTitleWidget(subText: 'From Marina Zeas'),
          Divider(color: ColorHelper.textFieldFillColor,thickness: DimensHelper.dimens_2,height: 3.0.h),
      
          titleWidget(text: 'Estimated Time'),
          subTitleWidget(subText: '38 minutes'),

      vGap(4.0.h),
      
      
          ClipRRect(
              borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
              child: customAssetImage(imgName: AppImages.mapImg,
              height: 45.0.h,
              boxFit: BoxFit.fill,
              width: double.maxFinite)),
      
      
        ],
      ).paddingAll(DimensHelper.dimens_30),
    );
  }

}

Widget titleWidget({String? text}){
  return Text(
    text ?? '',
    style: AppTextStyles().nunitoSansTextStyle(
        fontSize: FontHelper.size_14,
        height: 0.2.h,
        fontWeight: FontWeight.w400,
        color: ColorHelper.primaryColor),
  );
}

Widget subTitleWidget({String? subText}){
  return Text(
    subText ?? '',
    style: AppTextStyles().nunitoSansTextStyle(
        fontSize: FontHelper.size_16,
        fontWeight: FontWeight.w700,
        color: ColorHelper.primaryColor),
  );
}