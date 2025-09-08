import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:technician/model/setting_model/notitfication_prefrace_model.dart';

part 'notification_setting_state.dart';

class NotificationSettingCubit extends Cubit<NotificationSettings> {
  NotificationSettingCubit({NotificationSettings? initialState})
      : super(initialState ?? NotificationSettings());

  void setFromPreferences(Preferences prefs) {
    emit(NotificationSettings(
      jobAssignments: prefs.jobAssignments ?? false,
      ticketUpdates: prefs.ticketUpdates ?? false,
      adminMessages: prefs.adminMessages ?? false,
      invoicingNotifications: prefs.invoicingNotifications ?? false,
    ));
  }

  void toggleJobAssignments(bool value) {
    emit(state.copyWith(jobAssignments: value));
  }

  void toggleTicketUpdates(bool value) {
    emit(state.copyWith(ticketUpdates: value));
  }

  void toggleAdminMessages(bool value) {
    emit(state.copyWith(adminMessages: value));
  }

  void toggleInvoicingNotifications(bool value) {
    emit(state.copyWith(invoicingNotifications: value));
  }
}





class NotificationSettings {
  bool jobAssignments;
  bool ticketUpdates;
  bool adminMessages;
  bool invoicingNotifications;

  NotificationSettings({
    this.jobAssignments = false,
    this.ticketUpdates = false,
    this.adminMessages = false,
    this.invoicingNotifications = false,
  });

  NotificationSettings copyWith({
    bool? jobAssignments,
    bool? ticketUpdates,
    bool? adminMessages,
    bool? invoicingNotifications,
  }) {
    return NotificationSettings(
      jobAssignments: jobAssignments ?? this.jobAssignments,
      ticketUpdates: ticketUpdates ?? this.ticketUpdates,
      adminMessages: adminMessages ?? this.adminMessages,
      invoicingNotifications: invoicingNotifications ?? this.invoicingNotifications,
    );
  }
}
