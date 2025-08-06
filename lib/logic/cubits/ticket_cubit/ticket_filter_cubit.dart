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
    SelectTypeModel(title: 'Today'),
    SelectTypeModel(title: 'Tomorrow'),
    SelectTypeModel(title: 'This Week'),
    SelectTypeModel(title: 'Next Week'),
    SelectTypeModel(title: 'This Month'),
    SelectTypeModel(title: 'Next Month'),
    SelectTypeModel(title: 'Custom Range'),
  ];

  List<DropdownMenuItem<String>> get dropDownQuestion {
    return dropdownQuestionList
        .map<DropdownMenuItem<String>>((item) => DropdownMenuItem(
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
    // print("date------->${DateFormat('dd-MM-yyyy : hh-mm-ss a').format(dateTime)}");
    dateController.text = DateFormat('MMM dd, yyyy · hh:mm a').format(dateTime);
    emit(TicketFilterDateUpdated());
  }


  // showFilterSheet({context}) {
  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //     ),
  //     builder: (_) => const FilterSheet(),
  //   );
  // }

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







