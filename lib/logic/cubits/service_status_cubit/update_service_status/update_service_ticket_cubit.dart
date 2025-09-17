import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/config/helper/string_helper.dart';
import 'package:technician/config/themes/ColorHelper.dart';
import 'package:technician/model/dynamic_error_model.dart';
import 'package:technician/network_manager/api_constant.dart';
import 'package:technician/route/route_paths.dart';
import 'dart:convert';
import 'dart:io';

import 'package:technician/utils/check_internet_wrapper.dart';
import 'package:technician/utils/file_permission.dart';
import 'package:technician/utils/print_value.dart';
import 'package:technician/utils/toast_message.dart';

part 'update_service_ticket_state.dart';

class UploadStatusCubit extends Cubit<UploadStatusState> {
  UploadStatusCubit() : super(UploadStatusInitial());

  final TextEditingController afterController = TextEditingController();
  final TextEditingController beforeController = TextEditingController();

  final FocusNode afterFocusNode = FocusNode();
  final FocusNode beforeFocusNode = FocusNode();
  final FocusNode etaFocusNode = FocusNode();




  Future<File> copyToAppDirectory(File file) async {
    final directory = await getApplicationDocumentsDirectory();
    final newPath = '${directory.path}/${basename(file.path)}';
    return await file.copy(newPath);
  }


  List<File> beforeAttachment = [];
  List<File> fileAttachment = [];

  //--------upload api ----------


  updateServiceStatus({
    required BuildContext context,
    required String sId,
    String? currentStatus,
    String? eta,
    String? diagnosisNotes,
  }) async {
    if (!await isNetworkAvailable()) {
      toastMessage(AppString.connectYourInternet);
      return;
    }else {
      emit(StatusLoading());
      var url = Uri.parse('${ApiConstant.updateStatusEndpoint}/$sId/update-service');

      var request = http.MultipartRequest('PUT', url)
        ..headers['Authorization'] = 'Bearer ${StorageHelper().getUserBearerToken()}'
        ..fields['status'] = currentStatus ?? ''
        ..fields['eta'] = eta ?? ''
        ..fields['diagnosisNote'] = diagnosisNotes ?? '';

      for (var file in beforeAttachment) {
        if (await file.exists()) {
          request.files.add(await http.MultipartFile.fromPath(
            'uploadBeforeAttachment',
            file.path,
            filename: basename(file.path),
          ));
        }
      }
      for (var file in fileAttachment) {
        if (await file.exists()) {
          request.files.add(await http.MultipartFile.fromPath(
            'uploadAfterAttachment',
            file.path,
            filename: basename(file.path),
          ));
        }
      }

      try {
        final response = await request.send();
        final responseBody = await response.stream.bytesToString();
        final message = jsonDecode(responseBody);
        final messageJson = ErrorRegisterDocModel.fromJson(message);

        if (response.statusCode == 200 || response.statusCode == 201) {
          emit(CreateTicketLoaded(responseData: responseBody));
          context.pop(true);
          toastMessage(messageJson.message ?? '');
        } else {
          toastMessage(
            messageJson.message ?? '',
            color: ColorHelper.unusedColor,
            position: DelightSnackbarPosition.top,
          );
          emit(CreateTicketError(messageJson));
        }
      } catch (e) {
        final exceptionModel = ErrorRegisterDocModel(message: "Something went wrong.");
        toastMessage(
          exceptionModel.message ?? '',
          color: ColorHelper.unusedColor,
          position: DelightSnackbarPosition.top,
        );
        emit(CreateTicketError(exceptionModel));
      }
    }

  }

