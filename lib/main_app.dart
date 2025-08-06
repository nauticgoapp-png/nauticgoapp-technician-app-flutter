import 'package:flutter/services.dart';
import 'package:technician/route/go_routing.dart';
import 'data/app_theme.dart';
import 'logic/cubits/dashboard_cubit/dashboard_cubit.dart';
import 'logic/cubits/register_cubit/register_cubit.dart';
import 'main.dart';
import 'utils/export_files.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus!.unfocus();
        }
      },

      child: Sizer(
          builder: (context, orientation, deviceType) {
            return
              MultiBlocProvider(
                providers: [
                  BlocProvider<RegisterCubit>(lazy: false, create: (context) => RegisterCubit()),
                  BlocProvider<DashboardCubit>(lazy: false, create: (context) => DashboardCubit()),
                  // BlocProvider(create: (context) => SplashCubit()),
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
          }
      ),
    );
  }
}