// import '../../utils/export_files.dart';
//
// class OnBoardingScreen extends StatelessWidget {
//   const OnBoardingScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//      body: _buildMain(context),
//     );
//   }
//
// _buildMain(BuildContext context){
//     return SafeArea(
//       bottom: false,
//       child: SingleChildScrollView(
//         physics: const NeverScrollableScrollPhysics(),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             _buildTopPart(),
//
//             // SizedBox(height: 30.0,),
//             SizedBox(
//               height: 100.0.h,
//               child: Stack(
//                 children: [
//                   Container(
//                     decoration: const BoxDecoration(
//                         color: ColorHelper.primaryColor,
//                         borderRadius: BorderRadius.only(
//                             topLeft: Radius.circular(DimensHelper.dimens_20),
//                             topRight: Radius.circular(DimensHelper.dimens_20))
//                     ),  height: 60.0.h,
//                     width: double.maxFinite,
//                   ).marginOnly(top: DimensHelper.dimens_160),
//
//                   Align(
//                     alignment: const Alignment(0.0,-1.14),
//                     child: Image.asset(
//                         AppImages.tempImage,
//                         width: 75.0.w,
//                         height: 85.0.w,
//                         fit: BoxFit.fill
//                     ).paddingZero,
//                   ),
//
//
//                   Align(
//                     alignment: const Alignment(0.0, -0.15),
//                       child: Text('Access emergency support and reliable marine services anytime.',
//                         style: AppTextStyles().nunitoSansTextStyle(
//                           fontSize: DimensHelper.dimens_16,
//                           fontWeight: FontWeight.w600,
//                           color: ColorHelper.whiteColor,
//                         ),
//                       )).paddingSymmetric(horizontal: DimensHelper.dimens_20),
//
//                   Align(
//                     alignment: const Alignment(0.0, -0.05),
//                     child: CommonButton(
//                       bgColor: ColorHelper.whiteColor,
//                       onPress: (){
//                         context.pushNamed(RoutePath.slidingOnBoardingScreen);
//
//                         // context.goNamed(RoutePath.slidingOnBoardingScreen);
//                       },
//                       child: const Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                            Text(AppString.getStart,
//                               style: TextStyle(color: ColorHelper.primaryColor,
//                                   fontSize: 18.0,
//                                   fontWeight: FontWeight.bold)),
//                               Icon(Icons.arrow_right_alt),
//                         ],
//                       ).paddingSymmetric(horizontal: DimensHelper.dimens_20),
//                     ).marginOnly(top: 8.0.h,left:DimensHelper.dimens_20,right:DimensHelper.dimens_20),
//                   ),
//
//                 ],
//               ),
//             ),
//
//
//
//
//
//           ],
//         ),
//       ),
//     );
//         //
//
// }
//
//
// //------chunk val -1 -------
//
//   _buildTopPart(){
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         vGap(DimensHelper.dimens_20),
//         Align(
//           child: customAssetImage(imgName:AppImages.appLogo, height: 10.0.h,
//               decoration: BoxDecoration(borderRadius: BorderRadius.circular(DimensHelper.dimens_10))),
//         ),
//
//         vGap(DimensHelper.dimens_40),
//
//         _buildSpanText(),
//
//         // vGap(DimensHelper.dimens_80),
//
//         Text(
//           AppString.empoweringMarine,
//           style: AppTextStyles().nunitoSansTextStyle(
//             fontSize: DimensHelper.dimens_16,
//             fontWeight: FontWeight.w600,
//             color: ColorHelper.greyColor,
//           ),
//         ),
//
//         vGap(DimensHelper.dimens_80),
//
//       ],
//     ).paddingSymmetric(horizontal:  DimensHelper.dimens_20);
//   }
//
//
// //--------
//
//   _buildSpanText(){
//     return Text.rich(
//         TextSpan(
//             text: "${AppString.welcomeTo} ",
//             style: AppTextStyles.onBoardingHeadTextStyle,
//             children: [
//               TextSpan(
//                 text: AppString.appName,
//                 style: AppTextStyles().nunitoSansTextStyle(
//                   fontSize: DimensHelper.dimens_20,
//                   fontWeight: FontWeight.w700,
//                   color: ColorHelper.goldColor,
//                 ),
//               )
//             ]
//         )
//     );
//   }
//
// }
//
//
//
//
//
//
