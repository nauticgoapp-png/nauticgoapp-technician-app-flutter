import 'package:delightful_toast/delight_toast.dart';
import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:flutter/material.dart';
import 'package:technician/config/helper/dimens_helper.dart';
import '../common /common_image_widget.dart';
import '../config/themes/ColorHelper.dart';
import '../main.dart';
import 'app_images.dart';

void toastMessage(String message,{DelightSnackbarPosition? position, color, snackbarDuration}) {
  final context = navigatorKey.currentContext;
  if (context == null) return;
  DelightToastBar(
      autoDismiss: true,
      snackbarDuration: snackbarDuration ?? const Duration(seconds: 2),
      position: position ?? DelightSnackbarPosition.bottom,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: color ?? ColorHelper.primaryColor,
          borderRadius: BorderRadius.circular(40.0),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
        padding: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 6.0),
        width: double.maxFinite,
        child: Row(
          children: [
            customAssetImage(
              imgName: AppImages.appLogo,
              height: DimensHelper.dimens_30,
            ),
            hGap(DimensHelper.dimens_12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],

        ),
      )
  ).show(context);
}

//-----snack bar message -------

// extension on ScaffoldMessengerState? {
//   void showCustomSnackBar() {}
// }

//-----message toast------------

class SnackBarUtils {
  static void showCustomSnackBar(String message) {
    snackbarKey.currentState?.hideCurrentSnackBar();

    final snackBar = SnackBar(
      content: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 500),
        builder: (context, value, child) {
          return Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(0, (1 - value) * 10),
              child: Row(
                children: [
                  hGap(DimensHelper.dimens_12),
                  customAssetImage(
                    imgName: AppImages.appLogo,
                    height: DimensHelper.dimens_30,
                  ),
                  hGap(DimensHelper.dimens_12),
                  Expanded(
                    child: Text(
                      message,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                      // overflow: TextOverflow.ellipsis
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DimensHelper.dimens_40)),
      margin: const EdgeInsets.all(20),
      duration: const Duration(seconds: 4),
      padding: EdgeInsets.zero,
      backgroundColor: ColorHelper.primaryColor,
      elevation: 0,
      action: SnackBarAction(
        label: 'OK',
        textColor: Colors.amber,
        onPressed: () => snackbarKey.currentState?.hideCurrentSnackBar(),
      ),
    );

    snackbarKey.currentState?.showSnackBar(snackBar);
  }

}


//-----common toast ---------
extension CustomSnackBarExtension on BuildContext {
  showCustomSnackBar(String message) {
    // final context = navigatorKey.currentContext;
    // if (context == null) return;
    final messenger = ScaffoldMessenger.of(this);
    final snackBar = SnackBar(
      content: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 500),
        builder: (context, value, child) {
          return Opacity(
            opacity: value,
            child: Transform.translate(
              offset: Offset(0, (1 - value) * 10),
              child: Row(
                children: [
                  hGap(DimensHelper.dimens_12),
                  customAssetImage(
                    imgName: AppImages.appLogo,
                    height: DimensHelper.dimens_30,
                  ),
                  hGap(DimensHelper.dimens_12),
                  Text(
                    message,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DimensHelper.dimens_40)),
      margin: const EdgeInsets.all(20),
      duration: const Duration(seconds: 4),
      padding: EdgeInsets.zero,
      backgroundColor: ColorHelper.primaryColor,
      elevation: 0,
      action: SnackBarAction(
        label: 'OK',
        textColor: Colors.amber,
        onPressed: () => messenger.hideCurrentSnackBar(),
      ),
    );
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}