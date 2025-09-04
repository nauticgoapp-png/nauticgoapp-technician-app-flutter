import 'package:technician/common%20/cancel_plan_bottom_sheet.dart';
import 'package:technician/common%20/declined_sheet.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_accept_declined_cubit/ticket_accept_declined_cubit.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_details/ticket_detail_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/date_convertor.dart';
import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';


class AcceptDeclinedJobScreen extends StatefulWidget {
  final String? ticketId;

  const AcceptDeclinedJobScreen({super.key, this.ticketId});

  @override
  State<AcceptDeclinedJobScreen> createState() => _AcceptDeclinedJobScreenState();
}

class _AcceptDeclinedJobScreenState extends State<AcceptDeclinedJobScreen> {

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
              title: AppString.acceptDeclineJob,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor),
            )),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: _buildHandleSubmit(),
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
            AppString.acceptDeclineJobSub,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor),
          ),
          vGap(2.0.h),
          _buildReview(),
          vGap(4.0.h),
          Text(
            AppString.summary,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor),
          ),
          vGap(2.0.h),
          _buildIssueDetail(),
          vGap(20.0.h),
        ],
      ).paddingAll(DimensHelper.dimens_30),
    );
  }

  //------ build accept and declined ----

  _buildHandleSubmit() {
    return BlocProvider(
        create: (context) => TicketAcceptDeclinedCubit(),
        child: BlocBuilder<TicketAcceptDeclinedCubit, TicketAcceptDeclinedState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CommonButton(
                  toolTipMessage: AppString.acceptJob,
                  bgColor: ColorHelper.whiteColor,
                  borderColor: ColorHelper.goldColor,
                  borderWidth: 1.0,
                  onPress: () {
                    context.read<TicketAcceptDeclinedCubit>().acceptAndDeclinedModule(
                        context: context,
                        id: widget.ticketId,
                      objectValue: {"isAccepted": true}
                    );
                  },
                  // _showConfirmPaySheet(context),
                  child: state is TicketAcceptDeclinedWaiting
                      ? fixSizeLoader(color: ColorHelper.goldColor)
                      : Text(AppString.acceptJob,
                    style: AppTextStyles().nunitoSansTextStyle(
                        fontSize: FontHelper.size_18,
                        fontWeight: FontWeight.bold,
                        color: ColorHelper.goldColor),
                  ),
                  // buttonText: AppString.goToDashboard,

                ),
                vGap(2.0.h),
                CommonButton(
                  toolTipMessage: AppString.declineJob,
                  bgColor: ColorHelper.primaryColor,
                  onPress: () => _showSubmitRequestSheet(context, widget.ticketId),
                  buttonText: AppString.declineJob,
                ),
                vGap(2.0.h),
              ],
            );
          },
        )
    ).paddingSymmetric(horizontal: DimensHelper.dimens_30);
  }

  //--------info summary-------

  _buildReview() {
    return BlocBuilder<TicketDetailCubit, TicketDetailState>(
      builder: (context, state) {
        if (state is TicketDetailWaiting) {
          return shimmerPlaceholder();
        } else if (state is TicketDetailSuccess) {
          return Column(
            children: [
              buildInfoTile(
                iconPath: AppImages.assignIcon,
                title: "Assigned Time",
                subtitle: formatDateWithTime(state.dataResponse?.data?.ticketAssignedTime ?? ''),
              ),
              vGap(2.0.h),
              buildInfoTile(
                iconPath: AppImages.timeIcon,
                title: "Response Due In",
                subtitle: formatDueTime(state.dataResponse?.data?.ticketAssignedTime ?? ''),
              ),
              vGap(2.0.h),
              buildInfoTile(
                iconPath: AppImages.statusGoldIcon,
                title: "Current Status",
                subtitle: state.dataResponse?.data?.ticketStatus ?? '',
              ),

            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }


  Widget buildInfoTile({
    required String iconPath,
    required String title,
    required String subtitle,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: ColorHelper.whiteColor,
        boxShadow: const [
          BoxShadow(
            blurRadius: 4,
            offset: Offset(0.0, 2.0),
            color: ColorHelper.grey300,
          )
        ],
      ),
      child: Column(
        children: [
          ListTile(
            dense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: DimensHelper.dimens_10,
            ),
            leading: Image.asset(iconPath, width: 6.0.w),
            title: titleWidget(text: title),
            subtitle: subTitleWidget(subText: subtitle),
          ),
        ],
      ),
    );
  }


  //--------_buildIssueDetail-------

  _buildIssueDetail() {
    return BlocBuilder<TicketDetailCubit, TicketDetailState>(
      builder: (context, state) {
        if (state is TicketDetailWaiting) {
          return shimmerPlaceholder(width: double.maxFinite, height: 20.0.h);
        } else if (state is TicketDetailSuccess) {
          return Container(
            width: double.maxFinite,
            decoration: BoxDecoration(
                color: ColorHelper.whiteColor,
                borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                boxShadow: const [
                  BoxShadow(
                      blurRadius: 4,
                      offset: Offset(0.0, 2.0),
                      color: ColorHelper.grey300
                  )
                ]
            ),
            padding: const EdgeInsets.all(DimensHelper.dimens_14),
            margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                vGap(1.0.h),
                titleWidget(text: "Client"),
                subTitleWidget(subText: state.dataResponse?.data?.clientInfo?.fullName ?? ''),
                vGap(1.0.h),
                titleWidget(text: 'Urgency'),
                subTitleWidget(subText: state.dataResponse?.data?.reportDetails?.urgencyLevel ?? ''),
                vGap(1.0.h),
                titleWidget(text: 'Boat'),
                subTitleWidget(subText: state.dataResponse?.data?.vesselInfo?.boatType ?? ''),
                vGap(1.0.h),
                titleWidget(text: 'Description'),
                subTitleWidget(subText: state.dataResponse?.data?.reportDetails?.description ?? ''),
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
      Text(subTitle ?? '0.00',
        style: subStyle ?? AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_14,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor),
      ),
    ],
  ).paddingOnly(bottom: DimensHelper.dimens_14);
}


//-------submit req sheet here------


_showSubmitRequestSheet(BuildContext context, ticketId) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => DeclinedTicketSheet(ticketId: ticketId ?? '', context: context),
  ).then((result){if (result == true) {WidgetsBinding.instance.addPostFrameCallback((_) => Navigator.of(context).pop(true));
  }});

}
