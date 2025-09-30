import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/config/helper/string_helper.dart';
import 'location_cubit_state.dart';

class LocationCubit extends Cubit<LocationState> {
  LocationCubit() : super(LocationInitial());

  String fullAddress = '';
  String cityName = '';


  Future<void> getCurrentLocation({required BuildContext context, fromEditProfile}) async {
    emit(LocationLoading());

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        emit(LocationError(AppString.locationServicesDisabled));
        showLocationPermissionDialog(context);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          emit(LocationError(AppString.locationPermissionDenied));
          await Geolocator.openLocationSettings();
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        emit(LocationError(AppString.locationPermanentlyDenied));
        showLocationPermissionDialog(context);
        // await Geolocator.openAppSettings();
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
     desiredAccuracy: LocationAccuracy.high,
   );

        List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude??0.0, position.longitude ?? 0.0);
        Placemark place = placemarks.first;
        fullAddress = '${place.name}, ${place.street}, ${place.subLocality}, ${place.locality}, ${place.administrativeArea}, ${place.postalCode}, ${place.country}';

      final latStr = position.latitude.toString();
      final lonStr = position.longitude.toString();
      StorageHelper().setLat(latStr??'0.0');
      StorageHelper().setLong(lonStr??'0.0');
        cityName = place.administrativeArea??'';
        StorageHelper().setAddress(fullAddress);

        emit(LocationLoaded(
            position.latitude,
            position.longitude,
            fullAddress
        ));


    } catch (e) {
      emit(LocationError('Failed to get location: $e'));
    }
  }


}



void showLocationPermissionDialog(BuildContext context) {
  showCupertinoDialog(
    context: context,
    builder: (_) => CupertinoAlertDialog(
      title: const Text("Location Permission Needed"),
      content: const Text(
        "To check your current weather, please allow location access in Settings.",
      ),
      actions: [
        CupertinoDialogAction(
          child: const Text("Cancel"),
          onPressed: () => Navigator.pop(context),
        ),
        CupertinoDialogAction(
          isDefaultAction: true,
          child: const Text("Open Settings"),
          onPressed: () async {
            context.pop();
            await Geolocator.openAppSettings();
          },
        ),
      ],
    ),
  );
}


