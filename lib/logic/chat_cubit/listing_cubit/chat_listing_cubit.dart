import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/chat_model/chat_listing_model.dart';
import 'package:technician/network_manager/client_service.dart';

part 'chat_listing_state.dart';

class ChatListingCubit extends Cubit<ChatListingState> {
  ChatListingCubit() : super(ChatListingInitial());

  int pageValue = 1;
  int limitValue = 6;

  bool isLoadingMore = false;
  bool hasMoreData = true;

  final ScrollController scrollController = ScrollController();

  List<Rooms> _rooms = [];

  Future<void> fetchChatListing({
    bool isInitial = false,
    int? pageNo,
  }) async {
    if (isLoadingMore || !hasMoreData) return;

    if (isInitial) {
      emit(ChatListingLoading());
      pageValue = 1;
      _rooms = [];
      hasMoreData = true;
    } else {
      isLoadingMore = true;
    }

    try {
      final res = await ClientRequest.chatListingModule(
        page: pageNo ?? pageValue,
        limit: limitValue,
      );

      if (isClosed) return;

      final newRooms = res.data?.rooms ?? [];
      final pagination = res.data?.pagination;

      if (isInitial) {
        _rooms = List<Rooms>.from(newRooms);
      } else {
        _rooms.addAll(newRooms);
      }

      if (pagination != null) {
        hasMoreData = pagination.page! < pagination.totalPages!;
      } else {
        hasMoreData = newRooms.isNotEmpty;
      }

      if (newRooms.isNotEmpty) {
        pageValue++;
      }

      emit(ChatListingDone(ChatListingModel(
        success: res.success,
        statusCode: res.statusCode,
        codeMessage: res.codeMessage,
        message: res.message,
        data: Data(
          rooms: List<Rooms>.from(_rooms),
          pagination: pagination,
        ),
      )));
    } catch (e) {
      if (isClosed) return;
      emit(ChatListingIssue());
    } finally {
      isLoadingMore = false;
    }
  }

  Future<void> refreshChats() async {
    pageValue = 1;
    hasMoreData = true;
    await fetchChatListing(isInitial: true, pageNo: 1);
  }






}
