import 'package:technician/utils/export_files.dart';
import '../ticket/new_invoice/invoice_summery_card_widget.dart';


class PaymentStatus extends StatelessWidget {
  const PaymentStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
            preferredSize: Size(0.0, 5.0.h),
            child: buildAppBar(context: context,
              title: AppString.paymentStatus,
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
              toolTipMessage: AppString.sendReminderEmail,
              bgColor: ColorHelper.whiteColor,
              borderColor: ColorHelper.goldColor,
              borderWidth: 1.0,
              onPress: () {},
              child: Text(AppString.sendReminderEmail,
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_18,
                    fontWeight: FontWeight.bold,
                    color: ColorHelper.goldColor),
              ),
            ),
            vGap(2.0.h),
            CommonButton(
              toolTipMessage: AppString.reportDisputeToAdmin,
              bgColor: ColorHelper.primaryColor,
              onPress: (){},
              buttonText: AppString.reportDisputeToAdmin,
            ),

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
            AppString.paymentStatusSub,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor),
          ),
          vGap(2.0.h),

          InvoiceSummeryCard(
              labelText1 : "Labor",
              labelText2 : "Parts",
              labelText3 : "Travel",
              labelText4 : "VAT(24%)",
              vessel: "\$160.00",
              id: "#NE-8421 – High",
              issueCategory: "\$35.00",
              client: "\$20.00",
              location: "\$51.60",
              amount: "266.60",
              onEdit: () => print("Edit tapped"),
              onDelete: () => print("Delete tapped")
          ),

          vGap(2.0.h),

          Text(
            AppString.issueDetails,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor),
          ),

          vGap(1.0.h),

          _buildIssueDetail(),

          vGap(30.0.h),
        ],
      ).paddingAll(DimensHelper.dimens_30),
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


