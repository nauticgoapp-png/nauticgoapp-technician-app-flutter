import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../../config/helper/string_helper.dart';
import '../../route/route_paths.dart';

onTapScreen(screenTitle, {required BuildContext context}) async {
  switch (screenTitle) {
    case (AppString.changePassword):
      context.pushNamed(RoutePath.changePassword);
      break;
    case (AppString.availability) : context.pushNamed(RoutePath.availablityScreen);
    break;
    case (AppString.appNotifications) : context.pushNamed(RoutePath.appNotificationScreen);
    break;
    case (AppString.notificationPreferences) : context.pushNamed(RoutePath.notificationPrefScreen);
    break;
    case (AppString.paymentDispute) : context.pushNamed(RoutePath.paymentDisputeScreen);
    break;
    case (AppString.serviceHistory) : context.pushNamed(RoutePath.serviceHistoryScreen);
    break;
    case (AppString.contactAdmin) : context.pushNamed(RoutePath.contactAdminScreen);
    break;
    case (AppString.termAndCondition) : context.pushNamed(RoutePath.termsConditionScreen);
    break;
    case (AppString.privacyPolicy) : context.pushNamed(RoutePath.privacyPolicyScreen);
    break;


      // case (AppString.manageVessel):context.pushNamed(RoutePath.manageVesselSettingScreen, queryParameters: {'id': '1'},);
      // break;
      // case (AppString.changePasssword): context.pushNamed(RoutePath.changePasswordScreen);
      // break;
      // case (AppString.mySubscription): context.pushNamed(RoutePath.mySubscriptionScreen);
      // break;
      // case (AppString.subscriptionHistory): context.pushNamed(RoutePath.subscriptionHistoryScreen);
      // break;
      // case (AppString.viewHistory):context.pushNamed(RoutePath.viewTicket, queryParameters: {"id": "1"});
      // break;
      // case (AppString.paymentHistory): context.pushNamed(RoutePath.paymentHistoryScreen);
      // break;
      // case (AppString.sosHistory): context.pushNamed(RoutePath.sosHistoryScreen);
      // break;
      // case (AppString.appNotifications): context.pushNamed(RoutePath.appNotificationScreen);
      // break;
      // case (AppString.notificationSetting): context.pushNamed(RoutePath.notificationSettingsScreen);
      // break;
      // case (AppString.deleteAccount): showDeleteAccountSheet(context);
      // break;
      // case (AppString.helpSupport): context.pushNamed(RoutePath.helpSupportSubScreen);
      // break;
    default:
    // toastMessage("Oops! No route avilable.");
  }
}