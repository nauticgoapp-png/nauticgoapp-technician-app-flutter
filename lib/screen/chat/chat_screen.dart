// ignore_for_file: must_be_immutable
import 'package:technician/logic/chat_cubit/listing_cubit/chat_listing_cubit.dart';
import 'package:technician/model/chat_model/chat_listing_model.dart';
import 'package:technician/widget/date_convertor.dart';
import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';

import '../../utils/export_files.dart';


class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<ChatListingCubit>();
    cubit.fetchChatListing(isInitial: true);

    cubit.scrollController.addListener(() {
      if (cubit.scrollController.position.pixels >= cubit.scrollController.position.maxScrollExtent - 200 &&
          !cubit.isLoadingMore &&
          cubit.hasMoreData) {
        cubit.fetchChatListing();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ChatListingCubit, ChatListingState>(
        builder: (context, state) {
          if (state is ChatListingLoading && context.read<ChatListingCubit>().pageValue == 1) {
            return buildDataLoadingWidget();
          }

          if (state is ChatListingDone) {
            final rooms = state.result.data?.rooms ?? [];
            if (rooms.isEmpty) {
              return Center(child: _buildEmptyChat());
            }
            return ListView.separated(
              controller: context.read<ChatListingCubit>().scrollController,
              physics: const BouncingScrollPhysics(),
              itemCount: rooms.length + 1,
              separatorBuilder: (BuildContext context, int index) => vGap(6.0),
              itemBuilder: (context, index) {
                final cubit = context.read<ChatListingCubit>();

                if (index < rooms.length) {
                  final room = rooms[index];
                  return _buildChatCards(context, room);
                } else {
                  return cubit.hasMoreData
                      ? fixSizeLoader(color: ColorHelper.primaryColor, size: DimensHelper.dimens_40).paddingOnly(bottom: DimensHelper.dimens_10)
                      : const SizedBox.shrink();
                }
              },
            );
          }

          if (state is ChatListingIssue) {
            return const Center(child: Text("Error loading chats"));
          }

          return const SizedBox();
        },
      ).paddingOnly(top: DimensHelper.dimens_30, left: DimensHelper.dimens_30, right: DimensHelper.dimens_30),
    );
  }

  //----chat list cards--------
  _buildChatCards(BuildContext context,Rooms room){
    return Column(
      children: [
        ListTile(
          onTap: ()  => context.pushNamed(RoutePath.clientChatScreen, queryParameters: {
             'ticketIssue': room.userId?.fullName ?? '',
            'roomId': room.sId ?? '',
            'ticketId': room.ticketId?.sId ?? '',
            'userId': room.userId?.sId ?? '',
            'technicianId': room.technicianId?.sId ?? '',
            'adminId': room.adminId??''
          }),
          contentPadding: EdgeInsets.zero,
          dense: true,
          leading: CircleAvatar(
              backgroundColor: ColorHelper.goldColor,
              child: customAssetImage(imgName: AppImages.personIcon,
                  bgColor: ColorHelper.whiteColor,
                  height: DimensHelper.dimens_26)),
          title: Text(room.userId?.fullName??'', style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_18,
              fontWeight: FontWeight.w600,
              color: ColorHelper.greenColor)),
          subtitle: Text(room.lastMessage??'', style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_14,
              fontWeight: FontWeight.w400,
              color: ColorHelper.greyTitleText)),
          trailing: Text(formatTime(room.lastMessageAt??''), style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_12,
              fontWeight: FontWeight.w400,
              color: ColorHelper.greyTitleText)),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text('Status - ${room.status ?? ''}', style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_14,
                  fontWeight: FontWeight.w400,
                  color: ColorHelper.goldColor)),
            ),
            hGap(4.0.h),
            GestureDetector(
              onTap: () => context.pushNamed(RoutePath.clientChatScreen, queryParameters: {
                 'ticketIssue':  room.userId?.fullName ?? '',
                'roomId': room.sId ?? '',
                'ticketId': room.ticketId?.sId ?? '',
                'userId': room.userId?.sId ?? '',
                'technicianId': room.technicianId?.sId ?? '',
                'adminId': room.adminId??''
              }),
              child: Container(decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                  color: ColorHelper.primaryColor
              ),
                padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_8,vertical: DimensHelper.dimens_4),
                child: Text(AppString.viewChat,
                  style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_18,
                      fontWeight: FontWeight.bold,
                      color: ColorHelper.whiteColor),
                ),
              ),
            ),

          ],
        ),

      ],
    );
  }
  // _buildChatCards(BuildContext context, Rooms room) {
  //   return Container(
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
  //       border: Border.all(color: ColorHelper.grey200),
  //     ),
  //     padding: const EdgeInsets.all(DimensHelper.dimens_14),
  //     margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
  //     child: Column(
  //       children: [
  //         ListTile(
  //           onTap: () => context.pushNamed(RoutePath.clientChatScreen, queryParameters: {
  //             'ticketIssue': '${room.ticketId?.ticketDetails?.name ?? ''} ${room.ticketId?.ticketDetails?.code ?? ''}',
  //             'roomId': room.sId ?? '',
  //             'ticketId': room.ticketId?.sId ?? '',
  //             'userId': room.userId?.sId ?? '',
  //             'technicianId': room.technicianId?.sId ?? '',
  //             'adminId': room.adminId??''
  //           }),
  //           contentPadding: EdgeInsets.zero,
  //           dense: true,
  //           leading: customAssetImage(imgName: AppImages.personIcon),
  //           title: Text(room.technicianId?.fullname?? '',
  //               maxLines: 1,
  //               style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_18, fontWeight: FontWeight.w600, color: ColorHelper.greenColor)),
  //           subtitle: Text(room.lastMessage ?? '',
  //               style:
  //               AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_14, fontWeight: FontWeight.w400, color: ColorHelper.greyTitleText)),
  //           trailing: Text(formatTime(room.createdAt.toString() ?? ''),
  //               style:
  //               AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_12, fontWeight: FontWeight.w400, color: ColorHelper.greyTitleText)),
  //         ),
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Flexible(
  //               child: Text('Status - ${room.status ?? ''}',
  //                   style:
  //                   AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_16, fontWeight: FontWeight.w400, color: ColorHelper.goldColor)),
  //             ),
  //             hGap(6.0.h),
  //             Flexible(
  //               child: CommonButton(
  //                 toolTipMessage: AppString.viewChat,
  //                 bgColor: ColorHelper.primaryColor,
  //                 borderColor: ColorHelper.whiteColor,
  //                 borderWidth: 1.0,
  //                 onPress: () => context.pushNamed(RoutePath.clientChatScreen, queryParameters: {
  //                   'ticketIssue': '${room.ticketId?.ticketDetails?.name ?? ''} ${room.ticketId?.ticketDetails?.code ?? ''}',
  //                   'roomId': room.sId ?? '',
  //                   'ticketId': room.ticketId?.sId ?? '',
  //                   'userId': room.userId?.sId ?? '',
  //                   'technicianId': room.technicianId?.sId ?? '',
  //                   'adminId': room.adminId??''
  //                 }),
  //                 child: Text(
  //                   AppString.viewChat,
  //                   style:
  //                   AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_18, fontWeight: FontWeight.bold, color: ColorHelper.whiteColor),
  //                 ),
  //                 // buttonText: AppString.goToDashboard,
  //               ),
  //             ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }

}

