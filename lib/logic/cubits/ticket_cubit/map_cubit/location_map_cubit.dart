import 'dart:async';
import 'dart:convert';
 import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:technician/config/helper/storage_helper.dart';
 import '../../../../services/socket_services/tacking_socket_service.dart' show SocketService;
import 'movement_notification.dart';
part 'location_map_state.dart';

class LocationMapCubit extends Cubit<LocationMapState> {
  LocationMapCubit({required this.screenType, required this.googleApiKey, required this.destinationLatLng}) : super(LocationMapInitial()){
    _notificationService.init();
  }
  final String screenType;
  final String googleApiKey;
  final LatLng destinationLatLng;
  final socketService = SocketService();
  DateTime _lastPolylineUpdate = DateTime.now();
  final Completer<GoogleMapController> _controller = Completer();
  late PolylinePoints polylinePoints;

  StreamSubscription<Position>? positionStream;
  final NotificationMapService _notificationService = NotificationMapService();

  Future<void> init() async {
    polylinePoints = PolylinePoints(apiKey: googleApiKey);

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final originLatLng = LatLng(position.latitude, position.longitude);
    // final originLatLng = LatLng(20.081729, 79.826033);
    final markers = <MarkerId, Marker>{
      const MarkerId("origin"): Marker(
        markerId: const MarkerId("origin"),
        position: originLatLng,
        icon: BitmapDescriptor.defaultMarker,
      ),
      const MarkerId("destination"): Marker(
        markerId: const MarkerId("destination"),
        position: destinationLatLng,
        icon: BitmapDescriptor.defaultMarkerWithHue(90),
      ),
    };

    emit(state.copyWith(
      originLatLng: originLatLng,
      markers: markers,
    ));

    await getRouteDetails();
    await getPolyline();

    _trackLiveLocation();
  }

  Future<void> getRouteDetails() async {
    if (state.originLatLng == null) return;

    final url =
        "https://maps.googleapis.com/maps/api/directions/json?origin=${state.originLatLng!.latitude},${state.originLatLng!.longitude}&destination=${destinationLatLng.latitude},${destinationLatLng.longitude}&mode=driving&key=$googleApiKey";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data["status"] == "OK") {
        var route = data["routes"][0];
        var leg = route["legs"][0];

        emit(state.copyWith(
          estimatedDuration: leg["duration"]["text"],
          estimatedDistance: leg["distance"]["text"],
          startAddress: leg["start_address"],
          endAddress: leg["end_address"],
        ));
      }
    }
  }

  Future<void> getPolyline() async {
    if (state.originLatLng == null) return;

    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      request: PolylineRequest(
        origin: PointLatLng(state.originLatLng!.latitude, state.originLatLng!.longitude),
        destination: PointLatLng(destinationLatLng.latitude, destinationLatLng.longitude),
        mode: TravelMode.driving,
      ),
    );

    if (result.points.isNotEmpty) {
      final polylineCoordinates = result.points.map((p) => LatLng(p.latitude, p.longitude)).toList();

      final polyline = Polyline(
        polylineId: const PolylineId("poly"),
        color: Colors.blue,
        points: polylineCoordinates,
        width: 5,
      );

      emit(state.copyWith(
        polylines: {const PolylineId("poly"): polyline},
      ));
    }
  }

  void _trackLiveLocation() {
    const LocationSettings settings = LocationSettings(
      accuracy: LocationAccuracy.bestForNavigation,
      distanceFilter: 5,
      timeLimit: Duration(seconds: 10),
    );

    positionStream = Geolocator.getPositionStream(locationSettings: settings).listen(
      (Position position) async {
        final newLatLng = LatLng(position.latitude, position.longitude);

        if (DateTime.now().difference(_lastPolylineUpdate).inSeconds > 10)
            // || (await _calculateDistance(state.originLatLng!, newLatLng)) > 100)
        {
          await getPolyline();
          _lastPolylineUpdate = DateTime.now();
        }


        // Update origin marker
        final updatedMarkers = Map<MarkerId, Marker>.from(state.markers);
        updatedMarkers[const MarkerId("origin")] = Marker(
            markerId: const MarkerId("origin"),
            position: newLatLng,
            icon: BitmapDescriptor.defaultMarker,
            rotation: position.heading,
            anchor: const Offset(0.5, 0.5));
         socketService.connect(StorageHelper().getUserId() ?? '_', "technician");

        //send my location ------
        if (screenType == 'sos') {
          socketService.updateLocation(latitude: position.latitude, longitude: position.longitude, type: "sos");
        } else {
          socketService.updateLocation(latitude: position.latitude, longitude: position.longitude, type: "ticket");
        }


        _notificationService.showTechnicianUpdateNotification(
          title: 'Location Updated',
          body: 'You\'r now at ${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}',
          payload: 'technician_update:${position.latitude.toString()??'0.0'},${position.longitude.toString()??'0.0'}',
        );


        emit(state.copyWith(
          originLatLng: newLatLng,
          markers: updatedMarkers,
        ));

        await getRouteDetails();
        await getPolyline();
        final controller = await _controller.future;
        controller.animateCamera(CameraUpdate.newLatLng(newLatLng));

      },
    );
  }


  void onMapCreated(GoogleMapController controller) {
    if (!_controller.isCompleted) {
      _controller.complete(controller);
    }
  }

  @override
  Future<void> close() {
    positionStream?.cancel();
    return super.close();
  }
}
