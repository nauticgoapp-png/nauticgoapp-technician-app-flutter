import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/logic/cubits/dashboard_cubit/home_cubit/assigned_job_cubit.dart';
import 'package:technician/logic/cubits/dashboard_cubit/home_cubit/matrix_cubit.dart';
import 'package:technician/logic/cubits/dashboard_cubit/home_cubit/matrix_state.dart';
import 'package:technician/services/location_service/location_cubit.dart';
import 'package:technician/services/push_notification/notification_service.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/home_widget/home_assigned_job_loading.dart';
import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';
import 'assign_job_card.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {

    WidgetsBinding.instance.addPostFrameCallback((stamp) {
      context.read<MatrixCubit>().fetchHomeMatrix(context);
      context.read<AssignedJobCubit>().fetchHomeAssignJob();
      context.read<LocationCubit>().getCurrentLocation(context: context);


    });
    token();
    super.initState();
  }

  bool isSwitched = false;

  var tokenOk = '';
  token() async {
    tokenOk = await PushNotification().getDeviceToken();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(DimensHelper.dimens_30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [


              BlocBuilder<MatrixCubit, MatrixState>(
                builder: (context, state) {
                  if (state is MatrixLoading) {
                    return const ShimmerCardLoader();
                  }
                  else if (state is MatrixSuccess) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(child: _buildCard(
                          // title: ,
                          subtitle: '${state.responseData.data?.assignedTicketCount.toString()} ${AppString.todayTicketSub}',
                        )),
                        hGap(8.0.w),
                        Flexible(child: _buildCard(
                          title: AppString.unpaidInvoices,
                          subtitle: '€ ${state.responseData.data?.totalUnpaidAmount.toString()??'_'}',
                         )),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),

              vGap(2.0.h),

              Row(
                children: [
                  Expanded(child: CommonButton(
                    bgColor: !isSwitched ? ColorHelper.goldColor : ColorHelper.whiteColor,
                    borderColor:  !isSwitched ? ColorHelper.whiteColor : ColorHelper.emptyGrayColor,
                    borderWidth: 1.0,
                    onPress: () => setState(() {
                        isSwitched = false;
                        WidgetsBinding.instance.addPostFrameCallback((_) =>  context.read<AssignedJobCubit>().fetchHomeAssignJob());
                      }),
                    child: Text(AppString.assignedJobs,
                      style: AppTextStyles().nunitoSansTextStyle(
                          fontSize: FontHelper.size_14,
                          fontWeight: FontWeight.w700,
                          color: !isSwitched ? ColorHelper.whiteColor : ColorHelper.emptyGrayColor),
                    ),
                  ),
                  ),
                  hGap(3.0.w),
                  Expanded(child: CommonButton(
                      bgColor: isSwitched ? ColorHelper.goldColor : ColorHelper.whiteColor,
                      borderColor:  isSwitched ? ColorHelper.whiteColor : ColorHelper.emptyGrayColor,
                      borderWidth: 1.0,
                    onPress: () => setState(() {
                       isSwitched = true;
                      WidgetsBinding.instance.addPostFrameCallback((_) =>  context.read<AssignedJobCubit>().fetchHomeAssignSos());
                    }),
                    child: Text(AppString.assignedSos,
                      style: AppTextStyles().nunitoSansTextStyle(
                          fontSize: FontHelper.size_14,
                          fontWeight: FontWeight.w700,
                          color:  isSwitched ? ColorHelper.whiteColor : ColorHelper.emptyGrayColor),
                    ),
                  ),
                  ),

                ],
              ),

              vGap(2.0.h),

              Text(AppString.assignedJobs,
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w700,
                    color: ColorHelper.primaryColor),
              ),

              vGap(2.0.h),

              !isSwitched ?
              BlocBuilder<AssignedJobCubit, AssignedJobState>(
                builder: (context, state) {
                  if(state is AssignedJobLoading){return const AssignJobCardShimmer();}
                  else if(state is AssignedJobSuccess) {
                    return ListView.separated(
                      itemCount: state.assignedResponse.data?.assignedTicketList?.length ??0,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (BuildContext context, int index) => vGap(4.0.h),
                      itemBuilder: (BuildContext context, int index) {
                        var valueIdx = state.assignedResponse.data?.assignedTicketList?[index];
                        var id = valueIdx?.ticketId??'';
                        return GestureDetector(
                          onTap: () {},
                          child: AssignJobCard(
                              vessel: valueIdx?.vesselName??'',
                              id: valueIdx?.formatTicketInfo??'',
                              issueCategory:valueIdx?.issueCategoryName??'',
                              client:valueIdx?.clientName??'',
                              location: '${valueIdx?.formattedLatLng?.latDms??''} ${valueIdx?.formattedLatLng?.longDms??''}'  ,
                              onEdit: () => print("Edit tapped"),
                              fallBack: () => context.pushNamed(RoutePath.ticketViewDetail,  queryParameters: {'ticketId': id}),
                              cardClick: () => context.pushNamed(RoutePath.ticketViewDetail,  queryParameters: {'ticketId': id}),
                              onDelete: () => print("Delete tapped")
                          ),
                        );
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              )
              :
              BlocBuilder<AssignedJobCubit, AssignedJobState>(
                builder: (context, state) {
                  if(state is AssignedSosLoading){return const AssignJobCardShimmer();}
                  else if(state is AssignedSosDone) {
                    return ListView.separated(
                       itemCount: state.response.data?.sosList?.length??0,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (BuildContext context, int index) => vGap(4.0.h),
                      itemBuilder: (BuildContext context, int index) {
                        var valueIdx = state.response.data?.sosList?[index];
                        // var id = valueIdx.sosId??'';
                        return GestureDetector(
                          onTap: () {
                            StorageHelper().setClientLat(valueIdx?.location?.coordinates?.latitude.toString()??'');
                            StorageHelper().setClientLong(valueIdx?.location?.coordinates?.longitude.toString()??'');
                            StorageHelper().setTicketId(valueIdx?.sosId.toString()??'');
                              context.pushNamed(RoutePath.navigateToLocationScreen, queryParameters: {'screenType': 'sos'});
                          },
                          child:
                          AbsorbPointer(
                            child: AssignJobCard(
                                vessel: '',
                                id: '#SOS - ${valueIdx?.sosId?.substring(0,6)??''}',
                                issueCategory:'',
                                client:valueIdx?.client?.name??'',
                                location: '${valueIdx?.location?.coordinates?.latitude??''} ${valueIdx?.location?.coordinates?.longitude??''}'  ,
                                onEdit: () => print("Edit tapped"),
                                fallBack: () {},
                                // => context.pushNamed(RoutePath.ticketViewDetail,  queryParameters: {'ticketId': id}),
                                cardClick: (){},
                                // => context.pushNamed(RoutePath.ticketViewDetail,  queryParameters: {'ticketId': id}),
                                onDelete: () => print("Delete tapped")
                            ),
                          ),
                        );
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              )


            ],
          )
        // .paddingSymmetric(horizontal: DimensHelper.dimens_30),
      ),
    );
  }

  //--------build card widget-----
  _buildCard({title, subtitle}) {
    return Container(
      padding: const EdgeInsets.all(DimensHelper.dimens_10),
      // margin: EdgeInsets.symmetric(horizontal: DimensHelper.dimens_30),
      width: 50.0.w,
      decoration: BoxDecoration(
          color: ColorHelper.whiteColor,
          borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
          // border: Border.all(color: ColorHelper.goldColor),
          boxShadow: [ BoxShadow(
              color: Colors.black.withOpacity(0.14),
              blurRadius: 4.0,
              offset: const Offset(0.0, 0.0)
          )
          ]
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title ?? AppString.todayTicket,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_14,
                fontWeight: FontWeight.w500,
                color: ColorHelper.greyTitleText),
          ),
          vGap(0.5.h),
          Text(subtitle ?? AppString.todayTicketSub,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor),
          ),
        ],
      ),

    );
  }
}









