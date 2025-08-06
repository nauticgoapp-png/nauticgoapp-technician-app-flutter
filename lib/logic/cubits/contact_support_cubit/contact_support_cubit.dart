import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:meta/meta.dart';
import 'package:technician/utils/export_files.dart';

part 'contact_support_state.dart';

class ContactSupportCubit extends Cubit<ContactSupportState> {
  ContactSupportCubit() : super(ContactSupportInitial());

  final TextEditingController subjectController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  final TextEditingController attachmentController = TextEditingController();

  final FocusNode subjectFocusNode = FocusNode();
  final FocusNode messageFocusNode = FocusNode();
  final FocusNode attachmentFocusNode = FocusNode();






  List<PlatformFile> uploadedFiles = [];

  Future<void> uploadAttachment() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.any
    );

    if (result != null) {
      uploadedFiles.addAll(result.files);
      attachmentController.text = "Attachments (${uploadedFiles.length})";
      emit(ContactSupportUpdated());
    }
  }

  void removeFile(int index) {
    uploadedFiles.removeAt(index);
    attachmentController.text = "Attachments (${uploadedFiles.length})";
    emit(ContactSupportUpdated());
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
