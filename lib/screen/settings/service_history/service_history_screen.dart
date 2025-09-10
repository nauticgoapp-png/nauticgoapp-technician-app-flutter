import 'package:technician/logic/cubits/service_history_cubit/service_history_cubit.dart';
 import 'package:technician/screen/settings/payment_dispute/payment_disput.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';

class ServiceHistoryScreen extends StatefulWidget {
  const ServiceHistoryScreen({super.key});

  @override
  State<ServiceHistoryScreen> createState() => _ServiceHistoryScreenState();
}

class _ServiceHistoryScreenState extends State<ServiceHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> tabs = [
    "Completed",
    "Cancelled",
    "Reopened",
    "Assigned",
  ];

  @override
  void initState() {
    super.initState();
    context.read<ServiceHistoryCubit>().fetchList();
    _tabController = TabController(length: tabs.length, vsync: this);

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;
      context.read<ServiceHistoryCubit>().selectButton(_tabController.index);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.serviceHistory,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      body: Column(
        children: [
          vGap(4.0.h),
          TabBar(
            controller: _tabController,
            isScrollable: true,
            labelColor: ColorHelper.whiteColor,
            unselectedLabelColor: ColorHelper.emptyGrayColor,
            dividerColor: Colors.transparent,
            tabAlignment: TabAlignment.start,
            padding: EdgeInsets.zero,
            indicatorSize: TabBarIndicatorSize.tab,
            // padding: EdgeInsets.all(10.0),
            labelStyle: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w600,
              color: ColorHelper.whiteColor,
            ),
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: ColorHelper.goldColor,
            ),
            tabs: tabs.map((t) => Tab(text: t)).toList(),
          ).paddingSymmetric(horizontal: DimensHelper.dimens_20),

          Expanded(child: _buildMainBody()),
        ],
      ),
    );
  }

  Widget _buildMainBody() {
    return BlocBuilder<ServiceHistoryCubit, ServiceHistoryState>(
      builder: (context, state) {
        if (state is ServiceHistoryLoading) {
          return buildDataLoadingWidget(padding: const EdgeInsets.all(DimensHelper.dimens_30,),hight: 18.0.h);
         }
        if (state is ServiceHistoryIssue) {
          return const Center(child: Text("Something went wrong"));
        }
        if (state is ServiceHistoryDone) {
          return TabBarView(
            controller: _tabController,
            children: tabs.map((tabName) {
              final filteredTickets = state.tickets
                  .where((t) => t.status?.toLowerCase() == tabName.toLowerCase())
                  .toList();

              if (filteredTickets.isEmpty) {
                return const Center(child: Text("No records found"));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(DimensHelper.dimens_30),
                physics: const BouncingScrollPhysics(),
                itemCount: filteredTickets.length,
                itemBuilder: (context, index) {
                  final ticket = filteredTickets[index];
                   var status = ticket.status ?? "";
                  return GestureDetector(
                   onTap: () => context.pushNamed(RoutePath.ticketViewDetail,  queryParameters: {'ticketId': ticket.id??''}),
                    child: paymentDisputeCard(
                      labelText1: "Vessel Name",
                      labelText2: "Issue category",
                      labelText3: "Client",
                      labelText4: "Status",
                      labelValue1: ticket.vesselName ?? "",
                      labelValue2: ticket.issueCategory ?? "",
                      labelValue3: ticket.clientName ?? "",
                      labelValue4: status,
                      id: "Invoice #: ${ticket.ticketCode}",
                    ).marginOnly(top: 1.0.h, bottom: 1.0.h),
                  );
                },
              );
            }).toList(),
          );
        }
        return const SizedBox();
      },
    );
  }
}
