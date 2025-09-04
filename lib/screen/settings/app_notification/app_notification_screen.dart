import 'package:technician/logic/cubits/setting_cubit/notification_log/notification_log_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/date_convertor.dart';
import 'package:technician/widget/home_widget/home_assigned_job_loading.dart';

class AppNotificationScreen extends StatefulWidget {
  const AppNotificationScreen({super.key});

  @override
  State<AppNotificationScreen> createState() => _AppNotificationScreenState();
}

class _AppNotificationScreenState extends State<AppNotificationScreen> {
  @override
  void initState() {
    // TODO: implement initState
    context.read<NotificationLogCubit>().notificationLog();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(0.0, 5.0.h),
            child: buildAppBar(context: context,
              title: AppString.appNotifications,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor),
            )),
        body: _buildMainBody()

      // _buildMainBody()
    );
  }

  //------main - body --------
  _buildMainBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppString.appNotificationsSub,
          style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w400,
              color: ColorHelper.primaryColor),
        ),

        Expanded(
          child: BlocBuilder<NotificationLogCubit, NotificationLogState>(
            builder: (context, state) {
              if(state is NotificationLogWait){
                return const AssignJobCardShimmer();
              }
              else if(state is NotificationLogIssue){
                return Center(child: _notificationNotFound());
              }
              else if(state is NotificationLogDone){
                return
                  state.data.data?.length == 0
                 ? Center(child: _notificationNotFound())
                 : ListView.separated(
                    separatorBuilder: (context, index) => const SizedBox(),
                    itemCount: state.data.data?.length??0,
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      var idx = state.data.data?[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            leading: CircleAvatar(
                              backgroundColor: ColorHelper.textFieldFillColor,
                              child: customAssetImage(
                                bgColor: ColorHelper.goldColor,
                                imgName: AppImages.bellIcon,
                                height: DimensHelper.dimens_24,
                              ),
                            ),
                            title: Text(idx?.title??'',
                            // title: Text('Payment confirmed for INV-3421.',
                              style: AppTextStyles().nunitoSansTextStyle(
                                  fontSize: FontHelper.size_12,
                                  fontWeight: FontWeight.w500,
                                  color: ColorHelper.primaryColor),

                            ),
                            subtitle: Text(formatTime(idx?.createdAt??'') ,
                              style: AppTextStyles().nunitoSansTextStyle(
                                  fontSize: FontHelper.size_12,
                                  fontWeight: FontWeight.w500,
                                  color: ColorHelper.greyTitleText),

                            ),
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          const Divider()
                        ],
                      );
                    }
                );
              }else{
                return const SizedBox.shrink();
              }
            },
          ),
        ),


      ],
    ).paddingAll(DimensHelper.dimens_30);
  }

  ///--------------empty notification widget------

  _notificationNotFound() {
    return customAssetImage(imgName: AppImages.noNotificationFound,
        height: 26.0.h
    );
  }
}
