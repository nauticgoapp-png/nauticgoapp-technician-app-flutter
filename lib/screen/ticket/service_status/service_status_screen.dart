import 'package:technician/logic/cubits/service_status_cubit/service_status_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/text_fiels.dart';

class ServiceStatusScreen extends StatelessWidget {
  const ServiceStatusScreen({super.key});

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
    return  BlocBuilder<ServiceStatusCubit, ServiceStatusState>(
      builder: (context, state) {
        final cubit = context.read<ServiceStatusCubit>();
        // final selected = cubit.value;
        int selected = 0;
        if (state is ServiceStatusLoaded) {
          selected = state.selectedIndex;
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
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    return RadioListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      value: index,
                      groupValue: selected,
                      activeColor: ColorHelper.goldColor,
                      onChanged: (val) => cubit.radioSet(val!),
                      title: Text(
                        "Number $index",
                        style: AppTextStyles().nunitoSansTextStyle(
                          fontSize: FontHelper.size_16,
                          fontWeight: FontWeight.w700,
                          color: ColorHelper.primaryColor,
                        ),
                      ),
                    );
                  },
                ),
          
                //------eta -----
          
                Text(
                  AppString.eta,
                  style: AppTextStyles().nunitoSansTextStyle(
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
                  hintText: "Enter ${AppString.eta}"),

                vGap(2.0.h),
                //------notes -----
          
                Text(
                  AppString.diagnosisNotes,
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
                  hintText: AppString.notes),
                vGap(2.0.h),
                //------Upload Photo - Before -----
          
                Text(
                  AppString.beforeUploadPhoto,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),
          
                AbsorbPointer(
                  child: CommonTextField(
                    controller: cubit.beforeController,
                    currentFocus: cubit.beforeFocusNode,
                    nextFocus: cubit.afterFocusNode,
                    hintText: AppString.chooseAttachments,
                  suffixIcon: const Icon(Icons.attach_file,color: ColorHelper.greyTitleText),
                  ),
                ),
                vGap(2.0.h),

                //------Upload Photo - After -----

                Text(
                  AppString.afterUploadPhoto,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(1.0.h),

                AbsorbPointer(
                  child: CommonTextField(
                    controller: cubit.afterController,
                    currentFocus: cubit.afterFocusNode,
                    nextFocus: cubit.etaFocusNode,
                    hintText: AppString.chooseAttachments,
                    suffixIcon: const Icon(Icons.attach_file,color: ColorHelper.greyTitleText),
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

