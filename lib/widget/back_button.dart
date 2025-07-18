import 'package:technician/utils/export_files.dart';

class BackButtonWidget extends StatelessWidget {
  final String? routeName;
  final VoidCallback? onPress;
  final Color? color;
  final Color? iconColor;
  final Color? bgColor;
  final dynamic icon;
  const BackButtonWidget({super.key, this.routeName, this.onPress, this.color, this.iconColor, this.icon, this.bgColor});

  @override
  Widget build(BuildContext context) {
    return
      GestureDetector(
        onTap: onPress ?? () => context.pop(),
        child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: ColorHelper.circleColor,width: DimensHelper.dimens_2),
          shape: BoxShape.circle
        ),
          // backgroundColor: bgColor ?? ColorHelper.whiteColor,
          // radius: 10,
        child: Icon(icon ?? Icons.chevron_left_rounded,
            size: DimensHelper.dimens_34,
            color: iconColor ?? ColorHelper.primaryColor),
        // IconButton(
        //   icon: ,
        //   onPressed: onPress??(){
        //     if(WidgetsBinding.instance.window.viewInsets.bottom > 0.0){
        //       FocusScope.of(context).requestFocus(FocusNode());
        //     }else{
        //       if(routeName == null){
        //         Navigator.pop(context);
        //       }else{
        //         Navigator.pushNamedAndRemoveUntil(context, routeName!, (route) => false);
        //       }
        //
        //     }
        //   },
        // ),
            ),
      );
  }
}
