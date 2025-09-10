import 'package:technician/model/setting_model/contact_support_model.dart';
import 'package:technician/utils/export_files.dart';

class ContactAdminViewScreen extends StatelessWidget {
  final ContactSupport item;
  const ContactAdminViewScreen({super.key, required this.item});
  @override
  Widget build(BuildContext context) {
     return Scaffold(
        appBar: PreferredSize(
          preferredSize: Size(0.0, 5.0.h),
          child: buildAppBar(
            context: context,
            title:  "Request #${item.requestNumber ?? ''}",
            // 'Request #SR-1850',
            style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_18,
              fontWeight: FontWeight.w700,
              color: ColorHelper.goldColor,
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: CommonButton(onPress: () => context.pop(),
        bgColor: ColorHelper.primaryColor,
        toolTipMessage: AppString.backToContact,
        buttonText: AppString.backToContact,
        buttonMargin: const EdgeInsets.all(DimensHelper.dimens_30),
        ),
        body: SafeArea(
          child:_buildMain()
        )
      // _buildMain()
    );
  }

  //-----main builder-----


  _buildMain() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_30),
      children:  [
        vGap(2.0.h),
        Align(
          alignment: Alignment.centerLeft,
          child: Text('Sent on ${item.formattedCreatedAt ?? ''}',
              textAlign: TextAlign.center,
              style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_16,
                  height: 4.0,
                  fontWeight: FontWeight.w400,
                  color: ColorHelper.primaryColor)
          ),
        ),


        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(AppString.subject,
                textAlign: TextAlign.center,
                style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_14,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor)
            ),
            manageButton(title: item.status??'',
            // "Under Review",
                color: ColorHelper.inProgressColor),
          ],
        ),
        vGap(1.0.h),
        Text(item.subject ?? '',
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor)
        ),
        Divider(color: ColorHelper.grey200,height: 3.0.h),

        Text(AppString.message,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_14,
                fontWeight: FontWeight.w400,
                color: ColorHelper.primaryColor)
        ),
        vGap(1.0.h),
        Text(item.message ?? '',
            textAlign: TextAlign.start,
            style: AppTextStyles().nunitoSansTextStyle(
                fontSize: FontHelper.size_16,
                fontWeight: FontWeight.w700,
                color: ColorHelper.primaryColor)
        ),
        Divider(color: ColorHelper.grey200,height: 3.0.h),

        vGap(4.0.h),

        Container(
          decoration:  BoxDecoration(
            color: ColorHelper.textFieldFillColor,
            borderRadius: BorderRadius.circular(DimensHelper.dimens_20),
          ),
          padding: const EdgeInsets.all(DimensHelper.dimens_20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Admin Support'.toUpperCase(),
                  style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_14,
                      fontWeight: FontWeight.w400,
                      color: ColorHelper.primaryColor)
              ),
              vGap(1.0.h),
              Text(item.adminResponse??'',
                  // 'Hello Dimitris, thanks for reporting this. We’ve flagged this invoice for review. You’ll receive an update within 24 hours',
                  style: AppTextStyles().nunitoSansTextStyle(
                      fontSize: FontHelper.size_16,
                      fontWeight: FontWeight.w700,
                      color: ColorHelper.primaryColor)
              ),

            ],
          ),
        ),

      ],
    );
  }



//-------- cards-------

  manageButton({onTap, title, color}){
    return GestureDetector(
      onTap: onTap ?? (){},
      child: Container(
        decoration: BoxDecoration(
            color: color ?? ColorHelper.activeStatusColor,
            borderRadius: BorderRadius.circular(DimensHelper.dimens_20)
        ),
        padding: const EdgeInsets.symmetric(horizontal: DimensHelper.dimens_10,vertical: DimensHelper.dimens_4),
        child: Text(title ?? "Edit",style:  AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_14,
            fontWeight: FontWeight.w600,
            color: ColorHelper.whiteColor),),
      ),
    );
  }

}