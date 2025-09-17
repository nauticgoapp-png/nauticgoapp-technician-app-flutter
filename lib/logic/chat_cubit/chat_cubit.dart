 import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:socket_io_client/socket_io_client.dart';
import 'package:technician/model/chat_model/user_chat_room_model.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/services/socket_services/chat_socket_service.dart';

// part 'chat_state.dart';


// class ChatCubit extends Cubit<ChatState> {
//   ChatCubit() : super(ChatInitial());
//
//   final ScrollController scrollController = ScrollController();
//   final TextEditingController messageController = TextEditingController();
//   FocusNode messageFocus = FocusNode();
//
//   String? replyingToMessage;
//
//   /// Holds all chat messages from API + user actions
//   List<Messages> messages = [];
//   // --- Reply feature ---
//
//    setReplyMessage(String message) async {
//     replyingToMessage = message;
//      emit(ChatReplying(message));
//    // });
//   }
//
//   void clearReply() {
//     replyingToMessage = null;
//     emit(ChatInitial());
//   }
//
//   // --- Fetch room messages from API ---
//   Future<void> roomModule({required String roomSid}) async {
//     try {
//       emit(ChatRoomOkWait());
//       final dataValue = await ClientRequest.chatRoomModule(roomId: roomSid);
//       final chatRoom = dataValue;
//
//       final rawMessages = chatRoom.data?.messages ?? [];
//       messages = List<Messages>.from(rawMessages.reversed);
//       // messages = chatRoom.data?.messages ?? [];
//       emit(ChatRoomOk(chatRoom));
//     } catch (e) {
//       emit(ChatRoomIssue());
//     }
//   }
//
//
// //  --send message -----
//   Future<void> sendMessage({
//     required String text,
//     required String chatRoomId,
//     required String senderType,
//     required String senderId,
//   }) async {
//     final trimmed = text.trim();
//     if (trimmed.isEmpty) return;
//
//     try {
//       emit(ChatReplyingWait());
//       final response = await ClientRequest.sendModule(
//         body: json.encode({
//           "roomId": chatRoomId,
//           "senderId": senderId,
//           "senderType": senderType,
//           "message": trimmed,
//           "messageType": "text",
//         }),
//       );
//
//       if (response.success == true) {
//         final newMessage = Messages(
//           senderId: senderId,
//           senderType: senderType,
//           message: trimmed,
//           messageType: "text",
//         );
//
//         messages.add(newMessage);
//         emit(ChatUpdated(messages: List.from(messages)));
//
//         replyingToMessage = null;
//         messageController.clear();
//
//         Future.delayed(const Duration(milliseconds: 100), () {
//           if (scrollController.hasClients) {
//             scrollController.animateTo(
//               scrollController.position.maxScrollExtent,
//               duration: const Duration(milliseconds: 300),
//               curve: Curves.easeOut,
//             );
//           }
//         });
//       }
//     } catch (e) {
//       debugPrint("Send message error: $e");
//     }
//   }
//
//
//   @override
//   Future<void> close() {
//     messageController.dispose();
//     messageFocus.dispose();
//     return super.close();
//   }
// }




// class ChatCubit extends Cubit<ChatState> {
//   final SocketService socketService;
//   final String token;
//   List<Messages> messages = [];
//
//   ChatCubit({
//     required this.socketService,
//     required this.token,
//   }) : super(ChatInitial());
//
//   // --- Fetch messages from API ---
//   Future<void> roomModule({required String roomSid}) async {
//     emit(ChatRoomOkWait());
//     try {
//       final chatRoom = await ClientRequest.chatRoomModule(roomId: roomSid);
//
//       final rawMessages = chatRoom.data?.messages ?? [];
//       final filteredMessages = rawMessages.where((msg) {
//         final text = msg.message?.toString().toLowerCase() ?? '';
//         return msg.messageType != "info" && text != "user joined the chat";
//       }).toList();
//
//       messages = List<Messages>.from(filteredMessages);
//
//       emit(ChatRoomOk(chatRoom.copyWith(
//         data: chatRoom.data?.copyWith(messages: filteredMessages),
//       )));
//
//
//       initSocket(roomSid);
//     } catch (e) {
//       emit(ChatRoomIssue());
//     }
//   }
//
//   // --- Init Socket ---
//   void initSocket(String roomId) {
//     socketService.connect(
//       token: token,
//       socketUrl: 'https://nauticgo-api.alcax.com',
//     );
//     socketService.socket.onConnect((_) {
//       print("🔌 Socket connected: ${socketService.socket.id}");
//
//       // Join the chat room
//       socketService.joinRoom(roomId);
//
//       // --- Room list updated listener ---
//       socketService.socket.onConnect((_) {
//         print("✅ Socket connected: ${socketService.socket.id}");
//
//         // Remove old listeners (to prevent duplicates)
//         socketService.socket.off("room:listUpdated");
//
//         // --- Room list updated listener ---
//         socketService.socket.on("room:listUpdated", (data) {
//           print("📃 Room list updated: $data");
//           if (data["roomId"]?.toString() == roomId.toString()) {
//             final lastMsg = data["lastMessage"];
//             if (lastMsg != null &&
//                 lastMsg["messageType"] != "info" &&
//                 (lastMsg["senderType"] == "admin" ||
//                     lastMsg["senderType"] == "user" ||
//                     lastMsg["senderType"] == "technician")) {
//               final newMsg = Messages.fromJson(lastMsg);
//
//               final exists = messages.any((m) => m.id == newMsg.id);
//               if (!exists) {
//                 messages.add(newMsg);
//                 emit(ChatUpdated(messages: List.from(messages)));
//               }
//             }
//           }
//         });
//       });
//
//       // --- New message listener ---
//       // socketService.socket.on("chat:receiveMessage", (data) {
//         socketService.socket.on("chat:newMessage", (data) {
//         print("📩 SOCKET NEW MESSAGE:============> $data");
//
//         if (data["messageType"] == "info" || (data["message"]?.toString().toLowerCase() == "user joined the chat")) {
//           print("⏭️ Skipping system message: ${data["message"]}");
//           return;
//         }
//
//         // Normalize payload
//         final normalized = {
//           "_id": data["_id"],
//           "chatRoomId": data["chatRoomId"] ?? roomId,
//           "senderId": data["senderId"] is Map
//               ? data["senderId"]["_id"]
//               : data["senderId"],
//           "senderEmail":
//           data["senderId"] is Map ? data["senderId"]["email"] : null,
//           "message": data["message"] is Map
//               ? data["message"]["text"]
//               : data["message"],
//           "messageType": data["messageType"],
//           "createdAt": data["createdAt"],
//           "updatedAt": data["updatedAt"],
//         };
//
//         final newMsg = Messages.fromJson(normalized);
//
//         // Deduplication
//         final exists = messages.any((m) => m.id == newMsg.id);
//         if (!exists) {
//           messages.add(newMsg);
//           emit(ChatUpdated(messages: List.from(messages)));
//         }
//       });
//
//
//     });
//   }
//
//   void sendMessage(String roomId, String message) {
//     socketService.sendMessage(roomId, message);
//   }
//
//   @override
//   Future<void> close() {
//     socketService.socket.off("chat:newMessage");
//     socketService.socket.off("room:listUpdated");
//     // socketService.disconnect();
//     return super.close();
//   }
// }
