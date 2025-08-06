// part of 'Matrix_cubit.dart';

import 'package:flutter/foundation.dart';
import 'package:technician/model/home_model/metrix_model.dart';

@immutable
sealed class MatrixState {}

final class MatrixInitial extends MatrixState {}
final class MatrixLoading extends MatrixState {}
final class MatrixSuccess extends MatrixState {
  final MatrixModel responseData;
  MatrixSuccess(this.responseData);
}
final class MatrixError extends MatrixState {}
