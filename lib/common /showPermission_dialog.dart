import 'package:flutter/cupertino.dart';

import '../config/helper/font_helper.dart';
import '../config/themes/ColorHelper.dart';

void showImagePickerDialog({context, fileOnTap,galleryOnTap, title}) {
  showCupertinoModalPopup(
    context: context,
    builder: (BuildContext context) {
      return CupertinoActionSheet(
        title: Text(title ?? "select boat documents",
            style: const TextStyle(color: ColorHelper.blackColor,
                fontWeight: FontHelper.medium2, fontSize: FontHelper.size_16)),
        actions: [
          CupertinoActionSheetAction(
            onPressed: fileOnTap??(){},
            child: const Text("Files",
                style: TextStyle(color: ColorHelper.primaryColor,
                    fontWeight: FontHelper.medium, fontSize: FontHelper.size_14)),
          ),
          CupertinoActionSheetAction(
            onPressed: galleryOnTap ?? (){},
            child: const Text("Gallery",
                style: TextStyle(color: ColorHelper.primaryColor,
                    fontWeight: FontHelper.medium, fontSize: FontHelper.size_14)),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
          },
          isDestructiveAction: true,
          child: const Text("Cancel",
              style: TextStyle(color: ColorHelper.redColor,
                  fontWeight: FontHelper.medium, fontSize: FontHelper.size_14)),
        ),
      );
    },
  );
}