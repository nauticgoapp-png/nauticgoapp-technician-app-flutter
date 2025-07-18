// import '../../utils/export_files.dart';
//
// class AccountPromptScreen extends StatelessWidget {
//   const AccountPromptScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _buildMain(context),
//     );
//   }
//
//   //------
//
// _buildMain(BuildContext context){
//     return Stack(
//       children: [
//         customAssetImage(imgName: AppImages.boatImage,
//             height: double.maxFinite,
//             width: double.maxFinite,
//             boxFit: BoxFit.fill),
//
//
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             const Align(
//                 alignment: Alignment.topLeft,
//                 child:  BackButtonWidget()),
//             vGap(6.h),
//             Text(
//               'Let’s Get Started',
//               style: AppTextStyles().nunitoSansTextStyle(
//                   fontSize: DimensHelper.dimens_22,
//                   fontWeight: FontWeight.w700,
//                   color: ColorHelper.whiteColor,
//                   height: 2.0
//               ),
//             ),
//
//             Text(
//               ' Sign up or log in to unlock services.',
//               style: AppTextStyles().nunitoSansTextStyle(
//                 fontSize: DimensHelper.dimens_18,
//                 fontWeight: FontWeight.w600,
//                 color: ColorHelper.whiteColor,
//               ),
//             ),
//
//
//           ],
//         ).paddingSymmetric(horizontal: DimensHelper.dimens_40, vertical: DimensHelper.dimens_80),
//
//         Align(
//           alignment: const Alignment(0.0, 0.6),
//           child: CommonButton(
//             buttonMargin: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_30),
//             bgColor: Colors.transparent,
//             onPress: (){},
//             buttonText: AppString.createAccount,
//           ),
//         ),
//
//         Align(
//           alignment: const Alignment(0.0, 0.8),
//           child: CommonButton(
//             buttonMargin: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_30),
//             bgColor: ColorHelper.primaryColor,
//             onPress: () {},
//   // => context.pushNamed(RoutePath.loginScreen),
//             buttonText: AppString.signIn,
//           ),
//         ),
//
//       ],
//     );
// }
//
// }
