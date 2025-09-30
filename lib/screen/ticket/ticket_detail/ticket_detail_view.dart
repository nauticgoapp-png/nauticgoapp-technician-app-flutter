import 'package:flutter/cupertino.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_details/ticket_detail_cubit.dart';
import 'package:technician/widget/single_image.dart';
 import 'package:technician/services/location_service/location_cubit.dart';
import 'package:technician/services/location_service/location_cubit_state.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/date_convertor.dart';
import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';


class TicketViewDetail extends StatefulWidget {
  final String? ticketId;

  const TicketViewDetail({super.key, this.ticketId});

  @override
  State<TicketViewDetail> createState() => _TicketViewDetailState();
}

class _TicketViewDetailState extends State<TicketViewDetail> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<TicketDetailCubit>().ticketDetailCaller(ticketId: widget.ticketId ?? ''));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(0.0, 5.0.h),
            child: buildAppBar(context: context,
              title: AppString.ticketInfo,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor),
            )),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: _buildSubmitButton(),
        body: _buildMainBody()
    );
  }

  //------main - body --------
  _buildMainBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppString.ticketInfoSub,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor),
          ),
          vGap(2.0.h),

          Text(
            AppString.clientInfo,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor),
          ),

          _buildInfoSummary(),
          vGap(2.0.h),

          Text(
            AppString.vessel,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor),
          ),
          _buildTechInfo(),
          vGap(2.0.h),
          Text(
            AppString.issueDetails,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor),
          ),
          vGap(2.0.h),
          _buildIssueDetail(),
          vGap(14.0.h),
        ],
      ).paddingAll(DimensHelper.dimens_30),
    );
  }

  //--------info summary-------

  _buildInfoSummary() {
    return BlocBuilder<TicketDetailCubit, TicketDetailState>(
      builder: (context, state) {
        if (state is TicketDetailWaiting) {
          return shimmerPlaceholder(width: double.maxFinite, height: 20.0.h);
        }
        else if (state is TicketDetailSuccess) {
          StorageHelper().setClientId(state.dataResponse?.data?.clientInfo?.clientId??'');
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
              border: Border.all(color: ColorHelper.grey200),
            ),
            padding: const EdgeInsets.all(DimensHelper.dimens_14),
            margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // vGap(1.0.h),
                comTile(
                    icon: AppImages.personIcon,
                    h: 26.0,
                    text: "Name", subText: state.dataResponse?.data?.clientInfo?.fullName ?? ''),
                // comTile(
                //     icon: AppImages.emailFileIcon,
                //     h: 22.0,
                //     text: 'Email Address', subText: state.dataResponse?.data?.clientInfo?.email ?? ''),
                // comTile(
                //     icon: AppImages.phoneIcon,
                //     h: 26.0,
                //     text: 'Contact Number', subText: state.dataResponse?.data?.clientInfo?.phoneNumber ?? '')

                commonIconButton(
                    onPressed: () {
                      context.pushNamed(RoutePath.clientChatScreen, queryParameters: {
                        'ticketIssue':state.dataResponse?.data?.clientInfo?.fullName??'',
                        'roomId': state.dataResponse?.data?.clientRoomId??'',
                        'ticketId': state.dataResponse?.data?.ticketId??'',
                        'userId': state.dataResponse?.data?.clientInfo?.clientId??'',
                        'technicianId': StorageHelper().getUserId()??'',
                        'adminId': ''
                      });
                    },
                    icon: CupertinoIcons.chat_bubble_text,
                    isBorder: "1",
                    iconColor: ColorHelper.primaryColor,
                    buttonWidget: Text(
                      'chat with client',
                      style: AppTextStyles()
                          .nunitoSansTextStyle(fontSize: FontHelper.size_14, fontWeight: FontWeight.w700, color: ColorHelper.primaryColor),
                    )),


              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  //--------_buildIssueDetail-------
  _buildIssueDetail() {
    return BlocBuilder<TicketDetailCubit, TicketDetailState>(
        builder: (context, state) {
          if (state is TicketDetailWaiting) {
            return shimmerPlaceholder(width: double.maxFinite, height: 20.0.h);
          }
          else if (state is TicketDetailSuccess) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                border: Border.all(color: ColorHelper.grey200),
              ),
              padding: const EdgeInsets.all(DimensHelper.dimens_14),
              margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  vGap(1.0.h),
                  titleWidget(text: "Reported"),
                  subTitleWidget(subText: formatDateWithTime(state.dataResponse?.data?.reportDetails?.createdAt ?? '')),
                  vGap(1.0.h),
                  titleWidget(text: 'Urgency'),
                  subTitleWidget(subText: state.dataResponse?.data?.reportDetails?.urgencyLevel ?? ''),
                  vGap(1.0.h),
                  titleWidget(text: 'Description'),
                  subTitleWidget(subText: state.dataResponse?.data?.reportDetails?.description ?? ''),
                  vGap(1.0.h),
                  titleWidget(text: 'Attachments'),
                  vGap(1.0.h),
                  _buildAttachments(),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        }
    );
  }

  //-------attachments---------

  _buildAttachments() {
    return SizedBox(
      height: DimensHelper.dimens_100,
      child: BlocBuilder<TicketDetailCubit, TicketDetailState>(
        builder: (context, state) {
          if (state is TicketDetailWaiting) {}
          else if (state is TicketDetailError) {}
          else if (state is TicketDetailSuccess) {
            return ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: state.dataResponse?.data?.reportDetails?.attachments?.length ?? 0,
                separatorBuilder: (_, __) => SizedBox(width: 4.0.w),
                itemBuilder: (context, index) =>
                    GestureDetector(
                      onTap: () =>
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ImagePreviewScreen(imageUrl:  state.dataResponse?.data?.reportDetails?.attachments?[index].url ?? ''),
                            ),
                          ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
                        child: customNetworkImage(
                            width: 20.0.w,
                            fit: BoxFit.cover,
                            imgUrl: state.dataResponse?.data?.reportDetails?.attachments?[index].url ?? '',
                            loadingWidget: imageLoadingEffect(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10.0)),
                            )
                        ),
                      ),
                    ));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }


//---------technician Info-------
  _buildTechInfo() {
    return BlocBuilder<TicketDetailCubit, TicketDetailState>(
      builder: (context, state) {
        if (state is TicketDetailWaiting) {
          return shimmerPlaceholder(width: double.maxFinite, height: 20.0.h);
        }
        else if (state is TicketDetailSuccess) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
              border: Border.all(color: ColorHelper.grey200),
            ),
            padding: const EdgeInsets.all(DimensHelper.dimens_20),
            margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          infoContent(subTitle: state.dataResponse?.data?.vesselInfo?.name ?? ''),
                          vGap(1.0.h),
                          infoContent(title: 'Yatch Make', subTitle: state.dataResponse?.data?.vesselInfo?.yatchMake ?? ''),
                        ],
                      ),
                    ),
                    hGap(2.0.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          infoContent(title: 'Type', subTitle: state.dataResponse?.data?.vesselInfo?.boatType ?? ''),
                          vGap(1.0.h),
                          infoContent(title: 'Map Link', subTitle: 'Open Map'),
                        ],
                      ),
                    ),
                  ],
                ),

                vGap(2.0.h),


                opnMapButton(
                  context: context,
          ticket : widget.ticketId,
          lat : state.dataResponse?.data?.vesselInfo?.unformatLatLngData?.latitude.toString(),
          long: state.dataResponse?.data?.vesselInfo?.unformatLatLngData?.longitude.toString(),
                )

              ],
            ),

          );
        }
        return const SizedBox.shrink();
      },
    );
  }


  //---- build button----

  _buildSubmitButton() {
    return BlocBuilder<TicketDetailCubit, TicketDetailState>(
      builder: (context, state) {
        if (state is TicketDetailWaiting) {
          return shimmerPlaceholder(width: double.maxFinite, height: 10.0.h);
        } else if (state is TicketDetailSuccess) {
          return
            state.dataResponse?.data?.ticketStatus?.toLowerCase() == 'completed' ?
               const  SizedBox.shrink() :
            Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              state.dataResponse?.data?.reportDetails?.isAccepted == true ?
              CommonButton(
                toolTipMessage: AppString.serviceStatus,
                bgColor: ColorHelper.whiteColor,
                borderColor: ColorHelper.goldColor,
                borderWidth: 1.0,
                onPress: () => context.pushNamed(RoutePath.serviceStatusScreen, queryParameters: {'ticketId': widget.ticketId}).then((result){
                  context.read<TicketDetailCubit>().ticketDetailCaller(ticketId: widget.ticketId ?? '');
                }),

                child: Text(AppString.serviceStatus,
                  style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_18,
                      fontWeight: FontWeight.bold,
                      color: ColorHelper.goldColor),
                ),
              ):
              state.dataResponse?.data?.reportDetails?.isDeclined == true ?
              CommonButton(
                toolTipMessage: 'Ticket is declined yet.',
                bgColor: ColorHelper.whiteColor,
                borderColor: ColorHelper.goldColor,
                borderWidth: 1.0,
                onPress: (){},
                child: Text('Ticket is declined yet.',
                  style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_18,
                      fontWeight: FontWeight.bold,
                      color: ColorHelper.goldColor),
                ),
              ):
              CommonButton(
                toolTipMessage: AppString.accept,
                bgColor: ColorHelper.whiteColor,
                borderColor: ColorHelper.goldColor,
                borderWidth: 1.0,
                onPress: () => context.pushNamed(RoutePath.acceptDeclinedJobScreen,
                    queryParameters: {'ticketId': widget.ticketId, 'ticketStatus': ''}).then((result){
                  context.read<TicketDetailCubit>().ticketDetailCaller(ticketId: widget.ticketId ?? '');
                }),

                child: Text(AppString.accept,
                  style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_18,
                      fontWeight: FontWeight.bold,
                      color: ColorHelper.goldColor),
                ),
              ),




              // vGap(2.0.h),
              // _navigateToMap(context: context),
              // CommonButton(
              //   toolTipMessage: AppString.navigate,
              //   bgColor: ColorHelper.primaryColor,
              //   onPress: () => context.pushNamed(RoutePath.navigateToLocationScreen),
              //   // onPress: () => context.pushNamed(RoutePath.serviceStatusScreen, queryParameters: {'ticketId': widget.ticketId}),
              //   buttonText: AppString.navigate,
              // ),
              vGap(2.0.h),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    ).paddingSymmetric(horizontal: DimensHelper.dimens_30);
  }

}

