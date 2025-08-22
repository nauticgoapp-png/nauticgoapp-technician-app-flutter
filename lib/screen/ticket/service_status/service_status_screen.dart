import 'package:technician/logic/cubits/service_status_cubit/service_status_cubit.dart';
import 'package:technician/model/ticket_model/status_model.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';
import 'package:technician/widget/text_fiels.dart';

class ServiceStatusScreen extends StatefulWidget {
  final String? ticketId;
  const ServiceStatusScreen({super.key, this.ticketId});

  @override
  State<ServiceStatusScreen> createState() => _ServiceStatusScreenState();
}

class _ServiceStatusScreenState extends State<ServiceStatusScreen> {

  @override
  void initState() {
    context.read<ServiceStatusCubit>().fetchStatus(sid: widget.ticketId);
    super.initState();

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.serviceStatus,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      body: _buildMainBody(),
    );
  }

  Widget _buildMainBody() {
    return BlocBuilder<ServiceStatusCubit, ServiceStatusState>(
      builder: (context, state) {
        final cubit = context.read<ServiceStatusCubit>();
        int selected = 0;

        List<StatusHistory> statusHistory = [];
        String? eta;
        String? diagnosisNote;
        List<String> beforeUploads = [];
        List<String> afterUploads = [];

        if (state is ServiceStatusLoaded) {
          selected = state.selectedIndex;
        }
        if (state is statusSuccess) {
          statusHistory = state.response.data?.statusHistory ?? [];
          eta = state.response.data?.eta?.toString();
          diagnosisNote = state.response.data?.diagnosisNote?.toString();
          beforeUploads = state.response.data?.beforeAfterUploads?.before ?? [];
          afterUploads = state.response.data?.beforeAfterUploads?.after ?? [];
          selected = state.selectedIndex;
        }

        if (state is statusWaiting) {
          return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 6,
            separatorBuilder: (context, index) => vGap(DimensHelper.dimens_20),
            itemBuilder: (context, index) {
              return shimmerPlaceholder(height: DimensHelper.dimens_40, radius: 20.0);
            },
          );
        }

        if (state is statusError) {
          return const Center(child: Text("Something went wrong!"));
        }

        return SingleChildScrollView(
          child: Form(
            key: cubit.form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppString.ticketInfoSub,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(2.0.h),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: statusHistory.length,
                  itemBuilder: (context, index) {
                    final statusItem = statusHistory[index];
                    return RadioListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      value: index,
                      groupValue: selected,
                      activeColor: ColorHelper.goldColor,
                      onChanged: statusItem.completed == true
                          ? null
                          : (val) {
                        if (val != null) {
                          cubit.radioSet(val as int);
                        }
                      },
                      title: Text(
                        statusItem.status ?? "",
                        style: statusItem.completed == true
                            ? AppTextStyles().nunitoSansTextStyle(
                          fontSize: FontHelper.size_16,
                          fontWeight: FontWeight.w700,
                          color: ColorHelper.primaryColor,
                          decoration: TextDecoration.lineThrough,
                        )
                            : AppTextStyles().nunitoSansTextStyle(
                          fontSize: FontHelper.size_16,
                          fontWeight: FontWeight.w700,
                          color: ColorHelper.primaryColor,
                        ),
                      ),
                      secondary: Icon(
                        statusItem.completed == true ? Icons.check : Icons.info_outline,
                        color: statusItem.completed == true
                            ? ColorHelper.goldColor
                            : ColorHelper.unusedColor,
                      ),
                    );
                  },
                ),

                // ------ ETA -----
                Text(AppString.eta, style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_14,
                  fontWeight: FontWeight.w400,
                  color: ColorHelper.primaryColor,
                ),
                ),
                vGap(1.0.h),
                CommonTextField(
                  controller: cubit.etaController,
                  currentFocus: cubit.etaFocusNode,
                  nextFocus: cubit.diagnosisNotesFocusNode,
                  hintText: "Enter ${AppString.eta}",
                ),

                vGap(2.0.h),
                // ------ Notes -----
                Text(AppString.diagnosisNotes,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),
                CommonTextField(
                  controller: cubit.diagnosisNotesController,
                  currentFocus: cubit.diagnosisNotesFocusNode,
                  nextFocus: cubit.beforeFocusNode,
                  maxLine: 3,
                  hintText: AppString.notes,
                ),

                vGap(2.0.h),
                // ------ Before Uploads -----
                Text(AppString.beforeUploadPhoto,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),
                if (beforeUploads.isNotEmpty)
                  Wrap(
                    children: beforeUploads.map((url) =>
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Image.network(url, height: 60, width: 60, fit: BoxFit.cover),
                        )).toList(),
                  )
                else
                  AbsorbPointer(
                    child: CommonTextField(
                      controller: cubit.beforeController,
                      currentFocus: cubit.beforeFocusNode,
                      nextFocus: cubit.afterFocusNode,
                      hintText: AppString.chooseAttachments,
                      suffixIcon: const Icon(Icons.attach_file, color: ColorHelper.greyTitleText),
                    ),
                  ),

                vGap(2.0.h),
                // ------ After Uploads -----
                Text(AppString.afterUploadPhoto,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),
                if (afterUploads.isNotEmpty)
                  Wrap(
                    children: afterUploads.map((url) =>
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Image.network(url, height: 60, width: 60, fit: BoxFit.cover),
                        )).toList(),
                  )
                else
                  AbsorbPointer(
                    child: CommonTextField(
                      controller: cubit.afterController,
                      currentFocus: cubit.afterFocusNode,
                      nextFocus: cubit.etaFocusNode,
                      hintText: AppString.chooseAttachments,
                      suffixIcon: const Icon(Icons.attach_file, color: ColorHelper.greyTitleText),
                    ),
                  ),

                vGap(4.0.h),
                CommonButton(
                  toolTipMessage: AppString.markCompleted.toUpperCase(),
                  bgColor: ColorHelper.primaryColor,
                  onPress: () => context.pushNamed(RoutePath.newInvoiceScreen),
                  buttonText: AppString.markCompleted.toUpperCase(),
                ),
                vGap(10.0.h),
              ],
            ),
          ),
        );
      },
    ).paddingAll(DimensHelper.dimens_30);
  }

}