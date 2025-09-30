import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/main_env/config_file.dart';

class SocketService {
  late IO.Socket socket;
  void connect(String userId, String role) {
    socket = IO.io(Environment.prod == AppEnvironment.environment
        ? AppEnvironment.baseUrl
        : 'https://nauticgo-api.alcax.com',
      // socketUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .enableForceNew()
          .enableAutoConnect()
          .setAuth({'token': StorageHelper().getUserBearerToken()})
          .build(),
    );

    socket.connect();
    // Listen for updates
    socket.on('technicianLocationUpdated', (data) {
      // print("My location updated:------> $data");
    });

    socket.on('socketError', (data) {
      print("Socket error:======> $data");
    });
  }

    updateLocation({required double latitude, required double longitude, String? type, String? sosId}) {
    socket.emit('technicianLocationUpdate', {
      type == 'sos' ?
      {
        "latitude": latitude,
        "longitude": longitude,
        "sosId": StorageHelper().getTicketId()??'',
        "ticketId":"",
        "type": "sos"
      } : {
        "latitude": latitude,
        "longitude": longitude,
        "sosId": "",
        "ticketId":  StorageHelper().getTicketId()??'',
        "type": 'ticket'
      }
    });
  }

  void disconnect() {
    socket.disconnect();
  }
}


// socket.on('sosTechnicianLocationUpdate', (data) {
//   print("SOS location update:------> $data");
// });
