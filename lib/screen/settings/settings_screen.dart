import 'dart:async';

import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/screen/settings/setting_navigation.dart';

import '../../utils/export_files.dart';
import '../../widget/logout_sheet.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  double sideLength = 150.0;
  double sideH = 60.0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            ListView.separated(
              itemCount: options.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(DimensHelper.dimens_20),
              itemBuilder: (context, index) {
                final item = options[index];
                return Tooltip(
                  message: item['title'] ?? "",
                  child: Card(
                    elevation: 0,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_10),
                      leading: Image.asset(
                        item['icon'].toString(),
                        height: DimensHelper.dimens_26,
                        color: ColorHelper.greyIcon2Color,
                      ),
                      title: Text(
                        item['title'] ?? "",
                        style: const TextStyle(
                          color: ColorHelper.greyIcon2Color,
                          fontSize: DimensHelper.dimens_16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      trailing: const CircleAvatar(
                        radius: DimensHelper.dimens_14,
                        backgroundColor: ColorHelper.goldColor,
                        child: Icon(Icons.arrow_forward, color: ColorHelper.whiteColor, size: DimensHelper.dimens_20),
                      ),
                      onTap: () => onTapScreen(item['title'] ?? "", context: context),

                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_14),
            ),

            vGap(0.5.h),


            InkWell(
                hoverColor: ColorHelper.primaryColor,
                borderRadius: BorderRadius.circular(DimensHelper.dimens_60),
                onTap: (){
                  setState(() {
                    sideLength == DimensHelper.dimens_120 ? sideLength = DimensHelper.dimens_150 : sideLength = DimensHelper.dimens_120;
                  });

                  Timer(const Duration(milliseconds: 1300), ()  => showLogoutSheet(context));
                },
              child: AbsorbPointer(
                child: AnimatedContainer(
                  height: sideH,
                  width: sideLength,
                  duration: const Duration(seconds: 1),
                  curve: Curves.easeIn,
                  child: customAssetImage(imgName: AppImages.logOutIcon,
                      height: 4.0.h,
                      boxFit: BoxFit.contain),
                ),
              ).paddingSymmetric(horizontal: 20.0,vertical: 1.0),
            ),

            vGap(4.0.h),
          ],
        ),
      ),
    );
  }
}


//-------delete vessel sheet-----
// void showDeleteAccountSheet(BuildContext context) {
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//     ),
//     builder: (_) => const DeleteAccountSheet(),
//   );
// }


///-------delete vessel sheet-----

void showLogoutSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => const LogoutSheet(),
  );
}
