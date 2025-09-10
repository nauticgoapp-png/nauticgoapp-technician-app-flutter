import 'dart:convert';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as https;
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';
import 'package:path/path.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/config/themes/ColorHelper.dart';
import 'package:technician/model/dynamic_error_model.dart';
import 'package:technician/model/setting_model/contact_support_model.dart';
import 'package:technician/network_manager/api_constant.dart';
import 'package:technician/network_manager/client_service.dart';
import 'package:technician/screen/settings/contact_admin/contact_admin_form.dart';
import 'package:technician/utils/file_permission.dart';
import 'package:technician/utils/print_value.dart';
import 'package:technician/utils/toast_message.dart';

part 'contact_admin_state.dart';

class ContactAdminCubit extends Cubit<ContactAdminState> {
  ContactAdminCubit() : super(ContactAdminInitial());
fetchSupportList(){
  emit(ContactAdminWaiting());
  ClientRequest.supportModule().then((value){emit(ContactAdminSuccess(value));}).onError((e, t){emit(ContactAdminFail());
   });
}
  submitForm(){
    emit(ContactAdminWaiting());
    ClientRequest.supportModule().then((value){emit(ContactSubmitSuccess());}).onError((e, t){emit(ContactSubmitIssue());
     });
  }


   final globleKey =  GlobalKey<FormState>();


  final TextEditingController subjectController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  final TextEditingController attachmentController = TextEditingController();

  final FocusNode subjectFocusNode = FocusNode();
  final FocusNode messageFocusNode = FocusNode();
  final FocusNode attachmentFocusNode = FocusNode();

  updateServiceStatus ({required BuildContext context}) async {

      emit(ContactSubmitWaiting());
      var url = Uri.parse(ApiConstant.contactSubmitEndpoint);
       var request = http.MultipartRequest('POST', url)
        ..headers['Authorization'] = 'Bearer ${StorageHelper().getUserBearerToken()}';
      // Form Fields
      request.fields['subject'] = subjectController.text?? '';
      request.fields['message'] = messageController.text ?? '';
      for (var file in uploadedFiles) {
        if (await file.exists()) {
          request.files.add(await http.MultipartFile.fromPath(
            'attachments',
            file.path,
            filename: basename(file.path),
          ));
        }
      }

      try {
        final response = await request.send();
        final responseBody = await response.stream.bytesToString();
        printValue(responseBody, tag: responseBody.toString());
        final message = jsonDecode(responseBody);
        final messageJson = ErrorRegisterDocModel.fromJson(message);
        if (response.statusCode == 200 || response.statusCode == 201) {
          // context.pop(true);
          showSubmitRequestSheet(context);
          // toastMessage(messageJson.message ?? '');
        }else{
          toastMessage(messageJson.message??'',color: ColorHelper.unusedColor,position:  DelightSnackbarPosition.top);
        }
        emit(ContactSubmitSuccess());
        // emit(CreateTicketLoaded(responseData: responseBody));
      } catch (e) {
        final exceptionModel = ErrorRegisterDocModel(message: "Something went wrong.");
        // toastMessage(exceptionModel.message!);
        toastMessage(exceptionModel.message??'',color: ColorHelper.unusedColor,position:  DelightSnackbarPosition.top);
        // emit(CreateTicketError(exceptionModel));
        emit(ContactSubmitIssue());
      }
    // }
  }





  List<File> uploadedFiles = [];


  void removeFile(int index) {
    uploadedFiles.removeAt(index);
    attachmentController.text = "Attachments (${uploadedFiles.length})";
    emit(FileRemove());
  }


  Future<void> uploadAttachment(
      {
        required BuildContext context,
        dynamic pickerSource,
      }) async {
    if (pickerSource == 'local_file') {
      FilePickerResult? result = await FilePicker.platform.pickFiles(allowMultiple: true, type: FileType.any);

      if (result != null) {
        List<File> selectedFiles = result.paths.whereType<String>().map((path) => File(path)).toList();

       uploadedFiles.addAll(selectedFiles);
        attachmentController.text = "Attachments (${uploadedFiles.length})";
        emit(FileAdd());
      }
    } else if (pickerSource == ImageSource.gallery) {
      bool hasPermission = await requestGalleryPermissions(context);
      if (!hasPermission) {
        await showPermissionDialogWidget(context: context, sourceName: "gel");
        return;
      }

      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile =
      await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        uploadedFiles.add(File(pickedFile.path));
        attachmentController.text = "Attachments (${uploadedFiles.length})";
        emit(FileAdd());
      }
    }
  }



  @override
  Future<void> close() {
    subjectController.dispose();
    subjectFocusNode.dispose();
    messageController.dispose();
    messageFocusNode.dispose();
    attachmentController.dispose();
    attachmentFocusNode.dispose();
    return super.close();
  }


}
