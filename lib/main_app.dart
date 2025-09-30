import 'package:flutter/services.dart';
import 'package:technician/route/go_routing.dart';
import 'package:technician/services/location_service/location_cubit.dart';
import 'package:technician/services/push_notification/notification_service.dart';
import 'data/app_theme.dart';
import 'logic/cubits/dashboard_cubit/dashboard_cubit.dart';
import 'logic/cubits/register_cubit/register_cubit.dart';
import 'main.dart';
import 'utils/export_files.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late PushNotification pushNotification;

  @override
  void initState() {
    super.initState();
    pushNotification = PushNotification();
    _initializeNotifications();
  }

  Future<void> _initializeNotifications() async {
    await pushNotification.init(context);
    final permissionGranted = await pushNotification.requestPermission();
    // print('Notification permission granted: $permissionGranted');

    // final token = await pushNotification.getDeviceToken();
    // print('FCM Token: $token');

    pushNotification.notificationHandler();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus!.unfocus();
        }
      },
      child: Sizer(builder: (context, orientation, deviceType) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<RegisterCubit>(lazy: false, create: (context) => RegisterCubit()),
            BlocProvider<DashboardCubit>(lazy: false, create: (context) => DashboardCubit()..fetchProfileAvailablity()),
            BlocProvider<LocationCubit>(lazy: false, create: (context) => LocationCubit()),
          ],
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.dark,
            child: MaterialApp.router(
              debugShowCheckedModeBanner: false,
              theme: buildTheme(),
              routerConfig: appRouter,
              scaffoldMessengerKey: snackbarKey,
            ),
          ),
        );
      }),
    );
  }
}
