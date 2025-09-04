import 'dart:io';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

Future<bool> requestGalleryPermissions(BuildContext context) async {
  if (Platform.isAndroid) {
    final storagePermission = await Permission.photos.request();
    final legacyStorage = await Permission.storage.request();
    if (!storagePermission.isGranted && !legacyStorage.isGranted) {
      return false;
    }
  } else if (Platform.isIOS) {
    final photoPermission = await Permission.photos.request();
    final legacyStorage = await Permission.storage.request();
    if (!photoPermission.isGranted && !legacyStorage.isGranted) {
      return false;
    }
  }
  return true;
}


showPermissionDialogWidget({required BuildContext context, sourceName}){
  return showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: sourceName == "local_file"
          ? const Text('Photo/Gallery Access Needed')
          : const Text('File Access Needed'),
      content: sourceName == "local_file"
          ? const Text('We need access to your file upload boat document.')
          : const Text('We need access to your phone gallery for image file uploading.'),
      actions: [
        TextButton(
          child: const Text('Cancel'),
          onPressed: () => Navigator.of(context).pop(),
        ),
        TextButton(
          child: const Text('Allow'),
          onPressed: () async {
            Navigator.of(context).pop();
            await openAppSettings();
          },
        ),
      ],
    ),
  );
}



