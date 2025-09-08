import 'package:technician/logic/cubits/dashboard_cubit/available_cubit/availablity_status_cubit.dart';
import 'package:technician/logic/cubits/setting_cubit/availablity_cubit/availablity_cubit.dart';
import 'package:technician/utils/export_files.dart';

class AvailablityScreen extends StatefulWidget {
  const AvailablityScreen({super.key});

  @override
  State<AvailablityScreen> createState() => _AvailablityScreenState();
}

class _AvailablityScreenState extends State<AvailablityScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<AvailablityCubit>().fetchProfileAvailablity());
    super.initState();
  }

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
        bottomNavigationBar: _buildSubmit(),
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
        if (state is AvailablityInitial) {}
        else if(state is AvailablityWaiting){
          return fixSizeLoader(color: ColorHelper.primaryColor,size: 40.0);
        }
        else if (state is AvailablitySuccess) {
          return ListView.separated(
            itemCount: state.responseData?.data?.serviceCategories?.length ?? 0,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) => const SizedBox(height: DimensHelper.dimens_0),
            itemBuilder: (context, index) {
              var title = state.responseData?.data?.serviceCategories?[index].name ?? '';
              bool isChecked = state.responseData?.data?.serviceCategories?[index].isSelected ?? false;
              return CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                activeColor: ColorHelper.goldColor,
                checkColor: ColorHelper.whiteColor,
                side: const BorderSide(color: ColorHelper.greyTitleText, width: 1.4),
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
                  setState(() => state.responseData?.data?.serviceCategories?[index].isSelected = newValue);
                },
                controlAffinity: ListTileControlAffinity.leading,
              );
            },
          );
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

        buildCurvedCardContent(availablityValue: true)

      ],
    );
  }


  //----- submit button-----


  _buildSubmit() {
    return CommonButton(
      onPress: () {
        final state = context
            .read<AvailablityCubit>()
            .state;
        if (state is AvailablitySuccess) {
          final selectedIds = state.responseData?.data?.serviceCategories
              ?.where((item) => item.isSelected == true).map((item) => item.sId).toList() ?? [];

          final params = {
            "type": "p-setting",
            "available": state.responseData?.data?.availability ?? false,
            "serviceCategories": selectedIds
          };

          print("params------->${params}");

          // call API
          context.read<AvailablityStatusCubit>().availablityStatus(params: params);
        }
      },
      bgColor: ColorHelper.primaryColor,
      buttonText: AppString.saveAvailablity,
      toolTipMessage: AppString.saveAvailablity,
      buttonMargin: const EdgeInsets.all(DimensHelper.dimens_30),
    );
  }


// _buildSubmit(){
//    return  CommonButton(
//      onPress: (){
//
//
//        //----handle submit
//
//        context.read<AvailablityStatusCubit>().availablityStatus(params: {
//          "type":"p-setting"
//          ,"available": false
//          ,"serviceCategories":["6889f869292a3fcfa3d4898f","6889f89e292a3fcfa3d48994"]
//        });
//
//      },
//      bgColor: ColorHelper.primaryColor,
//      buttonText: AppString.saveAvailablity,
//      toolTipMessage: AppString.saveAvailablity,
//      buttonMargin: const EdgeInsets.all(DimensHelper.dimens_30),
//    );
// }


}
