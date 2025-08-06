import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'notification_setting_state.dart';


class NotificationSettingCubit extends Cubit<NotificationSettings> {
  NotificationSettingCubit() : super(NotificationSettings());

  void togglePushNotifications(bool value) {
    emit(state.copyWith(pushNotifications: value));
  }

  void toggleChatUpdates(bool value) {
    emit(state.copyWith(chatUpdates: value));
  }

  void toggleSOSAcknowledgement(bool value) {
    emit(state.copyWith(sosAcknowledgement: value));
  }

  void toggleAppUpdates(bool value) {
    emit(state.copyWith(appUpdates: value));
  }
}



class NotificationSettings {
  bool pushNotifications;
  bool chatUpdates;
  bool sosAcknowledgement;
  bool appUpdates;

  NotificationSettings({
    this.pushNotifications = false,
    this.chatUpdates = false,
    this.sosAcknowledgement = false,
    this.appUpdates = false,
  });

  NotificationSettings copyWith({
    bool? pushNotifications,
    bool? chatUpdates,
    bool? sosAcknowledgement,
    bool? appUpdates,
  }) {
    return NotificationSettings(
      pushNotifications: pushNotifications ?? this.pushNotifications,
      chatUpdates: chatUpdates ?? this.chatUpdates,
      sosAcknowledgement: sosAcknowledgement ?? this.sosAcknowledgement,
      appUpdates: appUpdates ?? this.appUpdates,
    );
  }
}
