// ignore_for_file: must_be_immutable
import '../../utils/export_files.dart';

class ChatPage extends StatelessWidget {
  ChatPage({super.key});

  TextEditingController describeController = TextEditingController();

  final FocusNode describeFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildMain(),
    );
  }

  //-------main body-----
  _buildMain(){
    return ListView(
      children: [
        vGap(2.0.h),
        ListView.separated(
          itemCount: 8,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (BuildContext context, int index) => vGap(DimensHelper.dimens_12),
          itemBuilder: (BuildContext context, int index) {
            return _buildChatCards(context);
          },
        ),
        vGap(4.0.h),
      ],
    ).paddingSymmetric(horizontal:DimensHelper.dimens_30);
  }

  //----chat list cards--------
  _buildChatCards(BuildContext context){
    return Column(
      children: [
        ListTile(
          onTap: ()  => context.pushNamed(RoutePath.clientChatScreen),
          contentPadding: EdgeInsets.zero,
          dense: true,
          leading: CircleAvatar(
              backgroundColor: ColorHelper.goldColor,
              child: customAssetImage(imgName: AppImages.personIcon,
                  bgColor: ColorHelper.whiteColor,
                  height: DimensHelper.dimens_26)),
          title: Text('John K.', style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_18,
              fontWeight: FontWeight.w600,
              color: ColorHelper.greenColor)),
          subtitle: Text('Sea Breeze – Lagoon 42', style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_14,
              fontWeight: FontWeight.w400,
              color: ColorHelper.greyTitleText)),
          trailing: Text('4:02am', style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_12,
              fontWeight: FontWeight.w400,
              color: ColorHelper.greyTitleText)),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text('Issue resolved. Thanks!', style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_14,
                  fontWeight: FontWeight.w400,
                  color: ColorHelper.goldColor)),
            ),
            hGap(4.0.h),
            GestureDetector(
              onTap: () => context.pushNamed(RoutePath.clientChatScreen),
              child: Container(decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                color: ColorHelper.primaryColor
              ),
              padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_8,vertical: DimensHelper.dimens_4),
              child: Text(AppString.viewChat,
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_18,
                    fontWeight: FontWeight.bold,
                    color: ColorHelper.whiteColor),
              ),
              ),
            ),

          ],
        ),

      ],
    );
  }
}
