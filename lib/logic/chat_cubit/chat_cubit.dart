import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/chat_model/user_chat_room_model.dart';
import 'package:technician/network_manager/client_service.dart';

part 'chat_state.dart';


class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  final ScrollController scrollController = ScrollController();
  final TextEditingController messageController = TextEditingController();
  FocusNode messageFocus = FocusNode();

  String? replyingToMessage;

  /// Holds all chat messages from API + user actions
  List<Messages> messages = [];
  // --- Reply feature ---

   setReplyMessage(String message) async {
    replyingToMessage = message;
     emit(ChatReplying(message));
   // });
  }

  void clearReply() {
    replyingToMessage = null;
    emit(ChatInitial());
  }

  // --- Fetch room messages from API ---
  Future<void> roomModule({required String roomSid}) async {
    try {
      final dataValue = await ClientRequest.chatRoomModule(roomId: roomSid);
      final chatRoom = dataValue;

      final rawMessages = chatRoom.data?.messages ?? [];
      messages = List<Messages>.from(rawMessages.reversed);
      // messages = chatRoom.data?.messages ?? [];
      emit(ChatRoomOk(chatRoom));
    } catch (e) {
      emit(ChatRoomIssue());
    }
  }


//  --send message -----
  Future<void> sendMessage({
    required String text,
    required String chatRoomId,
    required String senderType,
    required String senderId,
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    try {
      emit(ChatReplyingWait());
      final response = await ClientRequest.sendModule(
        body: json.encode({
          "roomId": chatRoomId,
          "senderId": senderId,
          "senderType": senderType,
          "message": trimmed,
          "messageType": "text",
        }),
      );

      if (response.success == true) {
        final newMessage = Messages(
          senderId: senderId,
          senderType: senderType,
          message: trimmed,
          messageType: "text",
        );

        messages.add(newMessage);
        emit(ChatUpdated(messages: List.from(messages)));

        replyingToMessage = null;
        messageController.clear();

        Future.delayed(const Duration(milliseconds: 100), () {
          if (scrollController.hasClients) {
            scrollController.animateTo(
              scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
        });
      }
    } catch (e) {
      debugPrint("Send message error: $e");
    }
  }


  @override
  Future<void> close() {
    messageController.dispose();
    messageFocus.dispose();
    return super.close();
  }
}

