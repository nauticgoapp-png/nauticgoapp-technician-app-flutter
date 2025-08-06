import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/temp_model_and_list.dart';
import "package:technician/utils/export_files.dart";
part 'edit_vessel_state.dart';

class EditVesselCubit extends Cubit<EditVesselState> {
  EditVesselCubit() : super(EditVesselInitial());

  TextEditingController vesselNameController = TextEditingController();
  TextEditingController yachtMakeController = TextEditingController();
  TextEditingController modelController = TextEditingController();
  TextEditingController lengthController = TextEditingController();
  TextEditingController boatTypeController = TextEditingController();
  TextEditingController registrationNoController = TextEditingController();

  final FocusNode vesselNameFocusNode = FocusNode();
  final FocusNode yachtMakeFocusNode = FocusNode();
  final FocusNode modelFocusNode = FocusNode();
  final FocusNode lengthFocusNode = FocusNode();
  final FocusNode boatTypeFocusNode = FocusNode();
  final FocusNode registrationNoFocusNode = FocusNode();


  //------boat type ----

  String? selectedLength;

  showCupertinoDropdown({context}) {
    showModalBottomSheet(
      backgroundColor: ColorHelper.whiteColor,
      context: context,
      builder: (BuildContext builder) {
        return SizedBox(
          height: 30.0.h,
          child: CupertinoPicker(
            scrollController: FixedExtentScrollController(
              initialItem: selectedLength != null ? dropdownItems.indexOf(selectedLength!) : 0,
            ),
            itemExtent: 32.0,
            onSelectedItemChanged: (int index) {
              selectedLength = dropdownItems[index];
              boatTypeController.text = selectedLength!;
            },
            children: List<Widget>.generate(dropdownItems.length, (index) {
              return Center(child: Text(dropdownItems[index]));
            }),
          ),
        );
      },
    );
  }



}
