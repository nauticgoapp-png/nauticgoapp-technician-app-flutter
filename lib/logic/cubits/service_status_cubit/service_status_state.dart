part of 'service_status_cubit.dart';

@immutable
sealed class ServiceStatusState {}

final class ServiceStatusInitial extends ServiceStatusState {}
final class ServiceStatusLoading extends ServiceStatusState {}

final class ServiceStatusLoaded extends ServiceStatusState {
  final int selectedIndex;
  final StatusModel? response;

  ServiceStatusLoaded({
    this.selectedIndex = 0,
    this.response,
  });

  ServiceStatusLoaded copyWith({
    int? selectedIndex,
    StatusModel? response,
  }) {
    return ServiceStatusLoaded(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      response: response ?? this.response,
    );
  }
}

final class statusWaiting extends ServiceStatusState {}
final class statusError extends ServiceStatusState {}
final class CreateTicketLoading extends ServiceStatusState {}
final class CreateTicketLoaded extends ServiceStatusState {}
final class RemoveAttLoading extends ServiceStatusState {}
final class AddAttLoading extends ServiceStatusState {}
final class CreateTicketError extends ServiceStatusState {
  final dynamic errorResponse;
  CreateTicketError(this.errorResponse);
}

// part of 'service_status_cubit.dart';
//
// @immutable
// sealed class ServiceStatusState {}
//
// final class ServiceStatusInitial extends ServiceStatusState {}
// final class ServiceStatusLoading extends ServiceStatusState {}
// final class ServiceStatusLoaded extends ServiceStatusState {
//   final int selectedIndex;
//   ServiceStatusLoaded(this.selectedIndex);
// }
// final class ServiceStatusError extends ServiceStatusState {}
// final class statusWaiting extends ServiceStatusState {}
// final class statusSuccess extends ServiceStatusState {
//   final StatusModel response;
//   final int selectedIndex;
//   final List<File> beforeFiles;
//   final List<File> afterFiles;
//
//   statusSuccess(
//       this.response, {
//         this.selectedIndex = 0,
//         this.beforeFiles = const [],
//         this.afterFiles = const [],
//       });
//
//   statusSuccess copyWith({
//     StatusModel? response,
//     int? selectedIndex,
//     List<File>? beforeFiles,
//     List<File>? afterFiles,
//   }) {
//     return statusSuccess(
//       response ?? this.response,
//       selectedIndex: selectedIndex ?? this.selectedIndex,
//       beforeFiles: beforeFiles ?? this.beforeFiles,
//       afterFiles: afterFiles ?? this.afterFiles,
//     );
//   }
// }
//
// final class statusRadioSuccess extends ServiceStatusState {
//  final int selectedIndex;
//  statusRadioSuccess({this.selectedIndex = 0});
//
//  statusRadioSuccess copyWith({
//     int? selectedIndex,
//   }) {
//     return statusRadioSuccess(selectedIndex: selectedIndex ?? this.selectedIndex,);
//   }
// }
//
// // final class statusSuccess extends ServiceStatusState {
// //   final StatusModel response;
// //   final int selectedIndex;
// //   // final List<File> beforeFiles;
// //   // final List<File> afterFiles;
// //
// //   statusSuccess(
// //       this.response, {
// //         this.selectedIndex = 0
// //       });
// //
// //   statusSuccess copyWith({
// //     StatusModel? response,
// //     int? selectedIndex
// //   }) {
// //     return statusSuccess(
// //       response ?? this.response,
// //       selectedIndex: selectedIndex ?? this.selectedIndex
// //     );
// //   }
// // }
//
//
// final class statusError extends ServiceStatusState {}
//
//
// final class CreateTicketLoading extends ServiceStatusState {}
// final class CreateTicketLoaded extends ServiceStatusState {
//   // final dynamic responseData;
//   // CreateTicketLoaded({this.responseData});
// }
// final class RemoveAttLoading extends ServiceStatusState {}
// final class AddAttLoading extends ServiceStatusState {}
//
// final class CreateTicketError extends ServiceStatusState {
//   final dynamic errorResponse;
//   CreateTicketError(this.errorResponse);
//
// }