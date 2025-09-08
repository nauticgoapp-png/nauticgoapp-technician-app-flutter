import 'package:technician/logic/cubits/setting_cubit/notification_setting_cubit/notification_setting_cubit.dart';
import 'package:technician/logic/cubits/setting_cubit/notification_setting_cubit/pref_notification_cubit.dart';
import 'package:technician/utils/export_files.dart';

class NotificationPrefScreen extends StatefulWidget {
  const NotificationPrefScreen({super.key});

  @override
  State<NotificationPrefScreen> createState() => _NotificationPrefScreenState();
}

class _NotificationPrefScreenState extends State<NotificationPrefScreen> {

  @override
  void initState() {
    context.read<PrefNotificationCubit>().getPrefModule();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.notificationPreferences,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),

      bottomNavigationBar:BlocBuilder<NotificationSettingCubit, NotificationSettings>(
          builder: (context, state) {
            return CommonButton(
            onPress: () {
              final settings = context.read<NotificationSettingCubit>().state;


              context.read<PrefNotificationCubit>().putPrefModule(
                  preferences: {
                    "jobAssignments": settings.jobAssignments ?? state.jobAssignments,
                    "ticketUpdates": settings.ticketUpdates ?? state.ticketUpdates,
                    "adminMessages": settings.adminMessages ?? state.adminMessages,
                    "invoicingNotifications": settings.invoicingNotifications ?? state.invoicingNotifications
                  }
              );


            },
            buttonText: "Save Preferences".toUpperCase(),
            bgColor: ColorHelper.primaryColor,
          );
        },
      ).paddingAll(DimensHelper.dimens_30),

      body: SafeArea(
        child: BlocConsumer<PrefNotificationCubit, PrefNotificationState>(
          listener: (context, state) {
            if (state is PrefNotificationDone) {
              final prefs = state.response.data?.preferences;
              if (prefs != null) {
                context.read<NotificationSettingCubit>().setFromPreferences(prefs);
              }
            }
          },
          builder: (context, state) {
            if (state is PrefNotificationInitial || state is PrefNotificationLoading) {
              return fixSizeLoader(color: ColorHelper.primaryColor,size: 40.0);
            } else if (state is PrefNotificationDone) {
              return _buildNotificationToggles();
            } else if (state is PrefNotificationIssue) {
              return const Center(child: Text("Failed to load preferences"));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildNotificationToggles() {
    return BlocBuilder<NotificationSettingCubit, NotificationSettings>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppString.notificationPrefSub,
              style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor,
              ),
            ),
            vGap(4.0.h),
            _buildSwitchTile(
              title: AppString.jobAssignments,
              value: state.jobAssignments,
              onChanged: (val) => context.read<NotificationSettingCubit>().toggleJobAssignments(val),
            ),
            vGap(1.0.h),
            _buildSwitchTile(
              title: AppString.ticketUpdates,
              value: state.ticketUpdates,
              onChanged: (val) =>
                  context.read<NotificationSettingCubit>().toggleTicketUpdates(val),
            ),
            vGap(1.0.h),
            _buildSwitchTile(
              title: AppString.adminMessages,
              value: state.adminMessages,
              onChanged: (val) =>
                  context
                      .read<NotificationSettingCubit>()
                      .toggleAdminMessages(val),
            ),
            vGap(1.0.h),
            _buildSwitchTile(
              title: AppString.invoicingNotifications,
              value: state.invoicingNotifications,
              onChanged: (val) => context.read<NotificationSettingCubit>().toggleInvoicingNotifications(val),
            ),
          ],
        ).paddingSymmetric(
          vertical: DimensHelper.dimens_30,
          horizontal: DimensHelper.dimens_20,
        );
      },
    );
  }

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
          Text(
            title,
            style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w700,
              color: ColorHelper.primaryColor,
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: ColorHelper.goldColor,
            inactiveThumbColor: ColorHelper.primaryColor,
          ),
        ],
      ).paddingSymmetric(
        horizontal: DimensHelper.dimens_20,
        vertical: DimensHelper.dimens_8,
      ),
    );
  }
}

extension NotificationSettingsMapper on NotificationSettings {
  Map<String, dynamic> toJson() {
    return {
      "jobAssignments": jobAssignments,
      "ticketUpdates": ticketUpdates,
      "adminMessages": adminMessages,
      "invoicingNotifications": invoicingNotifications,
    };
  }
}
