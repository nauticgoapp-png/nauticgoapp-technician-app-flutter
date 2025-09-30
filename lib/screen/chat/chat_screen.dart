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
                      ? fixSizeLoader(color: ColorHelper.primaryColor, size: DimensHelper.dimens_30).paddingOnly(bottom: DimensHelper.dimens_10)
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
      ).paddingOnly(top: DimensHelper.dimens_20, left: DimensHelper.dimens_20, right: DimensHelper.dimens_30),
    );
  }

  //----chat list cards--------
  _buildChatCards(BuildContext context,Rooms room){
      return GestureDetector(
        onTap: ()  => context.pushNamed(RoutePath.clientChatScreen, queryParameters: {
          'ticketIssue': room.userId?.fullName ?? '',
          'roomId': room.sId ?? '',
          'ticketId': room.ticketId?.sId ?? '',
          'userId': room.userId?.sId ?? '',
          'technicianId': room.technicianId?.sId ?? '',
          'adminId': room.adminId??''
        }),
        child: Container(
         padding: const EdgeInsets.only(left: DimensHelper.dimens_12, right: DimensHelper.dimens_12, bottom: DimensHelper.dimens_12),
        decoration: BoxDecoration(
          color: ColorHelper.whiteColor,
          borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
          border: Border.all(color: ColorHelper.greyColor.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            room.ticketId?.ticketDetails?.name.toString() == 'null'
                ? const SizedBox.shrink()
                : Align(
                    alignment: Alignment.topRight,
                  child: Card(
                              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(DimensHelper.dimens_8),
                     bottomRight: Radius.circular(DimensHelper.dimens_8),
                  ),
                              ),

                    child:
                      Text(room.isSOS == true  ? "# SOS - ${room.sosId.toString().substring(0,5)??'_'}"
                    : '# ${room.ticketId?.ticketDetails?.name??''} - ''${room.ticketId?.ticketDetails?.code??''}',
                    style: AppTextStyles().nunitoSansTextStyle(
                        fontSize: FontHelper.size_14,
                        fontWeight: FontWeight.w600,
                        color: ColorHelper.greenColor)).paddingAll(6.0),
                  ),
                ),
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
              title: Text(room.userId?.fullName??'',
                  style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w600,
                  color: ColorHelper.greenColor)),
              subtitle: room.lastMessage.toString() == 'null' ? const SizedBox.shrink() : Text(room.lastMessage??'', style: AppTextStyles().nunitoSansTextStyle(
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

            // const Divider(),
          ],
        ),
            ),
      );
  }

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
