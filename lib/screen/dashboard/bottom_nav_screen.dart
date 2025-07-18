import 'package:technician/utils/export_files.dart';

class AppBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: ColorHelper.goldColor,
      unselectedItemColor: ColorHelper.whiteColor,
      backgroundColor: ColorHelper.primaryColor,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: AppTextStyles().nunitoSansTextStyle(
          fontSize: FontHelper.size_12,
          fontWeight: FontWeight.w600,
          color: ColorHelper.whiteColor),
      unselectedLabelStyle: AppTextStyles().nunitoSansTextStyle(
          fontSize: FontHelper.size_12,
          fontWeight: FontWeight.w600,
          color: ColorHelper.goldColor),
      onTap: onTap,
      items: [
        BottomNavigationBarItem(
          icon: _buildIcon(icon: AppImages.homeIcon, currentIndexVal: 0),
        tooltip: AppString.home,
         label: AppString.home,
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(icon: AppImages.couponIcon, currentIndexVal: 1),
          tooltip: AppString.tickets,
          label: AppString.tickets,
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(icon: AppImages.invoicesIcon, currentIndexVal: 2),
          tooltip: AppString.invoices,
          label: AppString.invoices,
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(icon: AppImages.chatIcon, currentIndexVal: 3),
          tooltip: AppString.chat,
          label: AppString.chat,
        ),
        BottomNavigationBarItem(
          icon: _buildIcon(icon: AppImages.settingIcon, currentIndexVal: 4),
          tooltip: AppString.settings,
          label: AppString.settings,
        ),
      ],
    );
  }


  _buildIcon({icon, currentIndexVal}){
    return Image.asset(
      icon ?? AppImages.chatIcon,
      color: currentIndex == currentIndexVal ?  ColorHelper.goldColor : ColorHelper.greyIndicatorColor,
      height: DimensHelper.dimens_20,
    );
  }

}