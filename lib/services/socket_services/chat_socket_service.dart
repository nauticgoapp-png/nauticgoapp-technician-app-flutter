import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/main_env/config_file.dart';


 class SocketService {
   late IO.Socket socket;
   void connect({required String token, required String socketUrl}) {
     socket = IO.io(
       Environment.prod == AppEnvironment.environment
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

     // Core connection events

     socket.onConnect((_) {
       print("✅ Connected to socket server: ${socket.id}");
     });

     socket.onDisconnect((_) {
       print("❌ Disconnected from socket server");
     });

     socket.onConnectError((data) {
       print("⚠️ Connect error: $data");
     });

     socket.onError((data) {
       print("⚠️ Socket error: $data");
     });
   }

   // Join room after connect
   void joinRoom(String roomId) {
     socket.emitWithAck("room:join", {"roomId": roomId}, ack: (response) {
       print("➡️ Join room response: $response");
     });
   }

   // Leave room
   void leaveRoom(String roomId) {
     socket.emitWithAck("room:leave", {"roomId": roomId}, ack: (response) {
       print("➡️ Leave room response: $response");
     });
   }

   // Send message
   void sendMessage(String roomId, String message) {
     socket.emitWithAck("chat:sendMessage", {
       "chatRoomId": roomId,
       "message": message,
       "messageType": "text",
     }, ack: (response) {
       print("📤 Send message response:------------> $response");
     });
   }

   void disconnect() {
     socket.disconnect();
   }
 }


