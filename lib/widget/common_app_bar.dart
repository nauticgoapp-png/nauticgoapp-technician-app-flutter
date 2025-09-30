import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/logic/cubits/dashboard_cubit/dashboard_cubit.dart';
import 'package:technician/services/location_service/location_cubit.dart';
import '../utils/export_files.dart';

AppBar buildAppBar({required BuildContext context,
  bool isLeading = false,
  bool isTitle = false,
  bottom,
  titleWidget,
  String? title,
  TextStyle? style,
  List<Widget>? actions,
  Color? bgColor, leading}){
  return AppBar(
    elevation: 0,
    backgroundColor: bgColor ?? ColorHelper.whiteColor,
    // automaticallyImplyLeading: isLeading ? false : true,
    leading:  !isLeading ?  leading ?? const BackButtonWidget() : const SizedBox(),
    leadingWidth: 10.0.h,
    centerTitle: true,
    title: isTitle ? titleWidget : Text(title ?? '', style: style ?? AppTextStyles.appBarStyle),
    actions: actions,
    bottom: bottom,
  );
}


//------dashboard screen app bar------


AppBar buildHomeAppBar({required BuildContext context,
  titleWidget,
  String? title,
  String? subTitle,
  TextStyle? style,
  List<Widget>?
  actions, Color?
  bgColor,
  leading}){
  return AppBar(
    elevation: 0,
    toolbarHeight: 10.0.h,
    backgroundColor: bgColor ?? ColorHelper.primaryColor,
    automaticallyImplyLeading: false,
    centerTitle: false,

    title:  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title?? "",style: AppTextStyles().nunitoSansTextStyle(
        fontSize: FontHelper.size_20,
        fontWeight: FontWeight.w700,
        color: ColorHelper.goldColor),
        ),
        Text(subTitle ?? '', style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w600,
            color: ColorHelper.whiteColor),

        ),
      ],
    ),
    actions: actions,
  );
}



//------comman app bar widget------

commonAppBar({required BuildContext context, body, bottomNavigationBar, title, subTitle, leadIcon, index}){


  return  Scaffold(
      backgroundColor: ColorHelper.whiteColor,
      appBar: AppBar(
        backgroundColor: ColorHelper.goldColor,
        automaticallyImplyLeading: false,
        centerTitle: false,
        elevation: 0,
        toolbarHeight: 10.0.h,
        leadingWidth: 13.0.w,
        leading: Image.asset(
            color: Colors.white,
        // width: 4.0,
        // height: 4.0,
        fit: BoxFit.contain,
        index == 0 ? AppImages.homeIcon
            : index == 1 ? AppImages.couponIcon
            :  index == 2 ? AppImages.invoicesIcon
            : index == 3 ? AppImages.chatIcon
            : index == 4 ? AppImages.settingIcon:
        ''
        ).paddingOnly(left: DimensHelper.dimens_30),
        title:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              index == 0 ?
              AppString.dashboard :
              index == 1 ?
              AppString.assignedTickets:
              index == 2 ?
              AppString.pastInvoices :
              index == 3 ?
              AppString.techChats :
              index == 4 ?
              AppString.settings : '',

              style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_18,
                fontWeight: FontWeight.w700,
                color: ColorHelper.whiteColor),
            ),
            Text(
              index == 0 ?
              AppString.dashboardSub :
              index == 1 ?
              AppString.assignedTicketsSub:
              index == 2 ?
              AppString.pastInvoicesSub :
              index == 3 ?
              AppString.techChatsSub :
              index == 4 ?
              AppString.settingSub : '',

              style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_14,
                fontWeight: FontWeight.w400,
                color: ColorHelper.whiteColor),

            ),
          ],
        ),
        // actionsPadding: const EdgeInsets.only(right: DimensHelper.dimens_20),
        actions: [
          GestureDetector(
            onTap: () => context.pushNamed(RoutePath.appNotificationScreen),
            child: AbsorbPointer(
              child: CircleAvatar(
                backgroundColor: ColorHelper.lightGreen,
                child: customAssetImage(
                  imgName: AppImages.bellIcon,
                  height: DimensHelper.dimens_24,
                ),
              ).paddingOnly(right: DimensHelper.dimens_30),
            ),
          ),
        ],
      ),
      body:
     Column(
       children: [
         SizedBox(
           height: DimensHelper.dimens_80,
           child: Stack(
             children: [
               Container(
                 width: double.maxFinite,
                 color: ColorHelper.goldColor,
               ),
               Align(
                 alignment: const Alignment(0.0, 1.0),
                 child: buildCurvedCardContent(),
               ),
             ],
           ),
         ),
         Expanded(
           child: body,
         ),
       ]
     ),

      bottomNavigationBar: bottomNavigationBar
  );
}


