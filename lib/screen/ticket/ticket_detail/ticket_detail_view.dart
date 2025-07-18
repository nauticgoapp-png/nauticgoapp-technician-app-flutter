import 'package:technician/utils/export_files.dart';


class TicketViewDetail extends StatelessWidget {
  const TicketViewDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
          child: buildAppBar(context: context,
              title: AppString.ticketInfo,
                style:  AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor),
              )),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CommonButton(
            toolTipMessage: AppString.accept,
            bgColor: ColorHelper.whiteColor,
            borderColor: ColorHelper.goldColor,
            borderWidth: 1.0,
            onPress: () => context.pushNamed(RoutePath.serviceStatusScreen),
                // _showConfirmPaySheet(context),
            child: Text(AppString.accept,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.bold,
                  color: ColorHelper.goldColor),
            ),
            // buttonText: AppString.goToDashboard,

          ),
          vGap(2.0.h),
          CommonButton(
            toolTipMessage: AppString.navigate,
            bgColor: ColorHelper.primaryColor,
            onPress: () => context.pushNamed(RoutePath.serviceStatusScreen),
            buttonText: AppString.navigate,
          ),
          vGap(2.0.h),
        ],
      ).paddingSymmetric(horizontal: DimensHelper.dimens_30),
      body: _buildMainBody()
    );
  }

  //------main - body --------
 _buildMainBody(){

   return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppString.ticketInfoSub,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor),
          ),
          vGap(2.0.h),

          Text(
            AppString.clientInfo,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor),
          ),
          _buildInfoSummary(),
          vGap(2.0.h),

          Text(
            AppString.vessel,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor),
          ),
          _buildTechInfo(),
          vGap(2.0.h),
          Text(
            AppString.issueDetails,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor),
          ),
          vGap(2.0.h),
          _buildIssueDetail(),
          vGap(14.0.h),
        ],
      ).paddingAll(DimensHelper.dimens_30),
    );
 }

 //--------info summary-------
  _buildInfoSummary(){
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
        border: Border.all(color: ColorHelper.grey200),
      ),
      padding: const EdgeInsets.all(DimensHelper.dimens_14),
      margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // vGap(1.0.h),
          comTile(
              icon: AppImages.personIcon,
              h: 26.0,
              text: "Name",subText: 'Andreas Nikolaou'),
          comTile(
              icon: AppImages.emailFileIcon,
              h: 22.0,

              text: 'Email Address',subText: 'andreas.nik@gmail.com'),
          comTile(
              icon: AppImages.phoneIcon,
              h: 26.0,
              text: 'Contact Number', subText: '+30 699 889 3245')
        ],
      ),
    );
  }

  //--------_buildIssueDetail-------
  _buildIssueDetail(){
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
        border: Border.all(color: ColorHelper.grey200),
      ),
      padding: const EdgeInsets.all(DimensHelper.dimens_14),
      margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          vGap(1.0.h),
          titleWidget(text: "Reported"),
          subTitleWidget(subText: '02 July, 2025 – 16:22'),
          vGap(1.0.h),
          titleWidget(text: 'Urgency'),
          subTitleWidget(subText: 'High'),
          vGap(1.0.h),
          titleWidget(text: 'Description'),
          subTitleWidget(subText: 'Engine stalls when throttling past 1500 RPM. Rough vibrations, no visible smoke.'),

          vGap(1.0.h),
          titleWidget(text: 'Attachments'),
          vGap(1.0.h),
          _buildAttachments(image : AppImages.tempImg),
        ],
      ),
    );
  }

  //-------attachments---------
  _buildAttachments({image}){
    return SizedBox(
      height: DimensHelper.dimens_120,
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: 10,
          // padding: EdgeInsets.symmetric(horizontal: 16),
          separatorBuilder: (_, __) => SizedBox(width: 4.0.w),
          itemBuilder: (context, index) => ClipRRect(
            borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
            child: customAssetImage(
              imgName: image,
            ),
          )

      ),
    );

  }

//---------technician Info-------
 _buildTechInfo(){
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
        border: Border.all(color: ColorHelper.grey200),
      ),
      padding: const EdgeInsets.all(DimensHelper.dimens_20),
      margin: const EdgeInsets.symmetric(vertical: DimensHelper.dimens_8),
    child:  Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                infoContent(),
                vGap(1.0.h),
                infoContent(title: 'Marina',subTitle: 'Saronic Gulf'),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                infoContent(title: 'Type\t\t\t\t', subTitle: 'Bavaria Cruiser'),
                vGap(1.0.h),
                infoContent(title: 'Map Link', subTitle: 'Open Map'),
              ],
            ),
          ],
        ),

        vGap(2.0.h),

        opnMapButton(
            onPressed: (){},

        )

      ],
    ),

    );
 }
}

comTile({String? text, subText, icon, h}){
  return ListTile(
    contentPadding: EdgeInsets.zero,
    leading: customAssetImage(imgName: icon, height: h?? 3.0.h),
    title: titleWidget(text: text),
    subtitle: subTitleWidget(subText: subText),
  );
}


Widget titleWidget({String? text}){
  return Text(
   text ?? AppString.vesselName,
    style: AppTextStyles().nunitoSansTextStyle(
        fontSize: FontHelper.size_14,
        height: 0.2.h,
        fontWeight: FontWeight.w400,
        color: ColorHelper.greyTitleText),
  );
}

Widget subTitleWidget({String? subText}){
  return Text(
    subText ?? 'Ion Spirit – Bavaria Cruiser 46',
    style: AppTextStyles().nunitoSansTextStyle(
        fontSize: FontHelper.size_16,
        fontWeight: FontWeight.w700,
        color: ColorHelper.primaryColor),
  );
}

Widget infoContent({String? title, subTitle}){
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title ?? "Name",
        style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_14,
            fontWeight: FontWeight.w400,
            color: ColorHelper.greyTitleText),
      ),
      // vGap(1.0.h),
      Text(subTitle ?? "George Petros",
        style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w700,
            color: ColorHelper.primaryColor),
      ),
    ],
  );
}

Widget etsText({title, titleStyle, subTitle, subStyle}){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title ?? 'Service Fee',
        style: titleStyle ?? AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_14,
            fontWeight: FontWeight.w500,
            color: ColorHelper.goldColor),
      ),
      Text(subTitle ?? '100.00',
        style: subStyle ?? AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_14,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor),
      ),
    ],
  ).paddingOnly(bottom: DimensHelper.dimens_14);
}

