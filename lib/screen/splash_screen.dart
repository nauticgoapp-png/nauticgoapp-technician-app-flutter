import 'package:technician/utils/export_files.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String accessToken = "";
  bool appInternet = false;



  _buildNavigator () {
    context.go(RoutePath.slidingOnBoardingScreen);
    // context.go(RoutePath.homePage);
    // Future.delayed(const Duration(seconds: 3),() => {context.go(RoutePath.onBoardingScreen)});
    // Future.delayed(const Duration(seconds: 3),() => {context.go(RoutePath.choosePlanScreen)});
  }





  @override
  void initState() {
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _buildNavigator();
      }
    });
    super.initState();
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorHelper.primaryColor,
      body: buildSplashImage()
    );
  }


  buildSplashImage(){
    return  Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 20.0.h),
          customAssetImage(imgName:AppImages.appLogo, height: 14.0.h,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(DimensHelper.dimens_10))),
          Padding(
            padding: const EdgeInsets.only(top: DimensHelper.dimens_20),
            child: AppImages.appName.svgAsset(
              width: DimensHelper.dimens_40,
              height: DimensHelper.dimens_40,
              fit: BoxFit.cover,
            ),
          ),
          vGap(1.0.h),
          AppImages.technologies.svgAsset(
            // width: DimensHelper.dimens_40,
            // height: DimensHelper.dimens_40,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 18.0.h),
          fixSizeLoader(),
        ],
      ),
    );
  }
}

