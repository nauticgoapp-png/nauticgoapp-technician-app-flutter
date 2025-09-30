import 'package:intl/intl.dart';
import 'package:technician/utils/export_files.dart';
part 'ticket_filter_state.dart';

class TicketFilterCubit extends Cubit<TicketFilterState> {
  TicketFilterCubit() : super(TicketFilterInitial());

  TextEditingController dateController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController statusController = TextEditingController();

  final FocusNode dateFocusNode = FocusNode();
  final FocusNode locationFocusNode = FocusNode();
  final FocusNode statusFocusNode = FocusNode();

  String? dropdownQuestion;

  List dropdownQuestionList = [
    SelectTypeModel(title: 'assigned'),
    SelectTypeModel(title: 'accepted'),
    SelectTypeModel(title: 'en_route'),
    SelectTypeModel(title: 'diagnosis_in_progress'),
    SelectTypeModel(title: 'arrived'),
    SelectTypeModel(title: 'completed'),
    SelectTypeModel(title: 'declined'),
    SelectTypeModel(title: 'Pending'),
    SelectTypeModel(title: 'Submitted'),
   ];

  List<DropdownMenuItem<String>> get dropDownQuestion {
    return dropdownQuestionList.map<DropdownMenuItem<String>>((item) => DropdownMenuItem(
      value: item.title,
      child: Text(item.title),
    ))
        .toList();
  }

  void updateDropdownValue(String value) {
    dropdownQuestion = value;
    statusController.text = value;
    emit(TicketFilterDropdownUpdated());
  }

  void updateSelectedDateTime(DateTime dateTime) {
    dateController.text = DateFormat('yyyy-MM-dd').format(dateTime);
    emit(TicketFilterDateUpdated());
  }


  cleanFilter(){
    dateController.clear();
    locationController.clear();
    statusController.clear();
  }


}


class SelectTypeModel {
  String title;
  String image;
  String sku;
  bool isSelect;
  SelectTypeModel(
      {this.title = "", this.isSelect = false, this.sku = "", this.image = ""});
}

class SelectBankCodeModel {
  final String title;
  final String code;

  SelectBankCodeModel({required this.title, required this.code});
}







