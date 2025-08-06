import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:technician/utils/export_files.dart';
part 'edit_profile_state.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit() : super(EditProfileInitial());

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController contactNoController = TextEditingController();
  TextEditingController locationController = TextEditingController();

  final FocusNode nameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode contactNoFocusNode = FocusNode();
  final FocusNode locationFocusNode = FocusNode();

}
