import 'package:flutter/material.dart';

@immutable
abstract class LocationState {}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationLoaded extends LocationState {
  final double latitude;
  final double longitude;
  final String? fullAddress;

  LocationLoaded(this.latitude, this.longitude, this.fullAddress);
}

// class LocationLoaded2 extends LocationState {
//   final double latitude;
//   final double longitude;
//   final String? fullAddress2;
//
//   LocationLoaded2(this.latitude, this.longitude, this.fullAddress2);
// }

class LocationError extends LocationState {
  final String message;
  LocationError(this.message);
}