_buildEmptyChat() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    mainAxisSize: MainAxisSize.min,
    children: [
      vGap(10.0.h),
      customAssetImage(imgName: AppImages.emptyTicketIcon, height: 20.0.h, width: double.maxFinite, boxFit: BoxFit.contain),
      vGap(2.0.h),
      Text(AppString.emptyChatText,
          textAlign: TextAlign.center,
          style: AppTextStyles().nunitoSansTextStyle(fontSize: FontHelper.size_18, fontWeight: FontWeight.w500, color: ColorHelper.greyTitleText)),
    ],
  );
}


// class ChatPage extends StatelessWidget {
//   ChatPage({super.key});
//
//   TextEditingController describeController = TextEditingController();
//
//   final FocusNode describeFocusNode = FocusNode();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _buildMain(),
//     );
//   }
//
//   //-------main body-----
//   _buildMain(){
//     return ListView(
//       children: [
//         vGap(2.0.h),
//         ListView.separated(
//           itemCount: 8,
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           separatorBuilder: (BuildContext context, int index) => vGap(DimensHelper.dimens_12),
//           itemBuilder: (BuildContext context, int index) {
//             return _buildChatCards(context);
//           },
//         ),
//         vGap(4.0.h),
//       ],
//     ).paddingSymmetric(horizontal:DimensHelper.dimens_30);
//   }
//
//   //----chat list cards--------
//   _buildChatCards(BuildContext context){
//     return Column(
//       children: [
//         ListTile(
//           onTap: ()  => context.pushNamed(RoutePath.clientChatPage),
//           contentPadding: EdgeInsets.zero,
//           dense: true,
//           leading: CircleAvatar(
//               backgroundColor: ColorHelper.goldColor,
//               child: customAssetImage(imgName: AppImages.personIcon,
//                   bgColor: ColorHelper.whiteColor,
//                   height: DimensHelper.dimens_26)),
//           title: Text('John K.', style: AppTextStyles().nunitoSansTextStyle(
//               fontSize: FontHelper.size_18,
//               fontWeight: FontWeight.w600,
//               color: ColorHelper.greenColor)),
//           subtitle: Text('Sea Breeze – Lagoon 42', style: AppTextStyles().nunitoSansTextStyle(
//               fontSize: FontHelper.size_14,
//               fontWeight: FontWeight.w400,
//               color: ColorHelper.greyTitleText)),
//           trailing: Text('4:02am', style: AppTextStyles().nunitoSansTextStyle(
//               fontSize: FontHelper.size_12,
//               fontWeight: FontWeight.w400,
//               color: ColorHelper.greyTitleText)),
//         ),
//
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Expanded(
//               child: Text('Issue resolved. Thanks!', style: AppTextStyles().nunitoSansTextStyle(
//                   fontSize: FontHelper.size_14,
//                   fontWeight: FontWeight.w400,
//                   color: ColorHelper.goldColor)),
//             ),
//             hGap(4.0.h),
//             GestureDetector(
//               onTap: () => context.pushNamed(RoutePath.clientChatPage),
//               child: Container(decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
//                 color: ColorHelper.primaryColor
//               ),
//               padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_8,vertical: DimensHelper.dimens_4),
//               child: Text(AppString.viewChat,
//                 style: AppTextStyles().nunitoSansTextStyle(
//                     fontSize: FontHelper.size_18,
//                     fontWeight: FontWeight.bold,
//                     color: ColorHelper.whiteColor),
//               ),
//               ),
//             ),
//
//           ],
//         ),
//
//       ],
//     );
//   }
// }
