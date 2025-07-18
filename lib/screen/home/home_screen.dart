import 'package:technician/utils/export_files.dart';
import 'assign_job_card.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(DimensHelper.dimens_30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Flexible(child: _buildCard()),
                  hGap(8.0.w),
                  Flexible(child: _buildCard(
                    title: AppString.unpaidInvoices,
                    subtitle: AppString.unpaidInvoicesSub,
                  )),
                ],
              ),
      
              vGap(2.0.h),
      
              Text(AppString.assignedJobs,
                style:  AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w700,
                    color: ColorHelper.primaryColor),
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
                        onDelete: () => print("Delete tapped")
                    ),
                  );
                },
              )
      
      
            ],
          )
        // .paddingSymmetric(horizontal: DimensHelper.dimens_30),
      ),
    );
  }



  //--------build card widget-----

_buildCard({title, subtitle}){
    return Container(
      padding: const EdgeInsets.all(DimensHelper.dimens_10),
      // margin: EdgeInsets.symmetric(horizontal: DimensHelper.dimens_30),
      width: 50.0.w,
      decoration: BoxDecoration(
        color: ColorHelper.whiteColor,
        borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
        // border: Border.all(color: ColorHelper.goldColor),
          boxShadow: [  BoxShadow(
              color: Colors.black.withOpacity(0.14),
              blurRadius: 4.0,
              offset: const Offset(0.0, 0.0)
          )]
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title ?? AppString.todayTicket,
          style:  AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_14,
              fontWeight: FontWeight.w500,
              color: ColorHelper.greyTitleText),
      ),
          vGap(0.5.h),
          Text(subtitle ?? AppString.todayTicketSub,
            style:  AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor),
          ),
        ],
      ),

    );
}


}









