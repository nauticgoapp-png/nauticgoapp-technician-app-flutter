import 'package:intl/intl.dart';

String formatDate(String? isoDate) {
  if (isoDate == null || isoDate.isEmpty) return "";
  try {
    final dateTime = DateTime.parse(isoDate).toLocal();
    return DateFormat("MMM d, yyyy").format(dateTime);
  } catch (e) {
    return isoDate; // fallback
  }
}

String formatDateWithTime(String? isoDate) {
  if (isoDate == null || isoDate.isEmpty) return "";
  try {
    final dateTime = DateTime.parse(isoDate).toLocal();
    return DateFormat("MMM d, yyyy dd hh:mm").format(dateTime);
  } catch (e) {
    return isoDate; // fallback
  }
}
