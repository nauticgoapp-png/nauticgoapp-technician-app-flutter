part of 'chat_listing_cubit.dart';

@immutable
sealed class ChatListingState {}

final class ChatListingInitial extends ChatListingState {}
final class ChatListingLoading extends ChatListingState {}
final class ChatListingWaiting extends ChatListingState {}
final class ChatListingDone extends ChatListingState {
  final ChatListingModel result;
  ChatListingDone(this.result);
}
final class ChatListingProgress extends ChatListingState {}
final class ChatListingIssue extends ChatListingState {}
