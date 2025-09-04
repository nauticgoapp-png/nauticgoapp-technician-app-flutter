part of 'chat_room_cubit.dart';

@immutable
sealed class ChatRoomState {}

final class ChatRoomInitial extends ChatRoomState {}
// final class ChatRoomOkWait extends ChatRoomState {}
// final class ChatRoomOk extends ChatRoomState {
//   final ChatRoomModel chatRoomModel;
//   ChatRoomOk(this.chatRoomModel);
// }
// final class ChatRoomIssue extends ChatRoomState {}
