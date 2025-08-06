import 'package:technician/logic/cubits/contact_support_cubit/contact_support_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/text_fiels.dart';
import '../../../common /submit_req_bottom_sheet.dart';

class ContactAdminFormScreen extends StatelessWidget {
  const ContactAdminFormScreen({super.key});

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
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: CommonButton(onPress: () => _showSubmitRequestSheet(context),
        bgColor: ColorHelper.primaryColor,
        toolTipMessage: AppString.backToContact,
        buttonText: AppString.submitRequest,
        buttonMargin: const EdgeInsets.all(DimensHelper.dimens_30),
      ),
      body: _buildMainBody(),
    );
  }

  Widget _buildMainBody() {
    return BlocBuilder<ContactSupportCubit, ContactSupportState>(
      builder: (context, state) {
        ContactSupportCubit cubit = context.read<ContactSupportCubit>();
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

              //------subject -----

              Text(
                AppString.subject,
                style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_14,
                  fontWeight: FontWeight.w400,
                  color: ColorHelper.primaryColor,
                ),
              ),
              vGap(1.0.h),

              CommonTextField(
                  controller: cubit.subjectController,
                  currentFocus: cubit.subjectFocusNode,
                  nextFocus: cubit.messageFocusNode,
                  hintText: AppString.enterSubject),

              vGap(2.0.h),


              //------message -----

              Text(
                AppString.message,
                style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_14,
                  fontWeight: FontWeight.w400,
                  color: ColorHelper.primaryColor,
                ),
              ),
              vGap(1.0.h),

              CommonTextField(
                maxLine: 4,
                  controller: cubit.messageController,
                  currentFocus: cubit.messageFocusNode,
                  nextFocus: cubit.attachmentFocusNode,
                  hintText: AppString.enterMessage),

              vGap(2.0.h),

              //------message -----

              Text(
                AppString.attachments,
                style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_14,
                  fontWeight: FontWeight.w400,
                  color: ColorHelper.primaryColor,
                ),
              ),
              vGap(1.0.h),

              AbsorbPointer(
                child: CommonTextField(
                    controller: cubit.attachmentController,
                    currentFocus: cubit.attachmentFocusNode,
                    nextFocus: cubit.subjectFocusNode,
                    hintText: AppString.chooseAttachments,
                  suffixIcon: const Icon(Icons.attach_file,color: ColorHelper.greyTitleText)
                ),
              ),
            ],
          ).paddingAll(DimensHelper.dimens_30),
        );
      },
    );
  }
}


//-------submit req sheet here------

void _showSubmitRequestSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => const SubmitReqSheet(),
  );
}