  // updateServiceStatus ({required BuildContext context, currentStatus, String? eta, diagnosisNotes, sId}) async {
  //   if (!await isNetworkAvailable()) {
  //     toastMessage(AppString.connectYourInternet);
  //   }
  //   else {
  //     emit(CreateTicketLoading());
  //     var url = Uri.parse('${ApiConstant.updateStatusEndpoint}/$sId/update-service');
  //
  //     var request = http.MultipartRequest('PUT', url)
  //       ..headers['Authorization'] = 'Bearer ${StorageHelper().getUserBearerToken()}';
  //     // Form Fields
  //     request.fields['status'] = currentStatus?? '';
  //     request.fields['eta'] = eta ?? '';
  //     request.fields['diagnosisNote'] = diagnosisNotes;
  //     for (var file in beforeAttachment) {
  //       if (await file.exists()) {
  //         request.files.add(await http.MultipartFile.fromPath(
  //           'uploadBeforeAttachment',
  //           file.path,
  //           filename: basename(file.path),
  //         ));
  //       }
  //     }
  //     for (var file in fileAttachment) {
  //       if (await file.exists()) {
  //         request.files.add(await http.MultipartFile.fromPath(
  //           'uploadAfterAttachment',
  //           file.path,
  //           filename: basename(file.path),
  //         ));
  //       }
  //     }
  //
  //
  //     try {
  //       final response = await request.send();
  //       final responseBody = await response.stream.bytesToString();
  //       printValue(responseBody, tag: responseBody.toString());
  //       final message = jsonDecode(responseBody);
  //       final messageJson = ErrorRegisterDocModel.fromJson(message);
  //       if (response.statusCode == 200 || response.statusCode == 201) {
  //         if(currentStatus.toString().toLowerCase() == 'completed'){
  //         //   context.pop();
  //         //   toastMessage(messageJson.message ?? '');
  //         }
  //         context.pop(true);
  //         toastMessage(messageJson.message ?? '');
  //       }else{
  //         toastMessage(messageJson.message??'',color: ColorHelper.unusedColor,position:  DelightSnackbarPosition.top);
  //       }
  //       emit(CreateTicketLoaded(responseData: responseBody));
  //     } catch (e) {
  //       final exceptionModel = ErrorRegisterDocModel(message: "Something went wrong.");
  //       // toastMessage(exceptionModel.message!);
  //       toastMessage(exceptionModel.message??'',color: ColorHelper.unusedColor,position:  DelightSnackbarPosition.top);
  //       emit(CreateTicketError(exceptionModel));
  //     }
  //   }
  // }


  //----------- remove item --------

  removeFileByIndex(String fileValue, int index) {
    if (fileValue == "beforeFiles") {
      if (index >= 0 && index < beforeAttachment.length) {
        beforeAttachment.removeAt(index);
      }
    }else if (fileValue == "afterFiles") {
      if (index >= 0 && index < fileAttachment.length) {
        fileAttachment.removeAt(index);
      }
    }
    emit(CreateTicketLoaded());
  }

  //---------pick file and image from local device---------

  Future<void> pickFiles(
      String fileValue, {
        required BuildContext context,
        dynamic pickerSource,
      }) async {
    if (pickerSource == 'local_file') {
      FilePickerResult? result =
      await FilePicker.platform.pickFiles(allowMultiple: true);

      if (result != null) {
        List<File> selectedFiles = result.paths
            .whereType<String>()
            .map((path) => File(path))
            .toList();

        if (fileValue == "afterFiles") {
          fileAttachment.addAll(selectedFiles);
        } else if (fileValue == "beforeFiles") {
          beforeAttachment.addAll(selectedFiles);
        }

        emit(CreateTicketLoaded());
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
        if (fileValue == 'beforeFiles') {
          beforeAttachment.add(File(pickedFile.path));
        } else {
          fileAttachment.add(File(pickedFile.path));
        }
        emit(CreateTicketLoaded());
      }
    }
  }


  @override
  Future<void> close() {
    afterController.dispose();
    beforeController.dispose();
    etaFocusNode.dispose();
    return super.close();
  }
}


Future<File> urlToFile(String imageUrl) async {
  final response = await http.get(Uri.parse(imageUrl));
  final documentDirectory = await getTemporaryDirectory();
  final file = File("${documentDirectory.path}/${imageUrl.split('/').last}");
  file.writeAsBytesSync(response.bodyBytes);
  return file;
}
