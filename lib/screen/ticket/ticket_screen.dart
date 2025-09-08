import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_filter_cubit.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_list_cubit/ticket_list_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/utils/toast_message.dart';
import 'package:technician/widget/filter_sheet.dart';
import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';

import '../home/assign_job_card.dart';


class TicketPage extends StatefulWidget {
  const TicketPage({super.key});

  @override
  State<TicketPage> createState() => _TicketPageState();
}

class _TicketPageState extends State<TicketPage> {

  late TicketListCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = context.read<TicketListCubit>();

    // attach scroll listener
    cubit.scrollController.addListener(_onScroll);

    // fetch initial tickets
    cubit.fetchTickets(isInitial: true);
  }

  void _onScroll() {
    if (cubit.scrollController.position.pixels >=
        cubit.scrollController.position.maxScrollExtent - 200) {
      if (cubit.hasMoreData) {
        cubit.fetchTickets();
      }
    }
  }

  @override
  void dispose() {
    cubit.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // emptyTicketWidget(),
          //
          // vGap(4.0.h),
          //


          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppString.ticketList,
                  style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_16,
                      fontWeight: FontWeight.w700,
                      color: ColorHelper.primaryColor),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    ' (${context.watch<TicketListCubit>().totalCount??0})',
                    style: AppTextStyles().nunitoSansTextStyle(
                        fontSize: FontHelper.size_16,
                        fontWeight: FontWeight.w700,
                        color: ColorHelper.unusedColor),
                  ),
                ),
                _buildFilterIcon(
                  context: context,
                  applyOnPress: (selectedDate, selectedLocation, selectedStatus) {
                    if (selectedDate.toString().isEmpty && selectedLocation.toString().isEmpty && selectedStatus.toString().isEmpty) {
                      toastMessage('can\'t apply empty filter.', color: ColorHelper.unusedColor, position: DelightSnackbarPosition.top);
                    } else {
                      context.read<TicketListCubit>().applyFilter(
                        date: selectedDate,
                        location: selectedLocation,
                        status: selectedStatus,
                      );
                    }
                  },
                  resetFilter: () {
                    context.read<TicketListCubit>().resetFilters();
                    context.pop();
                  },
                ),
                // _buildFilterIcon(context)
              ]
          ),


          // vGap(2.0.h),
          //
          // Row(
          //   children: [
          //     _buildChip(),
          //     hGap(4.0.w),
          //     _buildChip(title: 'in_progess', color: ColorHelper.inProgressColor),
          //   ],
          // ),
          //
          vGap(2.0.h),

          Expanded(
            child: BlocBuilder<TicketListCubit, TicketListState>(
              builder: (context, state) {
                if (state is TicketListLoading) {
                  return buildDataLoadingWidget();
                } else if (state is TicketListError) {
                  return const Center(child: Text("Something went wrong"));
                } else if (state is TicketListDone) {
                  final list = state.response.data?.assignedTicketList ?? [];
                  final cubit = context.read<TicketListCubit>();

                  if (list.toString().isEmpty) {
                    return emptyTicketWidget();
                  }

                  return AnimationLimiter(
                    child: ListView.separated(
                      controller: cubit.scrollController,
                      physics: const BouncingScrollPhysics(),
                      itemCount: list.length + 1,
                      separatorBuilder: (_, __) => vGap(3.0.h),
                      itemBuilder: (context, index) {
                        if (index < list.length) {
                          final item = list[index];
                          return AnimationConfiguration.staggeredList(
                            position: index,
                            duration: const Duration(milliseconds: 400),
                            child: SlideAnimation(
                              verticalOffset: 50.0,
                              child: FadeInAnimation(
                                child: AssignJobCard(
                                    vessel: item.vesselName?? '',
                                    id: item.formatTicketInfo?? '',
                                    issueCategory: item.issueCategoryName??'',
                                    client: item.clientName??'',
                                    location: "${item.formattedLatLng?.latDms.toString()??''} ${item.formattedLatLng?.longDms.toString()??''}",
                                    onEdit: () => print("Edit tapped"),
                                    fallBack: () => context.pushNamed(RoutePath.ticketViewDetail,  queryParameters: {'ticketId':  item.ticketId??''}),
                                    cardClick: () => context.pushNamed(RoutePath.ticketViewDetail,  queryParameters: {'ticketId':  item.ticketId??''}),
                                    onDelete: () => print("Delete tapped")
                                ),
                              ),
                            ),
                          );
                        } else {
                          return cubit.hasMoreData
                              ? fixSizeLoader(color: ColorHelper.primaryColor, size: 30.0).paddingOnly(bottom: DimensHelper.dimens_10)
                              : const SizedBox.shrink();
                        }
                      },
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),





        ],
      ).paddingOnly(left: DimensHelper.dimens_30, right: DimensHelper.dimens_30, top: DimensHelper.dimens_30),
    );
  }

  //-----filter icon ----
  _buildFilterIcon({required BuildContext context, applyOnPress, resetFilter}) {
    return GestureDetector(
      onTap: () => showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (_) =>  MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => TicketListCubit()),
            BlocProvider(create: (context) => TicketFilterCubit()),
          ],
          child: FilterSheet(applyOnPress: applyOnPress, resetFilter: resetFilter),
        ),
      ),


      child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
            color: ColorHelper.grey200,
          ),
          padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_14, vertical: DimensHelper.dimens_6),
          child: customAssetImage(
              onTap: () =>  showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (_) => MultiBlocProvider(
                      providers: [
                        BlocProvider(create: (context) => TicketListCubit()),
                        BlocProvider(create: (context) => TicketFilterCubit()),
                      ],
                      child: FilterSheet(applyOnPress: applyOnPress, resetFilter: resetFilter),
                ),
              ),
              imgName: AppImages.filterIcon,
              height: DimensHelper.dimens_20)
      ),
    );
  }

  ///--------chips widget-----

  _buildChip({title, color, textColor}){
    return   Align(
      alignment: Alignment.centerLeft,
      child: Chip(
        backgroundColor: color ?? ColorHelper.activeStatusColor,
        deleteIcon: Container(
            decoration: BoxDecoration(
            color: ColorHelper.primaryColor,
            shape: BoxShape.circle, border: Border.all(color: ColorHelper.whiteColor)),
            child: const Icon(Icons.close,color: ColorHelper.whiteColor)),
        onDeleted: (){},
        side:  BorderSide(color: color ?? ColorHelper.activeStatusColor),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(DimensHelper.dimens_12))),
        label: Text(title ?? "Completed",
          style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_14,
              fontWeight: FontWeight.w600,
              color: textColor ?? ColorHelper.whiteColor),
        ),
      ),
    );
  }
}


