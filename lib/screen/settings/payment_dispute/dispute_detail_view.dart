import 'package:technician/screen/settings/payment_dispute/payment_disput.dart';
import 'package:technician/utils/export_files.dart';

class DisputeDetailScreen extends StatelessWidget {
  const DisputeDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.disputeDetailView,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CommonButton(onPress: (){},
            buttonText:AppString.sendReminderEmail,
            buttonTextColor: ColorHelper.goldColor,
            bgColor: ColorHelper.whiteColor,
            borderWidth: DimensHelper.dimens_1,
            borderColor: ColorHelper.goldColor,
          ),
          vGap(2.0.h),
          CommonButton(onPress: (){},
            buttonText: AppString.contactAdmin.toUpperCase(),
            bgColor: ColorHelper.primaryColor,
          )
        ],
      ).paddingAll(DimensHelper.dimens_30),

     body: _buildMainBody(),
    );
  }


  //------build main body -----

  _buildMainBody(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppString.disputeDetailViewSub,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w400,
            color: ColorHelper.primaryColor,
          ),
        ),
        vGap(2.0.h),
        paymentDisputeCard(
          labelText1: "Viewed",
          labelText2: "Current Status",
          labelValue1: "6 July 2025",
          labelValue2: "Under Review",
          id: "Invoice #: INV-8421",
          noView: true
        ),


    vGap(2.0.h),
        paymentDisputeCard(
          labelText1: "Vessel Name",
          labelText2: "Amount",
          labelText3: "Sent Date",
          labelText4: "Status",
          labelText5: "Dispute Reason",
          labelText6: "Payment Method",

          labelValue1: "Aegean Pearl",
          labelValue2: "\$305.00",
          labelValue3: "5 July 2025",
          labelValue4: "Disputed",
          labelValue5: "Payment mismatch",
          labelValue6: "Visa **** 3421",
            noId: true,
          noView: true
        ),

        vGap(2.0.h),

        Text(
          AppString.technicalNotes,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w400,
            color: ColorHelper.primaryColor,
          ),
        ),


        vGap(1.0.h),

        Text(
          AppString.technicalNotesSub,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_16,
            fontWeight: FontWeight.w700,
            color: ColorHelper.primaryColor,
          ),
        ),



      ],
    ).paddingAll(DimensHelper.dimens_30);
  }

}





