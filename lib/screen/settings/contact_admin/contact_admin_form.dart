import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' show basename;
import 'package:technician/logic/cubits/contact_suppor_cubit/contact_admin_cubit.dart';
import 'package:technician/logic/cubits/contact_support_cubit/contact_support_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/widget/text_fiels.dart';
import '../../../common /showPermission_dialog.dart';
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
      floatingActionButton: BlocBuilder<ContactAdminCubit, ContactAdminState>(
        builder: (context, state) {

          if(state is ContactSubmitWaiting){
            return fixSizeLoader(color: ColorHelper.primaryColor, size: DimensHelper.dimens_40);
            // return const CircularProgressIndicator();
          }
          return CommonButton(onPress: () {
           if (context.read<ContactAdminCubit>().globleKey.currentState!.validate()) {
              context.read<ContactAdminCubit>().updateServiceStatus(context: context);
               }else{

            }
            },

          // => showSubmitRequestSheet(context),
            bgColor: ColorHelper.primaryColor,
            toolTipMessage: AppString.backToContact,
            buttonText: AppString.submitRequest,
            buttonMargin: const EdgeInsets.all(DimensHelper.dimens_30),
          );
        },
      ),
      body: _buildMainBody(),
    );
  }

  Widget _buildMainBody() {
    return BlocBuilder<ContactAdminCubit, ContactAdminState>(
      builder: (context, state) {
        if (state is ContactAdminSuccess) {
          // showSubmitRequestSheet(context);
        }
        ContactAdminCubit cubit = context.read<ContactAdminCubit>();
        return SingleChildScrollView(
          child: Form(
            key:  cubit.globleKey,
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
                    errorMessage: "please ${AppString.enterSubject.toLowerCase()}",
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
                    errorMessage: "please ${AppString.enterMessage.toLowerCase()}",
                    hintText: AppString.enterMessage),


                Text(
                   'Note : Message must be at least 10 characters long.',
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_12,
                    fontWeight: FontWeight.w400,
                    height: 4.0,
                    color: ColorHelper.goldColor,
                  ),
                ),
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

                GestureDetector(
                  onTap: () {
                    showImagePickerDialog(
                      title: "upload image or file",
                      context: context,
                      fileOnTap: () {
                        cubit.uploadAttachment(context: context, pickerSource: 'local_file');
                        Navigator.pop(context);
                      },
                      galleryOnTap: () {
                        cubit.uploadAttachment(context: context, pickerSource: ImageSource.gallery);
                        Navigator.pop(context);
                      },
                    );
                  },
                  child: AbsorbPointer(
                    child: CommonTextField(
                        controller: cubit.attachmentController,
                        currentFocus: cubit.attachmentFocusNode,
                        nextFocus: cubit.subjectFocusNode,
                        hintText: AppString.chooseAttachments,
                        suffixIcon: const Icon(Icons.attach_file, color: ColorHelper.greyTitleText)
                    ),
                  ),
                ),

                vGap(2.0.h),
                fileListView(cubit.uploadedFiles, cubit),

              ],
            ).paddingAll(DimensHelper.dimens_30),
          ),
        );
      },
    );
  }
}


//-------submit req sheet here------

void showSubmitRequestSheet(BuildContext context) {
  showModalBottomSheet(
    isDismissible: false,
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => const SubmitReqSheet(),
  );
}

Widget fileListView(List<File> files, cubit) {
  return files.isEmpty
      ? const SizedBox()
      : SizedBox(
      height: 100,
      child: ListView.separated(
          itemCount: files.length,
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          separatorBuilder: (BuildContext context, int index) => hGap(3.0.w),
          itemBuilder: (BuildContext context, int index) {
            return _buildFileItem(
                file: files[index],
                iconTap: () => cubit.removeFile(index));
          }));
}


Widget _buildFileItem({required File file, iconTap}) {
  final String path = file.path;
  final bool isImage = path.endsWith('.png') || path.endsWith('.jpg') || path.endsWith('.jpeg');
  final bool isPdf = path.endsWith('.pdf');
  final bool isDoc = path.endsWith('.docx') || path.endsWith('.doc') || path.endsWith('.word');
  return Container(
    width: 100,
    margin: const EdgeInsets.symmetric(horizontal: 4),
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade400),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: Stack(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            isImage
                ? Image.file(file, height: 50, width: 80, fit: BoxFit.cover)
                : isPdf
                ? const Icon(Icons.picture_as_pdf_outlined, size: DimensHelper.dimens_40, color: ColorHelper.goldColor)
                : const Icon(Icons.insert_drive_file_outlined, size: DimensHelper.dimens_40, color: ColorHelper.goldColor),
            // : SizedBox(),

            vGap(1.0.h),

            Text(
              basename(path),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: const TextStyle(fontSize: 10),
            ),
          ],
        ),
        Align(
          alignment: Alignment.topRight,
          child: GestureDetector(onTap: iconTap ?? () {}, child: const Icon(CupertinoIcons.clear_fill, color: ColorHelper.redColor)),
        ),
      ],
    ),
  );
}