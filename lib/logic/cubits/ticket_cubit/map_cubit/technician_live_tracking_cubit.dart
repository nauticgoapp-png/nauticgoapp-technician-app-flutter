import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:socket_io_client/socket_io_client.dart';

import 'location_map_cubit.dart';

class TechnicianTrackingCubit extends Cubit<LocationMapState> {
  final Socket socket;

  TechnicianTrackingCubit(this.socket) : super(LocationMapInitial());

  Future<void> init() async {
     socket.connect();
     listenToTechnicianLocation();
  }

  void listenToTechnicianLocation() {
    socket.on("technician_location", (data) {
      final newLatLng = LatLng(data["lat"], data["lng"]);

      final updatedMarkers = Map<MarkerId, Marker>.from(state.markers);
      updatedMarkers[MarkerId(data["technicianId"])] = Marker(
        markerId: MarkerId(data["technicianId"]),
        position: newLatLng,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      );

      emit(state.copyWith(
        originLatLng: newLatLng,
        markers: updatedMarkers,
      ));
    });
  }

  @override
  Future<void> close() {
    socket.off("technician_location");
    return super.close();
  }
}
