import 'package:technician/logic/cubits/ticket_cubit/ticket_filter_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/filter_sheet.dart';

import '../home/assign_job_card.dart';


class TicketPage extends StatelessWidget {
  const TicketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(DimensHelper.dimens_30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              emptyTicketWidget(),
      
              vGap(4.0.h),
      
      
      
              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppString.ticketList,
                      style: AppTextStyles().nunitoSansTextStyle(
                          fontSize: FontHelper.size_16,
                          fontWeight: FontWeight.w700,
                          color: ColorHelper.primaryColor),
                    ),
      
                    _buildFilterIcon(context)
                  ]
              ),
      
      
              vGap(2.0.h),
      
              Row(
                children: [
                  _buildChip(),
                  hGap(4.0.w),
                  _buildChip(title: 'in_progess', color: ColorHelper.inProgressColor),
                ],
              ),
      
              vGap(2.0.h),
      
              ListView.separated(
                itemCount: 5,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (BuildContext context, int index) => vGap(4.0.h),
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () {},
                    child: AssignJobCard(
                        vessel: "Bavaria Cruiser 44",
                        id: "#NE-8421 – High",
                        issueCategory: "Engine Failure",
                        client: "Andreas Nikolaou",
                        location: "37.21° N, 23.63° E",
                        onEdit: () => print("Edit tapped"),
                        fallBack: (){
                          print("data==========>");
                        },
                        onDelete: () => print("Delete tapped")
                    ),
                  );
                },
              ),
      
      
              vGap(2.0.h),
      
      
            ],
          )
        // .paddingSymmetric(horizontal: DimensHelper.dimens_30),
      ),
    );
  }

  //-----filter icon ----

  _buildFilterIcon(BuildContext context) {
    return GestureDetector(
      onTap: () => showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (_) => BlocProvider(
          create: (context) => TicketFilterCubit(),
          child: const FilterSheet(),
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
                builder: (_) => BlocProvider(
                  create: (context) => TicketFilterCubit(),
                  child: const FilterSheet(),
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

showFilterSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) =>
        BlocProvider(
          create: (context) => TicketFilterCubit(),
          child: const FilterSheet(),
        ),
  );
}


