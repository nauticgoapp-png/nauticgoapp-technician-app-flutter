part of 'boat_chat_cubit.dart';

@immutable
sealed class BoatChatState {}

final class BoatChatInitial extends BoatChatState {}
class BoatChatUpdated extends BoatChatState {
  final List<Map<String, String>> messages;
  BoatChatUpdated({required this.messages});
}