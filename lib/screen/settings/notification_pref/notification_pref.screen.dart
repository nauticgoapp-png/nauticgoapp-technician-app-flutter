import 'package:technician/logic/cubits/setting_cubit/notification_setting_cubit/notification_setting_cubit.dart';
import 'package:technician/utils/export_files.dart';

class NotificationPrefScreen extends StatelessWidget {
  const NotificationPrefScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotificationSettingCubit(),
      child: Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(0.0, 5.0.h),
            child: buildAppBar(context: context,
              title: AppString.notificationPreferences,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor),
            )),

        bottomNavigationBar: CommonButton(onPress: (){},
        buttonText: "Save Preferences".toUpperCase(),
          bgColor: ColorHelper.primaryColor,
        ).paddingAll(DimensHelper.dimens_30),

        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(AppString.notificationPrefSub,
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor),),

              vGap(4.0.h),

              BlocBuilder<NotificationSettingCubit, NotificationSettings>(
                builder: (context, state) {
                  return Column(
                    children: [
                      _buildSwitchTile(
                        title: AppString.jobAssignments,
                        value: state.pushNotifications,
                        onChanged: (val) => context.read<NotificationSettingCubit>().togglePushNotifications(val),
                      ),
                      vGap(1.0.h),
                      _buildSwitchTile(
                        title: AppString.ticketUpdates,
                        value: state.chatUpdates,
                        onChanged: (val) => context.read<NotificationSettingCubit>().toggleChatUpdates(val),
                      ),
                      vGap(1.0.h),
                      _buildSwitchTile(
                        title: AppString.adminMessages,
                        value: state.sosAcknowledgement,
                        onChanged: (val) => context.read<NotificationSettingCubit>().toggleSOSAcknowledgement(val),
                      ),
                      vGap(1.0.h),
                      _buildSwitchTile(
                        title: AppString.invoicingNotifications,
                        value: state.appUpdates,
                        onChanged: (val) => context.read<NotificationSettingCubit>().toggleAppUpdates(val),
                      ),
                    ],
                  );
                },
              ),
            ],
          ).paddingSymmetric(vertical:  DimensHelper.dimens_30, horizontal:  DimensHelper.dimens_20),
        ),
      ),
    );
  }

  // Widget _divider() =>  Divider(height: 3.0.h, color: ColorHelper.grey200);

  Widget _buildSwitchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Card(
      elevation: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_16,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.primaryColor)),
          Switch(
            value: value,
            onChanged: onChanged,
            // activeColor: ColorHelper.goldColor,
            activeTrackColor: ColorHelper.goldColor,
         //    thumbIcon: MaterialStateProperty.resolveWith<Icon?>((Set<MaterialState> states) {
         //   if (states.contains(MaterialState.selected)) {
         //     return const Icon(Icons.circle, color: ColorHelper.whiteColor);
         //   }
         //   return null;
         // }),

            inactiveThumbColor: ColorHelper.primaryColor,
          )
        ],
      ).paddingSymmetric(horizontal: DimensHelper.dimens_20,vertical: DimensHelper.dimens_8),
    );
  }
}
