import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart';
import 'package:technician/main_env/config_file.dart';
import 'package:technician/model/chat_model/user_chat_room_model.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/services/socket_services/chat_socket_service.dart';

part 'chat_state.dart';


class ChatCubit extends Cubit<ChatState> {
  final SocketService socketService;
  final String token;
  List<Messages> messages = [];

  ChatCubit({
    required this.socketService,
    required this.token,
  }) : super(ChatInitial());

  // --- Fetch messages from API ---
  Future<void> roomModule({required String roomSid}) async {
    emit(ChatRoomOkWait());
    try {
      final chatRoom = await ClientRequest.chatRoomModule(roomId: roomSid);

      final rawMessages = chatRoom.data?.messages ?? [];
      final filteredMessages = rawMessages.where((msg) {
        final text = msg.message?.toString().toLowerCase() ?? '';
        return msg.messageType != "info" && text != "user joined the chat";
      }).toList();


      final reversedMessages = filteredMessages.reversed.toList();

      messages = List<Messages>.from(reversedMessages);

      emit(ChatRoomOk(
        chatRoom.copyWith(
          data: chatRoom.data?.copyWith(messages: reversedMessages),
        ),
      ));

      // messages = List<Messages>.from(filteredMessages);
      //
      // emit(ChatRoomOk(chatRoom.copyWith(data: chatRoom.data?.copyWith(messages: filteredMessages),)));

      // Init socket after loading
      initSocket(roomSid);
    } catch (e) {
      emit(ChatRoomIssue());
    }
  }

  // --- Init Socket ---
  void initSocket(String roomId) {
    socketService.connect(
      token: token,
      socketUrl: Environment.prod == AppEnvironment.environment
          ? AppEnvironment.baseUrl
          : 'https://a230aa7fe99a.ngrok-free.app',
    );

    socketService.socket.onConnect((_) {
      print("🔌 Socket connected: ${socketService.socket.id}");
      socketService.joinRoom(roomId);

      // --- Room list updated listener ---
      socketService.socket.off("room:listUpdated");

      socketService.socket.on("room:listUpdated", (data) {
        print("📃 Room list updated: $data");
        if (data["roomId"]?.toString() == roomId.toString()) {
          final lastMsg = data["lastMessage"];
          if (lastMsg != null &&
              lastMsg["messageType"] != "info" &&
              (lastMsg["senderType"] == "admin" ||
                  lastMsg["senderType"] == "user" ||
                  lastMsg["senderType"] == "technician")) {
            final newMsg = Messages.fromJson(lastMsg);

            final exists = messages.any((m) => m.id == newMsg.id);
            if (!exists) {
              messages.add(newMsg);
              emit(ChatUpdated(messages: List.from(messages)));
            }
          }
        }
      });

      // --- New message listener ---
      socketService.socket.on("chat:newMessage", (data) {
        if (data["messageType"] == "info" ||
            (data["message"]?.toString().toLowerCase() == "user joined the chat")) {
          return;
        }

        final newMsg = Messages.fromJson(_normalizeMessage(data, roomId));

        final exists = messages.any((m) => m.id == newMsg.id);
        if (!exists) {
          messages.add(newMsg);
          emit(ChatUpdated(messages: List.from(messages)));
        }
      });

      // --- Updated message listener ---
      socketService.socket.on("chat:messageUpdated", (data) {
        if (data["messageType"] == "info" ||
            (data["message"]?.toString().toLowerCase() == "user joined the chat")) {
          return;
        }

        final normalized = _normalizeMessage(Map<String, dynamic>.from(data), roomId);
        final newMsg = Messages.fromJson(normalized);

        final index = messages.indexWhere((m) => m.id == newMsg.id);
        if (index != -1) {
          final oldMsg = messages[index];

          final mergedMeta = (oldMsg.metadata ?? newMsg.metadata)?.copyWith(
            invoice: newMsg.metadata?.invoice ?? oldMsg.metadata?.invoice,
            amount: newMsg.metadata?.amount ?? oldMsg.metadata?.amount,
          );

          final merged = oldMsg.copyWith(
            message: newMsg.message ?? oldMsg.message,
            messageType: newMsg.messageType ?? oldMsg.messageType,
            updatedAt: newMsg.updatedAt ?? oldMsg.updatedAt,
            metadata: mergedMeta ?? oldMsg.metadata,
          );

          messages[index] = merged;
          emit(ChatUpdated(messages: List.from(messages)));

          if (merged.metadata?.invoice != null || merged.messageType == "invoice") {
            emit(ChatInvoiceUpdated(updatedInvoice: merged));
          }
        } else {
          // new message, just add
          messages.add(newMsg);
          emit(ChatUpdated(messages: List.from(messages)));

          if (newMsg.metadata?.invoice != null || newMsg.messageType == "invoice") {
            emit(ChatInvoiceUpdated(updatedInvoice: newMsg));
          }
        }
      });
    });
  }

  // --- Normalize message payload ---
  Map<String, dynamic> _normalizeMessage(Map<String, dynamic> data, String roomId) {
    return {
      "_id": data["_id"] ?? data["id"],
      "chatRoomId": data["chatRoomId"] ?? roomId,
      "senderId": data["senderId"] is Map ? data["senderId"]["_id"] : data["senderId"],
      "senderEmail": data["senderEmail"] ?? (data["senderId"] is Map ? data["senderId"]["email"] : null),
      "senderType": data["senderType"] ?? (data["senderId"] is Map ? data["senderId"]["type"] : null),
      "message": data["message"] is Map ? (data["message"]["text"] ?? data["message"]["body"]) : data["message"],
      "messageType": data["messageType"],
      "createdAt": data["createdAt"],
      "updatedAt": data["updatedAt"],
      "metadata": data["metadata"] ?? (data["message"] is Map ? data["message"]["metadata"] : null),
    };
  }

  void sendMessage(String roomId, String message) {
    socketService.sendMessage(roomId, message);
  }

  @override
  Future<void> close() {
    socketService.socket.off("chat:newMessage");
    socketService.socket.off("chat:messageUpdated");
    socketService.socket.off("room:listUpdated");
    return super.close();
  }
}


