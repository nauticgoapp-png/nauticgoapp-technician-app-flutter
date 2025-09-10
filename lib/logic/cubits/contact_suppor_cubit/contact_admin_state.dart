part of 'contact_admin_cubit.dart';

@immutable
sealed class ContactAdminState {}

final class ContactAdminInitial extends ContactAdminState {}
final class ContactAdminWaiting extends ContactAdminState {}
final class ContactSubmitWaiting extends ContactAdminState {}
final class ContactAdminSuccess extends ContactAdminState {
  final ContactSupportResponse response;
  ContactAdminSuccess(this.response);
}
final class ContactSubmitSuccess extends ContactAdminState {}
final class ContactAdminFail extends ContactAdminState {}
final class ContactSubmitIssue extends ContactAdminState {}



final class FileAdd extends ContactAdminState {}
final class FileRemove extends ContactAdminState {}
final class FileLoading extends ContactAdminState {}
final class FileIssue extends ContactAdminState {}