//--------------------


Widget buildCurvedCardContent({availablityValue}) {
  return Container(
    width: double.infinity,
    decoration: const BoxDecoration(
      color: ColorHelper.whiteColor,
      border: Border(
        bottom: BorderSide(width: DimensHelper.dimens_2, color: ColorHelper.textFieldFillColor),
      ),
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(DimensHelper.dimens_20),
        topRight: Radius.circular(DimensHelper.dimens_20),
      ),
    ),
    padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_30, vertical: DimensHelper.dimens_10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Available',
          style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w700,
              color: ColorHelper.activeStatusColor),
        ),

        BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) {
            final isSwitchOn = context.watch<DashboardCubit>().isSwitchOn;

            return Transform.scale(
              scale: 0.8,
              child: CupertinoSwitch(
                activeTrackColor: ColorHelper.activeStatusColor,
                value: isSwitchOn,
                onChanged: (value) async {
                  context.read<DashboardCubit>().toggleSwitch(value);
                  await context.read<LocationCubit>().getCurrentLocation(
                    context: context,
                    fromEditProfile: true,
                  );

                  final lat = (StorageHelper().getLat() ?? '0.0').toString();
                  final long = (StorageHelper().getLong() ?? '0.0').toString();
                  final location = StorageHelper().getAddress() ?? '';

                  context.read<DashboardCubit>().availablityStatus(context: context, paramsObject: {
                      "type": "dashboard",
                      "available": value,
                      "latitude": lat,
                      "longitude": long,
                      "current_location": location,
                    });
                },
              ),
            );
          },
        ),
      ],
    ),
  );
}


// Widget buildCurvedCardContent({availablityValue}) {
//   return Container(
//     width: double.infinity,
//     decoration: const BoxDecoration(
//       color: ColorHelper.whiteColor,
//       border: Border(
//         bottom: BorderSide(width: DimensHelper.dimens_2,color: ColorHelper.textFieldFillColor),
//       ),
//       borderRadius: BorderRadius.only(
//         topLeft: Radius.circular(DimensHelper.dimens_20),
//         topRight: Radius.circular(DimensHelper.dimens_20),
//       ),
//     ),
//     padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_30, vertical: DimensHelper.dimens_10),
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//          Text(
//           'Available',
//           style: AppTextStyles().nunitoSansTextStyle(
//         fontSize: FontHelper.size_16,
//         fontWeight: FontWeight.w700,
//         color: ColorHelper.activeStatusColor)),
//
//         BlocBuilder<DashboardCubit, DashboardState>(
//           builder: (context, state) {
//
//             // final cubit = context.read<DashboardCubit>();
//             //
//             // if (state is DashboardIndexChanged && state.isSwitchOn == false && availablityValue == true) {
//             //   cubit.toggleSwitch(true);
//             // }
//
//             final isSwitchOn = context.watch<DashboardCubit>().isSwitchOn;
//
//             return Transform.scale(
//               scale: 0.8,
//               child: CupertinoSwitch(
//                 activeColor: ColorHelper.activeStatusColor,
//                 value: isSwitchOn,
//                 onChanged: (value) {
//                   print("daa------>${isSwitchOn}-----${value}");
//                   context.read<LocationCubit>().getCurrentLocation(context: context);
//
//                   WidgetsBinding.instance.addPostFrameCallback((time){
//                     context.read<DashboardCubit>().toggleSwitch(value);
//
//                     final lat = StorageHelper().getLat().toString() ?? '0.0';
//                     final long = StorageHelper().getLong().toString() ?? '0.0';
//                     final location = StorageHelper().getAddress() ?? '';
//
//                     print('lat: ------$lat, long: $long, location: $location');
//
//                     // context.read<DashboardCubit>().availablityStatus(
//                     //   context: context,
//                     //   paramsObject: {
//                     //     "type": "dashboard",
//                     //     "available": value,
//                     //     "latitude": lat,
//                     //     "longitude": long,
//                     //     "current_location": location,
//                     //   },
//                     // );
//
//
//                   });
//
//
//                   // context.read<DashboardCubit>().toggleSwitch(availablityValue ?? value);
//
//                 },
//               ),
//             );
//           },
//         ),
//
//       ],
//     ),
//   );
// }



//--- setting page avilable status -------