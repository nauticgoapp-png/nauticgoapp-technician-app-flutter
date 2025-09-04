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
        /// ---- build item on tab navigation-------

        void onItemTapped(int index) {
          cubit.updateSelectedIndex(index);
          switch (index) {
            case 0:
              context.go(RoutePath.homePage);
              break;
            case 1:
              // context.go(RoutePath.inProgressScreen);
              context.go(RoutePath.ticketPage);
              break;
            case 2:
              // context.go(RoutePath.inProgressScreen);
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
            currentIndex: selectedIndex, // Use selectedIndex from cubit
            onTap: onItemTapped, // Pass the local function
          ),
        );
      },
    );
  }
}


