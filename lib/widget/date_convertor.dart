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
    return DateFormat("MMM d, yyyy - hh:mm aaa").format(dateTime);
  } catch (e) {
    return isoDate; // fallback
  }
}



 formatTime(String? isoDate) {
  if (isoDate == null || isoDate.isEmpty) return "";
  try {
    final dateTime = DateTime.parse(isoDate).toLocal();
    return DateFormat.jm().format(dateTime);
  } catch (e) {
    return isoDate; // fallback
  }
}


String formatDueTime(String assignedTimeString) {
  DateTime assignedTime =
  assignedTimeString.isEmpty ? DateTime.now().toUtc() : DateTime.parse(assignedTimeString);
  DateTime now = DateTime.now().toUtc();

  Duration diff = now.difference(assignedTime);

  if (diff.isNegative) {
    diff = diff.abs();
  }

  if (diff.inMinutes < 60) {
    return "${diff.inMinutes} minutes";
  } else if (diff.inHours < 24) {
    return "${diff.inHours} hours";
  } else {
    return "${diff.inDays} days";
  }
}
