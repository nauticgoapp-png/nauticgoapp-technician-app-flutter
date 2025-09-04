import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:technician/extension/date_time_picker_extension.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_filter_cubit.dart';
import 'package:technician/logic/cubits/ticket_cubit/ticket_list_cubit/ticket_list_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/text_fiels.dart';

class FilterSheet extends StatelessWidget {
  final applyOnPress;
  final resetFilter;

  const FilterSheet({super.key, this.applyOnPress, this.resetFilter});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => TicketListCubit()),
        BlocProvider(create: (context) => TicketFilterCubit()),
      ],
      child: BlocConsumer<TicketFilterCubit, TicketFilterState>(
        listener: (context, state) {},
        builder: (context, state) {
          final cubit = context.read<TicketFilterCubit>();

          return Container(
            padding: const EdgeInsets.all(DimensHelper.dimens_24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(AppString.filterTicket, style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_18,
                      fontWeight: FontWeight.bold,
                      color: ColorHelper.goldColor)),
                ),
                vGap(1.0.h),
                Center(
                  child: Text(AppString.filterTicketSub, style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_16,
                      fontWeight: FontWeight.w400,
                      color: ColorHelper.primaryColor)),
                ),
                vGap(3.0.h),
                // Text(AppString.date, style: AppTextStyles().nunitoSansTextStyle(
                //     fontSize: FontHelper.size_14,
                //     fontWeight: FontWeight.w400,
                //     color: ColorHelper.primaryColor)),
                // vGap(1.0.h),

                GestureDetector(
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    context.read<TicketFilterCubit>().showDateTimePicker(context);
                  },
                  child: AbsorbPointer(
                    child: CommonTextField(
                      readOnly: true,
                      controller: cubit.dateController,
                      currentFocus: cubit.dateFocusNode,
                      nextFocus: cubit.locationFocusNode,
                      hintText: AppString.chooseDate,
                      icon: InkWell(
                          onTap: () => context.read<TicketFilterCubit>().showDateTimePicker(context),
                          child: const Icon(Icons.date_range, color: ColorHelper.greyTitleText)),
                    ),
                  ),
                ),
                vGap(3.0.h),
                // Text(AppString.location, style: AppTextStyles().nunitoSansTextStyle(
                //     fontSize: FontHelper.size_14,
                //     fontWeight: FontWeight.w400,
                //     color: ColorHelper.primaryColor)),
                // vGap(1.0.h),
                CommonTextField(
                  readOnly: false,
                  controller: cubit.locationController,
                  currentFocus: cubit.locationFocusNode,
                  nextFocus: cubit.statusFocusNode,
                  hintText: AppString.chooseLocation,
                  icon: const Icon(Icons.location_on_outlined, color: ColorHelper.greyTitleText),
                ),

                vGap(3.0.h),
                // Text(AppString.status, style: AppTextStyles().nunitoSansTextStyle(
                //     fontSize: FontHelper.size_14,
                //     fontWeight: FontWeight.w400,
                //     color: ColorHelper.primaryColor)),
                // vGap(1.0.h),


                Container(
                  height: 6.5.h,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                      color: ColorHelper.grey200,
                      border: Border.all(color: Colors.transparent),
                      borderRadius: const BorderRadius.all(Radius.circular(DimensHelper.dimens_12))),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton2(
                      hint: const Text('Select ${AppString.status}',
                        style: TextStyle(color: ColorHelper.greyColor,
                            fontWeight: FontHelper.medium, fontSize: FontHelper.size_14),
                      ),
                      items: cubit.dropDownQuestion,
                      value: cubit.statusController.text.isEmpty ?
                      null :
                      cubit.statusController.text,
                      style: const TextStyle(color: ColorHelper.greyColor,
                          fontWeight: FontHelper.medium, fontSize: FontHelper.size_14),
                      onChanged: (String? value) {
                        if (value != null) {
                          cubit.updateDropdownValue(value);
                        }
                      },
                      iconStyleData: const IconStyleData(
                        openMenuIcon: Icon(Icons.keyboard_arrow_up_rounded, color: ColorHelper.greyTitleText),
                        icon: Icon(Icons.keyboard_arrow_down_rounded, color: ColorHelper.greyTitleText),
                        iconEnabledColor: ColorHelper.blackColor,
                        iconDisabledColor: ColorHelper.blackColor,
                      ),
                      dropdownStyleData: DropdownStyleData(
                          padding: EdgeInsets.zero,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(DimensHelper.dimens_16),
                            border: Border.all(color: ColorHelper.greyTitleText, width: 0.5),
                            color: ColorHelper.bgColor,
                          ),
                          elevation: 0
                      ),
                      buttonStyleData: const ButtonStyleData(
                        width: double.infinity,
                      ),
                    ),
                  ),
                ),


                vGap(4.0.h),

                Row(
                  children: [
                    Expanded(
                      child: CommonButton(
                        bgColor: ColorHelper.whiteColor,
                        borderColor: ColorHelper.goldColor,
                        borderWidth: 1.0,
                        onPress: () {
                          cubit.locationController.clear();
                          cubit.dateController.clear();
                          cubit.statusController.clear();
                          resetFilter();
                        },
                        child: Text(AppString.resetFilter.toUpperCase(),
                          style: AppTextStyles().nunitoSansTextStyle(
                              fontSize: FontHelper.size_14,
                              fontWeight: FontWeight.bold,
                              color: ColorHelper.goldColor),
                        ),
                        // buttonText: AppString.goToDashboard,

                      ),
                    ),

                    hGap(4.0.h),
                    Expanded(
                      child: CommonButton(
                        bgColor: ColorHelper.primaryColor,
                        onPress: () {
                          final cubit = context.read<TicketFilterCubit>();
                          final selectedDate = cubit.dateController.text;
                          final selectedLocation = cubit.locationController.text;
                          final selectedStatus = cubit.statusController.text;
                          applyOnPress(selectedDate, selectedLocation, selectedStatus);
                          context.pop();
                        },
                        child: Text(AppString.applyFilter.toUpperCase(),
                          style: AppTextStyles().nunitoSansTextStyle(
                              fontSize: FontHelper.size_14,
                              fontWeight: FontWeight.bold,
                              color: ColorHelper.whiteColor),
                        ),
                      ),
                    ),
                  ],
                ),


                vGap(2.0.h)
              ],
            ),
          );
        },
      ),
    );
  }
}