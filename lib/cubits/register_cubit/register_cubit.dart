import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technician/model/temp_model_and_list.dart';
import 'package:sizer/sizer.dart';
import '../../config/themes/ColorHelper.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());


  final TextEditingController boatTypeController = TextEditingController();
  final FocusNode boatTypeFocusNode = FocusNode();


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
