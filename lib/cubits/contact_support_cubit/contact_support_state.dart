part of 'contact_support_cubit.dart';

@immutable
sealed class ContactSupportState {}

final class ContactSupportInitial extends ContactSupportState {}
final class ContactSupportUpdated extends ContactSupportState {}
