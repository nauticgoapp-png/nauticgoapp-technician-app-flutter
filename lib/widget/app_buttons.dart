
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:technician/config/helper/dimens_helper.dart';
import 'package:technician/config/helper/font_helper.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/config/themes/ColorHelper.dart';
import 'package:technician/config/themes/text_stying.dart';
import 'package:technician/route/route_paths.dart';

class CommonButton extends StatelessWidget {
  final Widget? child;
  final VoidCallback? onPress;
  final Color? bgColor;
  final Color? borderColor;
  final Color? buttonTextColor;
  final String? buttonText, toolTipMessage;
  final double? height, width, borderWidth;
  final borderRadius;
  final  buttonMargin;
  const CommonButton({super.key, required this.onPress, this.child, this.bgColor,  this.buttonTextColor, this.buttonText, this.height, this.width, this.buttonMargin, this.borderColor, this.borderWidth, this.toolTipMessage, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Tooltip(
        message: toolTipMessage ?? "",
        child: Container(
          height: height??DimensHelper.dimens_50,
          width: width??double.infinity,
          alignment: Alignment.center,
          margin: buttonMargin ?? EdgeInsets.zero,
          decoration: BoxDecoration(
            color: bgColor ??ColorHelper.goldColor,
            borderRadius: borderRadius?? BorderRadius.circular(DimensHelper.dimens_10),
            border: Border.all(color: borderColor ?? ColorHelper.textFieldBorderColor,width: borderWidth ??  0.3),
          ),
          child: child ?? Text(buttonText??"",
            style: TextStyle(color: buttonTextColor ?? ColorHelper.whiteColor, fontSize: DimensHelper.dimens_16,
              fontWeight: FontWeight.bold),),),
      ),
    );
  }
}




commonIconButton({icon,iconColor, bgColor, onPressed, buttonTitle, buttonWidget,isBorder}){
  return  GestureDetector(
    onTap: onPressed ?? (){},
    child: Container(
      decoration:
      isBorder == '1' ?
      BoxDecoration(
          color: ColorHelper.grey200,
          border: Border.all(color: Colors.transparent),
      borderRadius: BorderRadius.circular(DimensHelper.dimens_12)) :
      BoxDecoration(
          border: Border.all(color: ColorHelper.goldColor),
          borderRadius: BorderRadius.circular(DimensHelper.dimens_20)),
        padding: const EdgeInsets.all(DimensHelper.dimens_8),

        child:  Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon ?? Icons.add,color: iconColor ?? ColorHelper.goldColor),
              const SizedBox(width: DimensHelper.dimens_8),
              buttonWidget ?? Text(buttonTitle ?? "text"),
            ])),
  );
}


Widget opnMapButton({required BuildContext context, lat, long, ticket, VoidCallback? onPressed, buttonText, style}){

  return GestureDetector(
      onTap: onPressed ??  (){
         StorageHelper().setClientLat(lat);
        StorageHelper().setClientLong(long);
        StorageHelper().setTicketId(ticket);
        context.pushNamed(RoutePath.navigateToLocationScreen,  queryParameters: {'screenType': 'ticket'});

      },
  child: Container(
    width: double.maxFinite,
  decoration: BoxDecoration(
    color: ColorHelper.goldColor,
  // border: Border.all(color: ColorHelper.goldColor),
  borderRadius: BorderRadius.circular(DimensHelper.dimens_12)),
  padding: const EdgeInsets.all(DimensHelper.dimens_8),

  child: Text(buttonText ?? '📍 Open in Google Maps',
  textAlign: TextAlign.center,
  style: style ?? AppTextStyles().nunitoSansTextStyle(
  fontSize: FontHelper.size_16,
  fontWeight: FontWeight.w700,
  color: ColorHelper.whiteColor),
  )));
}