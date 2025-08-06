import 'package:technician/logic/cubits/setting_cubit/availablity_cubit/availablity_cubit.dart';
import 'package:technician/utils/export_files.dart';

class AvailablityScreen extends StatelessWidget {
  const AvailablityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(0.0, 5.0.h),
            child: buildAppBar(context: context,
              title: AppString.techAvailablity,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor),
            )),
        bottomNavigationBar: CommonButton(
          onPress: (){},
          bgColor: ColorHelper.primaryColor,
          buttonText: AppString.saveAvailablity,
          toolTipMessage: AppString.saveAvailablity,
          buttonMargin: const EdgeInsets.all(DimensHelper.dimens_30),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildChildAppBar(),
            _buildMainBody()
          ],
        )
      // _buildMainBody()
    );
  }

  //------main - body --------
  _buildMainBody() {
    return BlocBuilder<AvailablityCubit, AvailablityState>(
      builder: (context, state) {
        List<Map<String, dynamic>> currentList;
        var cubit = context.read<AvailablityCubit>();
        if (state is AvailablityUpdated) {
          currentList = state.updatedList;
        } else if (state is AvailablityInitial) {
          currentList = cubit.isAvailableList;
        } else {
          currentList = cubit.isAvailableList;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppString.selectedCat,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_16,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.primaryColor),
            ),

            vGap(1.0.h),

            ListView.separated(
              itemCount: cubit.isAvailableList.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_0),
              itemBuilder: (context, index) {
                var title = currentList[index]['title'] ?? '';
                var isChecked = currentList[index]['check_value'] ?? false;

                return CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  activeColor: ColorHelper.goldColor,
                  checkColor: ColorHelper.whiteColor,
                  side: const BorderSide(color:ColorHelper.greyTitleText,width: 1.4),
                  checkboxShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DimensHelper.dimens_4)),
                  dense: true,
                  title: Text(title,
                    style: AppTextStyles().nunitoSansTextStyle(
                        fontSize: FontHelper.size_16,
                        fontWeight: FontWeight.w500,
                        color: ColorHelper.greyTitleText),
                  ),
                  value: isChecked,
                  onChanged: (newValue) {
                    cubit.updateAvailability(index, newValue);
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                );
              },
            ),


          ],
        );
      },
    ).paddingAll(DimensHelper.dimens_30);
  }


  //-----build screen child appbar---------


  _buildChildAppBar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppString.techAvailablitySub,
          style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w400,
              color: ColorHelper.primaryColor),
        ).paddingOnly(top: DimensHelper.dimens_30, bottom: DimensHelper.dimens_10, left: DimensHelper.dimens_30),

        buildCurvedCardContent()

      ],
    );
  }


}
