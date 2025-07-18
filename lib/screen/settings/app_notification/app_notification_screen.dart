import 'package:technician/utils/export_files.dart';

class AppNotificationScreen extends StatelessWidget {
  const AppNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(0.0, 5.0.h),
            child: buildAppBar(context: context,
              title: AppString.appNotifications,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor),
            )),
        body: _buildMainBody()

      // _buildMainBody()
    );
  }

  //------main - body --------
  _buildMainBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppString.appNotificationsSub,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor),
          ),

          vGap(3.0.h),

          Center(child: _notificationNotFound()),

          vGap(3.0.h),


          ListView.separated(
              separatorBuilder: (context, index) => const SizedBox(),
              itemCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: ColorHelper.textFieldFillColor,
                        child: customAssetImage(
                          bgColor: ColorHelper.goldColor,
                          imgName: AppImages.bellIcon,
                          height: DimensHelper.dimens_24,
                        ),
                      ),
                      title: Text('Payment confirmed for INV-3421.',
                        style: AppTextStyles().nunitoSansTextStyle(
                            fontSize: FontHelper.size_12,
                            fontWeight: FontWeight.w500,
                            color: ColorHelper.primaryColor),

                      ),
                      subtitle: Text('9:55 AM',
                        style: AppTextStyles().nunitoSansTextStyle(
                            fontSize: FontHelper.size_12,
                            fontWeight: FontWeight.w500,
                            color: ColorHelper.greyTitleText),

                      ),
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    const Divider()
                  ],
                );
            }
          ),


        ],
      ).paddingAll(DimensHelper.dimens_30),
    );
  }

///--------------empty notification widget------

_notificationNotFound(){
    return customAssetImage(imgName: AppImages.noNotificationFound,
    height: 26.0.h
    );
}

}
