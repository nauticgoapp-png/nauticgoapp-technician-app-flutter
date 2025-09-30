import 'dart:async';

import '../../route/route_export_file.dart';



class SessionHandler {
  static void showExpiryDialog(BuildContext context) {
    int countdown = 10;
    Timer? countdownTimer;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            countdownTimer ??= Timer.periodic(const Duration(seconds: 1), (t) {
              if (countdown > 1) {
                countdown--;
                setState(() {});
              } else {
                t.cancel();
                logout(context);
              }
            });

            return AlertDialog(
              title: const Text("Session Expired"),
              content: Text("You will be logged out in $countdown seconds."),
              actions: [
                TextButton(
                  onPressed: () {
                    countdownTimer?.cancel();
                    logout(context);
                  },
                  child: const Text("Logout Now"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  static void logout(BuildContext context) {
    Navigator.of(context).pop();
    StorageHelper().clear();
    navigatorKey.currentContext?.goNamed(RoutePath.loginScreen);
  }
}


