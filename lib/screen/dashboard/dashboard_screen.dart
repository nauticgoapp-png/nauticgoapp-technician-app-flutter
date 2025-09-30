import 'package:flutter/services.dart';
import 'package:technician/logic/cubits/dashboard_cubit/dashboard_cubit.dart';
import 'package:technician/utils/export_files.dart';

class DashboardScreen extends StatelessWidget {
  final Widget child;

  const DashboardScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        final cubit = context.read<DashboardCubit>();
        final selectedIndex = cubit.selectedIndex;

        void onItemTapped(int index) {
          cubit.updateSelectedIndex(index);
          switch (index) {
            case 0:
              context.go(RoutePath.homePage);
              break;
            case 1:
              context.go(RoutePath.ticketPage);
              break;
            case 2:
              context.go(RoutePath.invoicePage);
              break;
            case 3:
              // context.go(RoutePath.inProgressScreen);
              context.go(RoutePath.chatPage);
              break;
            case 4:
              context.go(RoutePath.settingPage);
              break;
          }
        }

        return commonAppBar(
          body: child,
          context: context,
          index: selectedIndex,
          // ---------------------- Bottom Navigation Bar ----------------------
          bottomNavigationBar: AppBottomNavigationBar(
            currentIndex: selectedIndex,
            onTap: onItemTapped,
          ),
        );
      },
    );
  }

  _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Exit App'),
          content: const Text('Are you sure you want to exit the app?'),
          actions: [
            TextButton(
              child: const Text('No'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Yes'),
              onPressed: () {
                SystemNavigator.pop();
              },
            ),
          ],
        );
      },
    );
  }
}
