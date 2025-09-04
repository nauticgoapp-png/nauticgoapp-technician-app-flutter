// import 'package:technician/utils/export_files.dart';
//
// class CancelPlanSheet extends StatelessWidget {
//   const CancelPlanSheet({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding:
//       EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
//       child: Container(
//         padding: const EdgeInsets.all(24),
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(AppString.cancelSubscription, style: AppTextStyles().nunitoSansTextStyle(
//                 fontSize: FontHelper.size_18,
//                 fontWeight: FontWeight.bold,
//                 color: ColorHelper.goldColor)),
//
//             vGap(3.0.h),
//             customAssetImage(imgName: AppImages.statusGoldIcon, height: DimensHelper.dimens_100),
//             vGap(3.0.h),
//             Text(AppString.cancelConfirm,
//                 textAlign: TextAlign.center,
//                 style: AppTextStyles().nunitoSansTextStyle(
//                 fontSize: FontHelper.size_16,
//                 fontWeight: FontWeight.w500,
//                 color: ColorHelper.primaryColor)),
//             vGap(1.0.h),
//
//             Text(AppString.cancelConfirmSub,
//                 textAlign: TextAlign.center,
//                 style: AppTextStyles().nunitoSansTextStyle(
//                 fontSize: FontHelper.size_16,
//                 fontWeight: FontWeight.w400,
//                 color: ColorHelper.greyColor)),
//             const Text(
//               "",
//               style: TextStyle(color: Colors.grey),
//             ),
//             vGap(4.0.h),
//             CommonButton(
//               bgColor: ColorHelper.whiteColor,
//               borderColor: ColorHelper.goldColor,
//               borderWidth: 1.0,
//               onPress: () => context.pop(),
//               child: Text(AppString.yesCancelPlan,
//                 style: AppTextStyles().nunitoSansTextStyle(
//                     fontSize: FontHelper.size_18,
//                     fontWeight: FontWeight.bold,
//                     color: ColorHelper.goldColor),
//               ),
//               // buttonText: AppString.goToDashboard,
//
//             ),
//
//             vGap(2.0.h),
//
//
//
//             CommonButton(
//               bgColor: ColorHelper.primaryColor,
//               onPress: () => context.pop(),
//               // onPress: () => context.pushNamed(RoutePath.planOverViewScreen).then((value) => context.pop()),
//               buttonText: AppString.noKeepPlan,
//             ),
//
//
//             vGap(2.0.h)
//           ],
//         ),
//       ),
//     );
//   }
// }
