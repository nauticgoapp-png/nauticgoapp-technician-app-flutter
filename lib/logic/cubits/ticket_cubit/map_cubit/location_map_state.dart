part of 'location_map_cubit.dart';

class LocationMapState extends Equatable {
  final LatLng? originLatLng;
  final Map<MarkerId, Marker> markers;
  final Map<PolylineId, Polyline> polylines;
  final String? estimatedDuration;
  final String? estimatedDistance;
  final String? startAddress;
  final String? endAddress;

  const LocationMapState({
    this.originLatLng,
    this.markers = const {},
    this.polylines = const {},
    this.estimatedDuration,
    this.estimatedDistance,
    this.startAddress,
    this.endAddress,
  });

  LocationMapState copyWith({
    LatLng? originLatLng,
    Map<MarkerId, Marker>? markers,
    Map<PolylineId, Polyline>? polylines,
    String? estimatedDuration,
    String? estimatedDistance,
    String? startAddress,
    String? endAddress,
  }) {
    return LocationMapState(
      originLatLng: originLatLng ?? this.originLatLng,
      markers: markers ?? this.markers,
      polylines: polylines ?? this.polylines,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      estimatedDistance: estimatedDistance ?? this.estimatedDistance,
      startAddress: startAddress ?? this.startAddress,
      endAddress: endAddress ?? this.endAddress,
    );
  }

  @override
  List<Object?> get props => [
    originLatLng,
    markers,
    polylines,
    estimatedDuration,
    estimatedDistance,
    startAddress,
    endAddress,
  ];
}

class LocationMapInitial extends LocationMapState {}
