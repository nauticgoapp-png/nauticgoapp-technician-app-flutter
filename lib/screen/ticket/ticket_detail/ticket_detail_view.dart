// import 'package:maps_launcher/maps_launcher.dart';
import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_details/ticket_detail_cubit.dart';
import 'package:technician/model/ticket_model/assign_ticket_detail_model.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/utils/toast_message.dart';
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
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CommonButton(
              toolTipMessage: AppString.accept,
              bgColor: ColorHelper.whiteColor,
              borderColor: ColorHelper.goldColor,
              borderWidth: 1.0,
              onPress: () => context.pushNamed(RoutePath.acceptDeclinedJobScreen, queryParameters: {'ticketId': widget.ticketId}),
              // context.pushNamed(RoutePath.serviceStatusScreen),
              // _showConfirmPaySheet(context),
              child: Text(AppString.accept,
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_18,
                    fontWeight: FontWeight.bold,
                    color: ColorHelper.goldColor),
              ),
              // buttonText: AppString.goToDashboard,

            ),
            vGap(2.0.h),
            CommonButton(
              toolTipMessage: AppString.navigate,
              bgColor: ColorHelper.primaryColor,
              onPress: () => context.pushNamed(RoutePath.serviceStatusScreen, queryParameters: {'ticketId': widget.ticketId} ),
              buttonText: AppString.navigate,
            ),
            vGap(2.0.h),
          ],
        ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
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
                comTile(
                    icon: AppImages.emailFileIcon,
                    h: 22.0,
                    text: 'Email Address', subText: state.dataResponse?.data?.clientInfo?.email ?? ''),
                comTile(
                    icon: AppImages.phoneIcon,
                    h: 26.0,
                    text: 'Contact Number', subText: state.dataResponse?.data?.clientInfo?.phone ?? '')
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
                  subTitleWidget(subText: state.dataResponse?.data?.reportDetails?.createdAt ?? ''),
                  vGap(1.0.h),
                  titleWidget(text: 'Urgency'),
                  subTitleWidget(subText: state.dataResponse?.data?.reportDetails?.urgencyLevel ?? ''),
                  vGap(1.0.h),
                  titleWidget(text: 'Description'),
                  subTitleWidget(subText: state.dataResponse?.data?.reportDetails?.description ?? ''),
                  vGap(1.0.h),
                  titleWidget(text: 'Attachments'),
                  vGap(1.0.h),
                  _buildAttachments(attachments: state.dataResponse?.data?.reportDetails?.attachments ?? []),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        }
    );
  }

  //-------attachments---------
  _buildAttachments({List<Attachments>? attachments}) {
    return SizedBox(
      height: DimensHelper.dimens_120,
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: attachments?.length ?? 0,
          // padding: EdgeInsets.symmetric(horizontal: 16),
          separatorBuilder: (_, __) => SizedBox(width: 4.0.w),
          itemBuilder: (context, index) =>
              ClipRRect(
                borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
                child: customAssetImage(
                  imgName: AppImages.tempImg,
                ),
              )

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
                onPressed: () {
                  setState(() => toastMessage("In_progress...", color: ColorHelper.unusedColor, position: DelightSnackbarPosition.top));
                  // MapsLauncher.launchCoordinates(
                  //     state?.unformatLatLngData?.latitude??0.0,
                  //     state?.unformatLatLngData?.longitude??0.0,
                  //     "label");
                },
              )

            ],
          ),

        );
      }
      return const SizedBox.shrink();
      },
    );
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
      Text(subTitle ?? '100.00',
        style: subStyle ?? AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_14,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor),
      ),
    ],
  ).paddingOnly(bottom: DimensHelper.dimens_14);
}

