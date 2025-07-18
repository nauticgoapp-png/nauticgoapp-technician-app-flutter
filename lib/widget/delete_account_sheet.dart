// import "package:technician/utils/export_files.dart";
//
// class DeleteAccountSheet extends StatelessWidget {
//   const DeleteAccountSheet({super.key});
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
//             Text(AppString.permanentlyDelete, style: AppTextStyles().nunitoSansTextStyle(
//                 fontSize: FontHelper.size_18,
//                 fontWeight: FontWeight.bold,
//                 color: ColorHelper.goldColor)),
//             vGap(1.0.h),
//
//             customAssetImage(imgName: AppImages.deleteAccountIcon, height: DimensHelper.dimens_80).paddingSymmetric(vertical: 3.0.h),
//
//             Text(
//               AppString.permanentlyDeleteSub,
//               textAlign: TextAlign.center,
//               style: AppTextStyles().nunitoSansTextStyle(
//                   fontSize: FontHelper.size_16,
//                   fontWeight: FontWeight.w400,
//                   color: ColorHelper.primaryColor),
//             ).paddingSymmetric(vertical: DimensHelper.dimens_20, horizontal: DimensHelper.dimens_20),
//
//
//             CommonButton(
//               bgColor: ColorHelper.whiteColor,
//               borderColor: ColorHelper.goldColor,
//               borderWidth: 1.0,
//               onPress: () => context.pop(),
//               child: Text(AppString.yesDelete,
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
//               buttonText: AppString.cancel,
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
//
//
//
