import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/model/ticket_model/technician_job_model.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/services/app_session/session_helper.dart';
import 'package:technician/services/app_session/token_helper.dart';
part 'ticket_list_state.dart';

class TicketListCubit extends Cubit<TicketListState> {
  TicketListCubit() : super(TicketListInitial());

  int pageValue = 1;
  int limitValue = 6;

  int totalCount = 0;

  bool isLoadingMore = false;
  bool hasMoreData = true;

  List<AssignedTicketList> _tickets = [];
  final ScrollController scrollController = ScrollController();

  String? filterDate;
  String? filterLocation;
  String? filterStatus;

  fetchTickets({
    required BuildContext context,
    bool isInitial = false,
    bool? yesRefresh,
    int? pageNo,
    String? date,
    String? location,
    String? status
  }) async {
    if (yesRefresh != true) {
      if (isLoadingMore || !hasMoreData) return;

      if (isInitial) {
        emit(TicketListLoading());
        pageValue = 1;
        _tickets = [];
        hasMoreData = true;

        filterDate = date;
        filterLocation = location;
        filterStatus = status;
      } else {
        isLoadingMore = true;
      }
    }

    try {
      String brToken = (StorageHelper().getUserBearerToken());
      if (JwtHelper.isExpired(brToken)) {
      // if (JwtHelper.isExpired(StorageHelper().getUserBearerToken())) {
        SessionHandler.showExpiryDialog(context);
        return {};
      }else {
        final res = await ClientRequest.ticketListModule(
          page: pageNo ?? pageValue,
          limit: limitValue,
          date: filterDate,
          location: filterLocation,
          status: filterStatus,
        );
        if (isClosed) return;

        final newList = res.data?.assignedTicketList ?? [];
        final pagination = res.data?.pagination;

        if (isInitial) {
          _tickets = List<AssignedTicketList>.from(newList);
          totalCount = _tickets.length??0;

        } else {
          _tickets.addAll(newList);
          totalCount = _tickets.length??0;
        }

        if (pagination != null) {
          hasMoreData = pagination.currentPage! < pagination.totalPages!;
        } else {
          hasMoreData = newList.isNotEmpty;
        }

        if (newList.isNotEmpty) {
          pageValue++;
        }

        emit(
          TicketListDone(
            TechnicianJobModel(
              success: res.success,
              statusCode: res.statusCode,
              codeMessage: res.codeMessage,
              message: res.message,
              data: Data(
                assignedTicketList: List<AssignedTicketList>.from(_tickets),
                pagination: pagination,
              ),
            ),
          ),
        );
      }

    } catch (error) {
      if (isClosed) return;
      emit(TicketListError());
    } finally {
      isLoadingMore = false;
    }
  }

  applyFilter({required BuildContext context, String? date, String? location, String? status}) {
    filterDate = date;
    filterLocation = location;
    filterStatus = status;

    fetchTickets(
      context: context,
      isInitial: true,
      yesRefresh: true,
      pageNo: 1,
      date: filterDate,
      location: filterLocation,
      status: filterStatus,
    );
    emit(TicketListLoading());
  }

  void resetFilters(BuildContext context) {
    filterDate = null;
    filterLocation = null;
    filterStatus = null;
    pageValue = 1;
    fetchTickets(context: context, isInitial: true, yesRefresh: true);
    emit(TicketListLoading());
  }
}


