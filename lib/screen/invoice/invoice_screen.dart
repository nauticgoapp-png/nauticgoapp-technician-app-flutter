import 'package:technician/utils/export_files.dart';

class InvoicePage extends StatelessWidget {
  const InvoicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildMainBody());
  }



  ///---main body ----
  _buildMainBody(){
    return SingleChildScrollView(
        padding: const EdgeInsets.all(DimensHelper.dimens_30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ListView.separated(
              itemCount: 5,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (BuildContext context, int index) => vGap(4.0.h),
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                  onTap: () {},
                  child:Container(
                    decoration: BoxDecoration(
                      color: ColorHelper.whiteColor,
                      boxShadow: [
                        BoxShadow(
                          offset: const Offset(0, 2),
                          blurRadius: 5,
                          color: Colors.grey.shade200,
                        )],
                      // border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
                    ),
                    padding: const EdgeInsets.all(DimensHelper.dimens_16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: ColorHelper.goldColor,
                                borderRadius: BorderRadius.circular(DimensHelper.dimens_8),
                              ),
                              child:  Text('#INV-842',
                                  style: AppTextStyles().nunitoSansTextStyle(
                                      fontSize: FontHelper.size_14,
                                      fontWeight: FontWeight.w600,
                                      color: ColorHelper.whiteColor)
                              ),
                            ),
                            GestureDetector(
                              onTap: () => context.pushNamed(RoutePath.invoiceViewDetail),
                              child: Row(
                                children:  [
                                  Text(
                                    'View Invoice',
                                    style: AppTextStyles().nunitoSansTextStyle(
                                        fontSize: FontHelper.size_16,
                                        fontWeight: FontWeight.bold,
                                        color: ColorHelper.primaryColor),
                                  ),
                                  const Icon(Icons.chevron_right,color: ColorHelper.primaryColor),
                                ],
                              ),
                            ),
                          ],
                        ),
                        vGap(2.0.h),
                        const Divider(thickness: DimensHelper.dimens_2,color: ColorHelper.textFieldFillColor,height: 0.0),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                titleWidget(text: "Amount (\$)"),
                                subTitleWidget(subText: "\$192.20"),
                              ],
                            ),
                            Container(width: 2,color: ColorHelper.textFieldFillColor,height: DimensHelper.dimens_40),
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    titleWidget(text: "Status"),
                                    subTitleWidget(subText: "Pending"),
                                  ],
                                ),
                                hGap(2.0.w),
                                customAssetImage(imgName: AppImages.statusIcon,height: DimensHelper.dimens_20,bgColor: ColorHelper.goldColor)
                              ],
                            ),
                          ],
                        ).paddingSymmetric(horizontal: DimensHelper.dimens_10),

                      ],
                    ),
                  ),
                );
              },
            ),



          ],
        )
      // .paddingSymmetric(horizontal: DimensHelper.dimens_30),
    );
  }




  Widget titleWidget({String? text}){
    return Text(
      text ?? '',
      style: AppTextStyles().nunitoSansTextStyle(
          fontSize: FontHelper.size_14,
          fontWeight: FontWeight.w400,
          color: ColorHelper.greyTitleText),
    );
  }

  Widget subTitleWidget({String? subText}){
    return Text(
      subText ?? '',
      style: AppTextStyles().nunitoSansTextStyle(
          fontSize: FontHelper.size_16,
          fontWeight: FontWeight.w700,
          color: ColorHelper.primaryColor),
    );
  }



}






