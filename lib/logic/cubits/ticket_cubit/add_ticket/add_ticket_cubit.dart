import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/temp_model_and_list.dart';

import "package:technician/utils/export_files.dart";

part 'add_ticket_state.dart';

class AddTicketCubit extends Cubit<AddTicketState> {
  AddTicketCubit() : super(AddTicketInitial());


  final TextEditingController vesselNameController = TextEditingController();
  final TextEditingController issueCatController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController boatTypeController = TextEditingController();
  final TextEditingController attachmentController = TextEditingController();


  final FocusNode vesselNameFocusNode = FocusNode();
  final FocusNode issueCatFocusNode = FocusNode();
  final FocusNode locationFocusNode = FocusNode();
  final FocusNode descriptionFocusNode = FocusNode();
  final FocusNode boatTypeFocusNode = FocusNode();
  final FocusNode attachmentFocusNode = FocusNode();


  String? selectedLength;
  String? selectedName;
  String? selectedCat;



  //-------Select Vessel-----------

  showVesselDropdown({context}) {
    showModalBottomSheet(
      backgroundColor: ColorHelper.whiteColor,
      context: context,
      builder: (BuildContext builder) {
        return SizedBox(
          height: 30.0.h,
          child: CupertinoPicker(
            scrollController: FixedExtentScrollController(
              initialItem: selectedName != null ? dropdownItems.indexOf(selectedName!) : 0,
            ),
            itemExtent: 32.0,
            onSelectedItemChanged: (int index) {
              selectedName = dropdownItems[index];
              vesselNameController.text = selectedName??'';
            },
            children: List<Widget>.generate(dropdownItems.length, (index) {
              return Center(child: Text(dropdownItems[index]));
            }),
          ),
        );
      },
    );
  }

  //-------Select issue category-----------

  showIssueCatDropdown({context}) {
    showModalBottomSheet(
      backgroundColor: ColorHelper.whiteColor,
      context: context,
      builder: (BuildContext builder) {
        return SizedBox(
          height: 30.0.h,
          child: CupertinoPicker(
            scrollController: FixedExtentScrollController(
              initialItem: selectedCat != null ? dropdownItems.indexOf(selectedCat??'') : 0,
            ),
            itemExtent: 32.0,
            onSelectedItemChanged: (int index) {
              selectedCat = dropdownItems[index];
              issueCatController.text = selectedCat??"";
            },
            children: List<Widget>.generate(dropdownItems.length, (index) {
              return Center(child: Text(dropdownItems[index]));
            }),
          ),
        );
      },
    );
  }


  List<PlatformFile> uploadedFiles = []; // Store uploaded files

  Future<void> uploadAttachment() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.any
    );

    if (result != null) {
      uploadedFiles.addAll(result.files);
      attachmentController.text = "Attachments (${uploadedFiles.length})";
      emit(AddTicketFilesUpdated());
    }
  }

  void removeFile(int index) {
    uploadedFiles.removeAt(index);
    attachmentController.text = "Attachments (${uploadedFiles.length})";
    emit(AddTicketFilesUpdated());
  }


  //------close and dispose-----

  @override
  Future<void> close() {
    vesselNameController.dispose();
    issueCatController.dispose();
    locationController.dispose();
    descriptionController.dispose();
    boatTypeController.dispose();
    attachmentController.dispose();

    attachmentController.dispose();
    issueCatFocusNode.dispose();
    locationFocusNode.dispose();
    descriptionFocusNode.dispose();
    boatTypeFocusNode.dispose();
    attachmentFocusNode.dispose();
    return super.close();
  }


}