emptyTicketWidget() {
  return Column(
    children: [
      vGap(4.0.h),
      customAssetImage(imgName: AppImages.emptyTicketIcon, height: 20.0.h),
      vGap(4.0.h),
      Text(AppString.emptyTicketText,
        textAlign: TextAlign.center,
        style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w400,
            color: ColorHelper.emptyGrayColor),
      ),
    ],
  );
}

// showFilterSheet(BuildContext context) {
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//     ),
//     builder: (_) =>
//         BlocProvider(
//           create: (context) => TicketFilterCubit(),
//           child: const FilterSheet(),
//         ),
//   );
// }




// class TicketPage extends StatefulWidget {
//   final dynamic id;
//
//   const TicketPage({super.key, this.id});
//
//   @override
//   State<TicketPage> createState() => _TicketPageState();
// }
//
// class _TicketPageState extends State<TicketPage> {
//   late TicketListCubit cubit;
//
//   @override
//   void initState() {
//     super.initState();
//     cubit = context.read<TicketListCubit>();
//
//     // attach scroll listener
//     cubit.scrollController.addListener(_onScroll);
//
//     // fetch initial tickets
//     cubit.fetchTickets(isInitial: true);
//   }
//
//   void _onScroll() {
//     if (cubit.scrollController.position.pixels >=
//         cubit.scrollController.position.maxScrollExtent - 200) {
//       if (!cubit.isFetching && cubit.hasMoreData) {
//         cubit.fetchTickets();
//       }
//     }
//   }
//
//   @override
//   void dispose() {
//     cubit.scrollController.removeListener(_onScroll);
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
//       floatingActionButton: widget.id == "1"
//           ? const SizedBox()
//           : buildFloatingButton(
//         context: context,
//         onPressed: () {
//           context.pushNamed(
//             RoutePath.addTicketScreen,
//             extra: BlocProvider(
//               create: (context) => AddTicketCubit(),
//               child: const SizedBox.shrink(),
//             ),
//           );
//         },
//         message: "Add Ticket",
//       ),
//       body: Column(
//         children: [
//           _buildAppBar(id: widget.id),
//
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 AppString.ticketList,
//                 style: AppTextStyles().nunitoSansTextStyle(
//                   fontSize: FontHelper.size_16,
//                   fontWeight: FontWeight.w700,
//                   color: ColorHelper.primaryColor,
//                 ),
//               ),
//               _buildFilterIcon(
//                 context: context,
//                 applyOnPress: (selectedDate, selectedLocation, selectedStatus) {
//                   if (selectedDate.toString().isEmpty &&
//                       selectedLocation.toString().isEmpty &&
//                       selectedStatus.toString().isEmpty) {
//                     toastMessage(
//                       'can\'t apply empty filter.',
//                       color: ColorHelper.unusedColor,
//                       position: DelightSnackbarPosition.top,
//                     );
//                   } else {
//                     cubit.applyFilter(
//                       date: selectedDate,
//                       location: selectedLocation,
//                       status: selectedStatus,
//                     );
//                   }
//                 },
//                 resetFilter: () {
//                   cubit.resetFilters();
//                   context.pop();
//                 },
//               ),
//             ],
//           ),
//
//           vGap(2.0.h),
//
//           Expanded(
//             child: BlocBuilder<TicketListCubit, TicketListState>(
//               builder: (context, state) {
//                 if (state is TicketListLoading && state.isFirstFetch) {
//                   return buildDataLoadingWidget();
//                 } else if (state is TicketListError) {
//                   return const Center(child: Text("Something went wrong"));
//                 } else if (state is TicketListDone) {
//                   final list = state.response.data ?? [];
//
//                   if (list.isEmpty) {
//                     return _buildEmptyTicket();
//                   }
//
//                   return RefreshIndicator(
//                     onRefresh: () async {
//                       await cubit.fetchTickets(isInitial: true);
//                     },
//                     child: AnimationLimiter(
//                       child: ListView.separated(
//                         controller: cubit.scrollController,
//                         physics: const AlwaysScrollableScrollPhysics(),
//                         itemCount: list.length + (cubit.hasMoreData ? 1 : 0),
//                         separatorBuilder: (_, __) => vGap(3.0.h),
//                         itemBuilder: (context, index) {
//                           if (index < list.length) {
//                             final item = list[index];
//                             return AnimationConfiguration.staggeredList(
//                               position: index,
//                               duration: const Duration(milliseconds: 400),
//                               child: SlideAnimation(
//                                 verticalOffset: 50.0,
//                                 child: FadeInAnimation(
//                                   child: TicketCard(
//                                     sId: item.sId ?? '',
//                                     issue: item.ticketDetails?.name ?? 'N/A',
//                                     date: item.createdAt ?? '',
//                                     ticketId:
//                                     'Ticket ID: ${item.ticketDetails?.code ?? ''}',
//                                     status: item.status ?? '',
//                                     vessels:
//                                     item.vessel?.vesselName ?? '',
//                                   ),
//                                 ),
//                               ),
//                             );
//                           } else {
//                             // bottom loader
//                             return fixSizeLoader(
//                               color: ColorHelper.goldColor,
//                             ).paddingOnly(
//                                 bottom: DimensHelper.dimens_10);
//                           }
//                         },
//                       ),
//                     ),
//                   );
//                 }
//                 return const SizedBox.shrink();
//               },
//             ),
//           ),
//         ],
//       ).paddingAll(DimensHelper.dimens_30),
//     );
//   }
//
//   //-----filter icon ----
//   _buildFilterIcon({
//     required BuildContext context,
//     required applyOnPress,
//     required VoidCallback resetFilter,
//   }) {
//     return GestureDetector(
//       onTap: () {
//         showModalBottomSheet(
//           context: context,
//           isScrollControlled: true,
//           shape: const RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//           ),
//           builder: (_) => MultiBlocProvider(
//             providers: [
//               BlocProvider.value(value: context.read<TicketFilterCubit>()),
//               BlocProvider.value(value: cubit),
//             ],
//             child: FilterSheet(
//               applyOnPress: applyOnPress,
//               resetFilter: resetFilter,
//             ),
//           ),
//         );
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(DimensHelper.dimens_30),
//           color: ColorHelper.grey200,
//         ),
//         padding: const EdgeInsets.symmetric(
//           horizontal: DimensHelper.dimens_14,
//           vertical: DimensHelper.dimens_6,
//         ),
//         child: customAssetImage(
//           imgName: AppImages.filterIcon,
//           height: DimensHelper.dimens_20,
//         ),
//       ),
//     );
//   }
// }
