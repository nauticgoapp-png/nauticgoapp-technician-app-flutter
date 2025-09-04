// import 'package:bloc/bloc.dart';
// import 'package:meta/meta.dart';
// import 'package:technician/utils/export_files.dart';
//
// part 'chat_state.dart';
//
// class ChatCubit extends Cubit<ChatState> {
//   ChatCubit() : super(ChatInitial());
//
//   final TextEditingController messageController = TextEditingController();
//   FocusNode messageFocus = FocusNode();
//
//   String? replyingToMessage;
//
//   void setReplyMessage(String message) {
//     replyingToMessage = message;
//     emit(ChatReplying(message)); // optional custom state
//   }
//
//   void clearReply() {
//     replyingToMessage = null;
//     emit(ChatInitial());
//   }
//
//
//   //-----send message --------
//   List<Map<String, String>> messages = [
//     {'type': 'User', 'text': "Hello John, I’ve received your ticket. On my way now."},
//     {'type': 'agent', 'text': "Thank you. Please enter through the starboard side."},
//     {'type': 'user', 'text': "All sorted. Issue resolved. Please confirm your side."},
//   ];
//
//   void sendMessage(String text) {
//     final trimmed = text.trim();
//     if (trimmed.isEmpty) return;
//
//     messages.add({'type': 'user', 'text': trimmed});
//     emit(ChatUpdated(messages: List.from(messages)));
//   }
//
//   //---------CLOSE-----------
//   @override
//   Future<void> close() {
//     messageController.dispose();
//     messageFocus.dispose();
//     return super.close();
//   }
//
//
// }
