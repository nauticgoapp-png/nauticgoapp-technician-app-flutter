import 'dart:io';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:technician/config/helper/EnvHelper.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/logic/cubits/ticket_cubit/map_cubit/location_map_cubit.dart';
import 'package:technician/logic/cubits/ticket_cubit/map_cubit/technician_live_tracking_cubit.dart';
import 'package:technician/utils/export_files.dart';

class NavigateToLocationScreen extends StatelessWidget {
  final String? screenType;
  const NavigateToLocationScreen({super.key, this.screenType});

  @override
  Widget build(BuildContext context) {
    print('screenType----$screenType');

    final LatLng destinationLatLng = LatLng(
      double.parse(StorageHelper().getClientLat() ?? '0.0'),
      double.parse(StorageHelper().getClientLong() ?? '0.0'),
    );

    return
      BlocProvider(
        lazy: false,
      create: (_) =>  LocationMapCubit(
        screenType: screenType??'',
      googleApiKey: Platform.isAndroid ? EnvHelper.androidGcpKey : EnvHelper.iosGcpKey, destinationLatLng: destinationLatLng,
      )..init(),
      child: BlocBuilder<LocationMapCubit, LocationMapState>(
        builder: (context, state) {
          if (state.originLatLng == null) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // context.read<TechnicianTrackingCubit>().listenToTechnicianLocation();

          return Scaffold(
            appBar: PreferredSize(
              preferredSize: Size(0.0, 5.0.h),
              child: buildAppBar(
                context: context,
                title: AppString.navigateToLocation,
                style: AppTextStyles().nunitoSansTextStyle(
                  fontSize: FontHelper.size_18,
                  fontWeight: FontWeight.w700,
                  color: ColorHelper.goldColor,
                ),
              ),
            ),
            body: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: state.originLatLng!,
                    zoom: 14,
                  ),
                  markers: Set<Marker>.of(state.markers.values),
                  polylines: Set<Polyline>.of(state.polylines.values),
                  onMapCreated:
                  context.read<LocationMapCubit>().onMapCreated,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  // myLocationButtonEnabled: false,
                  // zoomControlsEnabled: false,
                  compassEnabled: true,
                  trafficEnabled: true,
                ),

                DraggableScrollableSheet(
                  initialChildSize: 0.25,
                  minChildSize: 0.2,
                  maxChildSize: 0.5,
                  builder: (context, scrollController) {
                    return Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius.vertical(top: Radius.circular(20)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(0, -2),
                          )
                        ],
                      ),
                      child: ListView(
                        controller: scrollController,
                        padding: const EdgeInsets.all(16),
                        children: [
                          titleWidget(text: 'GPS Coordinates'),
                          subTitleWidget(subText: '${state.originLatLng!.latitude.toStringAsFixed(4)}° N, ${state.originLatLng!.longitude.toStringAsFixed(4)}° E, '),
                          Divider(
                            color: ColorHelper.textFieldFillColor,
                            thickness: DimensHelper.dimens_2,
                            height: 2.0.h,
                          ),
                          titleWidget(text: 'Route'),
                          subTitleWidget(subText: "${state.startAddress ?? ''} → ${state.endAddress ?? ''}"),
                          Divider(
                            color: ColorHelper.textFieldFillColor,
                            thickness: DimensHelper.dimens_2,
                            height: 2.0.h,
                          ),
                          titleWidget(text: 'Estimated Time'),
                          subTitleWidget(subText: state.estimatedDuration ??  "Calculating..."),
                          Divider(
                            color: ColorHelper.textFieldFillColor,
                            thickness: DimensHelper.dimens_2,
                            height: 2.0.h,
                          ),
                          titleWidget(text: 'Distance'),
                          subTitleWidget(subText: state.estimatedDistance ?? "Calculating..."),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }


}

Widget titleWidget({String? text}){
  return Text(
    text ?? '',
    style: AppTextStyles().nunitoSansTextStyle(
        fontSize: FontHelper.size_14,
        height: 0.2.h,
        fontWeight: FontWeight.w400,
        color: ColorHelper.primaryColor),
  );
}

Widget subTitleWidget({String? subText}){
  return Text(
    subText ?? '',
    style: AppTextStyles().nunitoSansTextStyle(
        fontSize: FontHelper.size_16,
        fontWeight: FontWeight.w700,
        color: ColorHelper.primaryColor),
  );
}








