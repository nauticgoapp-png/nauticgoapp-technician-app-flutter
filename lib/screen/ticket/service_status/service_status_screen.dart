import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' show basename, basenameWithoutExtension;
import 'package:technician/common%20/showPermission_dialog.dart';
import 'package:technician/logic/cubits/service_status_cubit/service_status_cubit.dart';
import 'package:technician/logic/cubits/service_status_cubit/update_service_status/update_service_ticket_cubit.dart';
import 'package:technician/model/ticket_model/status_model.dart';
import 'package:technician/screen/ticket/update_invoice/update_invoice_cubit.dart';
import 'package:technician/utils/export_files.dart';
import 'package:technician/utils/toast_message.dart';
import 'package:technician/widget/home_widget/home_matrix_card_loading.dart';
import 'package:technician/widget/text_fiels.dart';

class ServiceStatusScreen extends StatefulWidget {
  final String? ticketId;

  const ServiceStatusScreen({super.key, this.ticketId});

  @override
  State<ServiceStatusScreen> createState() => _ServiceStatusScreenState();
}

class _ServiceStatusScreenState extends State<ServiceStatusScreen> {
  @override
  void initState() {
    context.read<ServiceStatusCubit>().fetchStatus(sid: widget.ticketId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(0.0, 5.0.h),
        child: buildAppBar(
          context: context,
          title: AppString.serviceStatus,
          style: AppTextStyles().nunitoSansTextStyle(
            fontSize: FontHelper.size_18,
            fontWeight: FontWeight.w700,
            color: ColorHelper.goldColor,
          ),
        ),
      ),
      body: _buildMainBody(),
    );
  }

  int selectedIndex = 0;
  List<StatusHistory> statusHistory = [];
  String? eta;
  String? diagnosisNote;

  Widget _buildMainBody() {
    return BlocBuilder<ServiceStatusCubit, ServiceStatusState>(
      builder: (context, state) {
        final cubit = context.read<ServiceStatusCubit>();
        int selected = 0;

        List<StatusHistory> statusHistory = [];
        String? eta;
        String? diagnosisNote;
        if (state is ServiceStatusLoaded) {
          selectedIndex = state.selectedIndex;
          selected = state.selectedIndex;
          statusHistory = state.response?.data?.statusHistory ?? [];

          eta = state.response?.data?.eta ?? '';
          // cubit.etaController.text = eta ?? '';
          // cubit.diagnosisNotesController.text = diagnosisNote ??'';
        }

        if (state is statusWaiting) {
          return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 6,
            separatorBuilder: (context, index) => vGap(DimensHelper.dimens_20),
            itemBuilder: (context, index) {
              return shimmerPlaceholder(height: DimensHelper.dimens_40, radius: 20.0);
            },
          );
        }

        if (state is statusError) {
          return const Center(child: Text("Something went wrong!"));
        }

        return SingleChildScrollView(
          child: Form(
            key: cubit.form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppString.ticketInfoSub,
                  style: AppTextStyles().nunitoSansTextStyle(
                    fontSize: FontHelper.size_16,
                    fontWeight: FontWeight.w400,
                    color: ColorHelper.primaryColor,
                  ),
                ),
                vGap(2.0.h),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: statusHistory.length,
                  itemBuilder: (context, index) {
                    final statusItem = statusHistory[index];
                    return RadioListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      value: index,
                      groupValue: selected,
                      activeColor: ColorHelper.goldColor,
                      onChanged: statusItem.completed == true
                          ? null
                          : (val) {
                              if (val != null) {
                                cubit.radioSet(val as int);
                                cubit.selectedValue = '${statusItem.status}';
                              }
                            },
                      title: Text(
                        statusItem.status ?? "",
                        style: statusItem.completed == true
                            ? AppTextStyles().nunitoSansTextStyle(
                                fontSize: FontHelper.size_16,
                                fontWeight: FontWeight.w700,
                                color: ColorHelper.primaryColor,
                                decoration: TextDecoration.lineThrough,
                              )
                            : AppTextStyles().nunitoSansTextStyle(
                                fontSize: FontHelper.size_16,
                                fontWeight: FontWeight.w700,
                                color: ColorHelper.primaryColor,
                              ),
                      ),
                      // secondary: Icon(
                      //   statusItem.completed == true ? Icons.check : Icons.info_outline,
                      //   color: statusItem.completed == true
                      //       ? ColorHelper.goldColor
                      //       : ColorHelper.unusedColor,
                      // ),
                    );
                  },
                ),

                // cubit.etaController.text.isEmpty ?
                cubit.selectedValue?.toLowerCase() == 'assigned' ||
                        cubit.selectedValue?.toLowerCase() == 'en_route' ||
                        cubit.selectedValue?.toLowerCase() == 'accepted' ||
                        cubit.selectedValue?.toLowerCase() == 'arrived'
                    ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        // ------ ETA -----
                        Text(
                          AppString.eta,
                          style: AppTextStyles().nunitoSansTextStyle(
                            fontSize: FontHelper.size_14,
                            fontWeight: FontWeight.w400,
                            color: ColorHelper.primaryColor,
                          ),
                        ),
                        vGap(1.0.h),
                        CommonTextField(
                          controller: cubit.etaController,
                          currentFocus: cubit.etaFocusNode,
                          nextFocus: cubit.diagnosisNotesFocusNode,
                          hintText: "Enter ${AppString.eta}",
                        ),
                      ])
                    : const SizedBox(),
                // : const SizedBox.shrink(),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    vGap(2.0.h),
                    cubit.selectedValue?.toLowerCase() != 'diagnosis_in_progress'
                        ? const SizedBox.shrink()
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // ------ Notes -----
                              Text(
                                AppString.diagnosisNotes,
                                style: AppTextStyles().nunitoSansTextStyle(
                                  fontSize: FontHelper.size_14,
                                  fontWeight: FontWeight.w400,
                                  color: ColorHelper.primaryColor,
                                ),
                              ),
                              vGap(1.0.h),
                              CommonTextField(
                                controller: cubit.diagnosisNotesController,
                                currentFocus: cubit.diagnosisNotesFocusNode,
                                nextFocus: cubit.beforeFocusNode,
                                maxLine: 3,
                                hintText: AppString.notes,
                              ),
                              vGap(2.0.h),
                            ],
                          ),

                    // cubit.selectedValue?.toLowerCase() != 'completed' ? const SizedBox.shrink():
                    // FileUploadScreen(ticketId: widget.ticketId??'')
                    fileAdd(
                        eta: cubit.etaController.text ?? '',
                        currentStatus: cubit.selectedValue?.toLowerCase() ?? '',
                        diagnosisNotes: cubit.diagnosisNotesController.text ?? ''),
                  ],
                ),

                vGap(10.0.h),
              ],
            ),
          ),
        );
      },
    ).paddingAll(DimensHelper.dimens_30);
  }

  Widget fileAdd({eta, currentStatus, diagnosisNotes}) {
    return BlocProvider(
      create: (_) => UploadStatusCubit(),
      child: BlocBuilder<UploadStatusCubit, UploadStatusState>(
        builder: (context, state) {
          final cubit = context.read<UploadStatusCubit>();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              currentStatus != 'completed'
                  ? const SizedBox.shrink()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ------ Before Upload ------
                        Text(
                          AppString.beforeUploadPhoto,
                          style: AppTextStyles().nunitoSansTextStyle(
                            fontSize: FontHelper.size_14,
                            fontWeight: FontWeight.w400,
                            color: ColorHelper.primaryColor,
                          ),
                        ),

                        vGap(2.0.h),
                        GestureDetector(
                          onTap: () {
                            showImagePickerDialog(
                              title: "upload photo/file before",
                              context: context,
                              fileOnTap: () {
                                cubit.pickFiles('beforeFiles', context: context, pickerSource: 'local_file');
                                Navigator.pop(context);
                              },
                              galleryOnTap: () {
                                cubit.pickFiles('beforeFiles', context: context, pickerSource: ImageSource.gallery);
                                Navigator.pop(context);
                              },
                            );
                          },
                          child: AbsorbPointer(
                            child: CommonTextField(
                              controller: cubit.beforeController,
                              hintText: "Choose Attachments",
                              readOnly: true,
                              suffixIcon: const Icon(
                                Icons.attach_file,
                                color: ColorHelper.greyColor,
                              ),
                            ),
                          ),
                        ),

                        vGap(2.0.h),
                        fileListView(cubit.beforeAttachment, cubit, 'beforeFiles'),

                        const SizedBox(height: 20),

                        // ------ After Upload ------
                        Text(
                          AppString.afterUploadPhoto,
                          style: AppTextStyles().nunitoSansTextStyle(
                            fontSize: FontHelper.size_14,
                            fontWeight: FontWeight.w400,
                            color: ColorHelper.primaryColor,
                          ),
                        ),

                        vGap(2.0.h),
                        GestureDetector(
                          onTap: () {
                            showImagePickerDialog(
                              title: "upload photo/file after",
                              context: context,
                              fileOnTap: () {
                                cubit.pickFiles('afterFiles', context: context, pickerSource: 'local_file');
                                Navigator.pop(context);
                              },
                              galleryOnTap: () {
                                cubit.pickFiles('afterFiles', context: context, pickerSource: ImageSource.gallery);
                                Navigator.pop(context);
                              },
                            );
                          },
                          child: AbsorbPointer(
                            child: CommonTextField(
                              controller: cubit.afterController,
                              hintText: "Choose Attachments",
                              readOnly: true,
                              suffixIcon: const Icon(
                                Icons.attach_file,
                                color: ColorHelper.greyColor,
                              ),
                            ),
                          ),
                        ),

                        vGap(2.0.h),
                        fileListView(cubit.fileAttachment, cubit, 'afterFiles'),
                      ],
                    ),
              const SizedBox(height: 30),

              CommonButton(
                bgColor: ColorHelper.primaryColor,
                onPress: () {
                  setState(() {});
                  if (currentStatus.toString().isEmpty) {
                    setState(() {
                      toastMessage('please update you\'r status, can\'t be empty');
                    });
                  } else {
                    context.read<UploadStatusCubit>().updateServiceStatus(
                        context: context,
                        sId: widget.ticketId.toString()??'',
                        currentStatus: currentStatus.toString().toLowerCase() ?? "",
                        eta: eta ?? '',
                        diagnosisNotes: diagnosisNotes ?? '');
                  }
                },
                child: state is StatusLoading
                    ? fixSizeLoader(size: 30.0)
                    : Text(currentStatus == 'completed' ? AppString.markCompleted : AppString.updateText,
                        style: AppTextStyles().nunitoSansTextStyle(
                          fontSize: FontHelper.size_18,
                          fontWeight: FontWeight.bold,
                          color: ColorHelper.whiteColor,
                        )),
              )
            ],
          );
        },
      ),
    );
  }

//------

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

  Widget fileListView(List<File> files, cubit, listNameValue) {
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
                      iconTap: () {
                        cubit.removeFileByIndex(listNameValue ?? '', index);
                      });
                }));
  }
}

Widget fileListView(List<File> files, UploadStatusCubit cubit, String listNameValue) {
  return files.isEmpty
      ? const SizedBox()
      : SizedBox(
          height: 100,
          child: ListView.separated(
            itemCount: files.length,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final file = files[index];
              final String path = file.path;
              final bool isImage = path.endsWith('.png') || path.endsWith('.jpg') || path.endsWith('.jpeg');
              final bool isPdf = path.endsWith('.pdf');

              return Container(
                width: 100,
                padding: const EdgeInsets.all(6),
                margin: const EdgeInsets.symmetric(horizontal: 4),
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
                                ? const Icon(Icons.picture_as_pdf, size: 40, color: Colors.red)
                                : const Icon(Icons.insert_drive_file, size: 40, color: Colors.blue),
                        Text(
                          basename(path),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: const TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () => cubit.removeFileByIndex(listNameValue, index),
                        child: const Icon(Icons.close, color: Colors.red),
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        );
}
