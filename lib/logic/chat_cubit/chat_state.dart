// part of 'chat_cubit.dart';
//
// @immutable
// sealed class ChatState {}
//
// final class ChatInitial extends ChatState {}
// final class ChatReplyingWait extends ChatState {}
//
// class ChatReplying extends ChatState {
//   final String replyingTo;
//   ChatReplying(this.replyingTo);
// }
//
// class ChatUpdated extends ChatState {
//   final List<Messages> messages;
//   ChatUpdated({required this.messages});
// }
//
//
// final class ChatRoomOkWait extends ChatState {}
// final class ChatRoomOk extends ChatState {
//   final ChatRoomModel chatRoomModel;
//   ChatRoomOk(this.chatRoomModel);
// }
// final class ChatRoomIssue extends ChatState {}
