import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:technician/config/helper/storage_helper.dart';


 class SocketService {
   late IO.Socket socket;
   void connect({required String token, required String socketUrl}) {
     socket = IO.io(
       'https://24f41870f81b.ngrok-free.app',
        // socketUrl,
       IO.OptionBuilder()
            .setTransports(['websocket'])
           .setTimeout(30000)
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


 // class SocketService {
 //   late IO.Socket socket;
 //
 //   void connect({required String token, required String socketUrl}) {
 //     socket = IO.io(
 //       socketUrl,
 //       IO.OptionBuilder()
 //           .setTransports(['websocket'])
 //           .enableForceNew()
 //           .enableAutoConnect()
 //           .setAuth({'token': token})
 //           .build(),
 //     );
 //
 //     // Connection events  ------->
 //     socket.onConnect((_) {
 //       print("Connected to socket server: ${socket.id}");
 //     });
 //
 //     socket.onDisconnect((_) {
 //       print("❌ Disconnected from socket server");
 //     });
 //
 //     socket.onConnectError((data) {
 //       print("Connect error:=======> $data");
 //     });
 //
 //     socket.onError((data) {
 //       print("Socket error: $data");
 //     });
 //
 //     //   Listen for new messages   ========>
 //     socket.on("chat:newMessage", (data) {
 //       print("New message received: =========> $data");
 //     });
 //
 //     //   Listen for new messages   ========>
 //     socket.on("room:listUpdated", (data) {
 //       print("room:listUpdated: =========> $data");
 //     });
 //
 //
 //     // 👥 Listen for user join
 //     socket.on("room:userJoined", (data) {
 //       print("👤 User joined: $data");
 //     });
 //
 //     // 👥 Listen for user leave
 //     socket.on("room:userLeft", (data) {
 //       print("👤 User left: $data");
 //     });
 //
 //     // Listen for typing
 //     socket.on("chat:userTyping", (data) {
 //       print("Typing:-------------> $data");
 //     });
 //
 //     // Listen for read receipts
 //     socket.on("chat:messageRead", (data) {
 //       print("Message read:----------> $data");
 //     });
 //   }
 //
 //   // Join room
 //   void joinRoom(String roomId) {
 //     socket.emitWithAck("room:join", {"roomId": roomId}, ack: (response) {
 //       print("Join room response:----------> $response");
 //     });
 //   }
 //
 //   // Leave room
 //   void leaveRoom(String roomId) {
 //     socket.emitWithAck("room:leave", {"roomId": roomId}, ack: (response) {
 //       print("Leave room response:----------> $response");
 //     });
 //   }
 //
 //   // Send message
 //   void sendMessage(String roomId, String message) {
 //     socket.emitWithAck("chat:sendMessage", {
 //       "chatRoomId": roomId,
 //       "message": message,
 //       "messageType": "text"
 //       // "attachments": [],
 //       // "replyToMessageId": null
 //     }, ack: (response) {
 //       print(" Send message response:----------> $response");
 //     });
 //   }
 //
 //   void disconnect() {
 //     socket.disconnect();
 //   }
 // }


