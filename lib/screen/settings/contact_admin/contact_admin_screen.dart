import 'package:technician/utils/export_files.dart';

import 'contact_card.dart';

class ContactAdminScreen extends StatelessWidget {
  const ContactAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.contactAdmin,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      
      floatingActionButton: FloatingActionButton(onPressed: () => context.pushNamed(RoutePath.contactAdminFormScreen),
      backgroundColor: ColorHelper.goldColor,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(DimensHelper.dimens_100))),
        tooltip: 'Add Request',
        child: Icon(Icons.add,color: ColorHelper.whiteColor,size: 4.0.h),
      ),
      
      body: _buildMainBody(),
    );
  }

  Widget _buildMainBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppString.contactAdminSub,
            style: AppTextStyles().nunitoSansTextStyle(
              fontSize: FontHelper.size_16,
              fontWeight: FontWeight.w400,
              color: ColorHelper.primaryColor,
            ),
          ),

          vGap(2.0.h),
          ListView.separated(
              separatorBuilder: (context, index) => vGap(1.0.h),
              itemCount: 4,
              shrinkWrap: true,
              itemBuilder: (context, index){
                return  InkWell(
                  borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
                  onTap: () => context.pushNamed(RoutePath.contactAdminViewScreen),
                  child: const ContactCard(
                    id: '#SR-1853',
                    request: "#SR-1853",
                    date: '20 Jun 2025',
                    status: "Under Review",
                    message: "Hello, I review",
                  ).marginOnly(top: 1.0.h, bottom: 1.0.h),
                );

          },
          ),

        ],
      ).paddingAll(DimensHelper.dimens_30),
    );
  }
}