comTile({String? text, subText, icon, h}) {
  return ListTile(
    contentPadding: EdgeInsets.zero,
    leading: customAssetImage(imgName: icon, height: h ?? 3.0.h),
    title: titleWidget(text: text),
    subtitle: subTitleWidget(subText: subText),
  );
}


Widget titleWidget({String? text}) {
  return Text(
    text ?? AppString.vesselName,
    style: AppTextStyles().nunitoSansTextStyle(
        fontSize: FontHelper.size_14,
        height: 0.2.h,
        fontWeight: FontWeight.w400,
        color: ColorHelper.greyTitleText),
  );
}

Widget subTitleWidget({String? subText}) {
  return Text(
    subText ?? 'Ion Spirit – Bavaria Cruiser 46',
    style: AppTextStyles().nunitoSansTextStyle(
        fontSize: FontHelper.size_16,
        fontWeight: FontWeight.w700,
        color: ColorHelper.primaryColor),
  );
}

Widget infoContent({String? title, subTitle}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title ?? "Name",
        style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_14,
            fontWeight: FontWeight.w400,
            color: ColorHelper.greyTitleText),
      ),

      Text(subTitle ?? "George Petros",
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w700,
            color: ColorHelper.primaryColor),
      ),
    ],
  );
}

Widget etsText({title, titleStyle, subTitle, subStyle}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title ?? 'Service Fee',
        style: titleStyle ?? AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_14,
            fontWeight: FontWeight.w500,
            color: ColorHelper.goldColor),
      ),
      Text(subTitle ?? '00.00',
        style: subStyle ?? AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_14,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor),
      ),
    ],
  ).paddingOnly(bottom: DimensHelper.dimens_14);
}


_navigateToMap({required BuildContext context}) {
  return BlocProvider(
    create: (context) => LocationCubit(),
    child: BlocBuilder<LocationCubit, LocationState>(
      builder: (context, state) {
        if (state is LocationLoaded) {}
        return state is LocationLoading ? fixSizeLoader(color: ColorHelper.primaryColor, size: DimensHelper.dimens_40) : CommonButton(
          toolTipMessage: AppString.navigate,
          bgColor: ColorHelper.primaryColor,
          onPress: () => context.read<LocationCubit>().getCurrentLocation(context: context),
          buttonText: AppString.navigate,
        );
      },
    ),
  );
}