import '../logic/cubits/ticket_cubit/ticket_filter_cubit.dart';
import '../utils/export_files.dart';
import '../widget/calendar_widget.dart';

extension DateTimePickerExtension on TicketFilterCubit {
  void showDateTimePicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => DateTimePicker(
        onDateTimeSelected: (dateTime) {
          updateSelectedDateTime(dateTime);
        },
      ),
    );
  }
}