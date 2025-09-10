import 'package:technician/logic/cubits/contact_suppor_cubit/contact_admin_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';

import 'contact_card.dart';

class ContactAdminScreen extends StatefulWidget {
  const ContactAdminScreen({super.key});

  @override
  State<ContactAdminScreen> createState() => _ContactAdminScreenState();
}

class _ContactAdminScreenState extends State<ContactAdminScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ContactAdminCubit>().fetchSupportList();
  }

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

      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed(RoutePath.contactAdminFormScreen),
        backgroundColor: ColorHelper.goldColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(DimensHelper.dimens_100)),
        ),
        tooltip: 'Add Request',
        child: Icon(Icons.add, color: ColorHelper.whiteColor, size: 4.0.h),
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
          BlocBuilder<ContactAdminCubit, ContactAdminState>(
            builder: (context, state) {
              if (state is ContactAdminWaiting) {
                return buildDataLoadingWidget();
              } else if (state is ContactAdminSuccess) {
                final supportList = state.response.data?.contactSupports ?? [];

                if (supportList.isEmpty) {
                  return const Center(child: Text("No support requests found"));
                }

                return ListView.separated(
                  separatorBuilder: (context, index) => vGap(1.0.h),
                  itemCount: supportList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = supportList[index];

                    return InkWell(
                      borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
                      onTap: () => context.pushNamed(
                        RoutePath.contactAdminViewScreen,
                        extra: item, // pass the full object if needed
                      ),
                      child: ContactCard(
                        id: "#${item.requestNumber ?? ''}",
                        request: item.subject ?? '',
                        date: item.formattedCreatedAt ?? '',
                        status: item.status ?? '',
                        message: item.message ?? '',
                      ).marginOnly(
                        top: 1.0.h,
                        bottom: 1.0.h,
                      ),
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            },
          )


        ],
      ).paddingAll(DimensHelper.dimens_30),
    );
  }
}
