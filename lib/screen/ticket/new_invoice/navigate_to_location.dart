import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:technician/config/helper/storage_helper.dart';
import 'package:technician/logic/cubits/ticket_cubit/map_cubit/location_map_cubit.dart';
import 'package:technician/utils/export_files.dart';

class NavigateToLocationScreen extends StatelessWidget {
  const NavigateToLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LatLng destinationLatLng = LatLng(
      double.parse(StorageHelper().getClientLat() ?? '0.0'),
      double.parse(StorageHelper().getClientLong() ?? '0.0'),
    );

    return BlocProvider(
      create: (_) => LocationMapCubit(
        googleApiKey: "AIzaSyBWRbYiBHLhtmez-jXIzviOY7MlZvia6Pg",
        destinationLatLng: destinationLatLng,
      )..init(),
      child: BlocBuilder<LocationMapCubit, LocationMapState>(
        builder: (context, state) {
          if (state.originLatLng == null) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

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
                    zoom: 13,
                  ),
                  markers: Set<Marker>.of(state.markers.values),
                  polylines: Set<Polyline>.of(state.polylines.values),
                  onMapCreated:
                  context.read<LocationMapCubit>().onMapCreated,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                ),
                // DraggableScrollableSheet(
                //   initialChildSize: 0.25,
                //   minChildSize: 0.2,
                //   maxChildSize: 0.5,
                //   builder: (context, scrollController) {
                //     return Container(
                //       decoration: const BoxDecoration(
                //         color: Colors.white,
                //         borderRadius: BorderRadius.vertical(
                //           top: Radius.circular(20),
                //         ),
                //         boxShadow: [
                //           BoxShadow(
                //             color: Colors.black26,
                //             blurRadius: 6,
                //             offset: Offset(0, -2),
                //           )
                //         ],
                //       ),
                //       child: SingleChildScrollView(
                //         controller: scrollController,
                //         padding: EdgeInsets.symmetric(
                //           horizontal: DimensHelper.dimens_30,
                //           vertical: 2.0.h,
                //         ),
                //         child: _body(), // your info section
                //       ),
                //     );
                //   },
                // ),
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


// _body() {
//   String gpsCoordinates = "${originLatLng.latitude.toStringAsFixed(4)}° N, ${originLatLng.longitude.toStringAsFixed(4)}° E";
//
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       vGap(2.0.h),
//
//       Text(
//         AppString.navigateToLocationSub,
//         style: AppTextStyles().nunitoSansTextStyle(
//           fontSize: FontHelper.size_16,
//           fontWeight: FontWeight.w400,
//           color: ColorHelper.primaryColor,
//         ),
//       ),
//       vGap(2.0.h),
//       titleWidget(text: 'GPS Coordinates'),
//       subTitleWidget(subText: gpsCoordinates),
//       Divider(
//         color: ColorHelper.textFieldFillColor,
//         thickness: DimensHelper.dimens_2,
//         height: 2.0.h,
//       ),
//
//       titleWidget(text: 'Route'),
//       subTitleWidget(subText: "$startAddress → $endAddress"),
//       Divider(
//         color: ColorHelper.textFieldFillColor,
//         thickness: DimensHelper.dimens_2,
//         height: 2.0.h,
//       ),
//
//       titleWidget(text: 'Estimated Time'),
//       subTitleWidget(subText: estimatedDuration ?? "Calculating..."),
//       Divider(
//         color: ColorHelper.textFieldFillColor,
//         thickness: DimensHelper.dimens_2,
//         height: 2.0.h,
//       ),
//
//       titleWidget(text: 'Distance'),
//       subTitleWidget(subText: estimatedDistance ?? "Calculating..."),
//
//       vGap(2.0.h),
//
//     ],
//   );
//   // .paddingSymmetric(horizontal: DimensHelper.dimens_30);
// }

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



// class NavigateToLocationScreen extends StatelessWidget {
//   const NavigateToLocationScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size(0.0, 5.0.h),
//         child: buildAppBar(
//           context: context,
//           title: AppString.navigateToLocation,
//           style: AppTextStyles().nunitoSansTextStyle(
//             fontSize: FontHelper.size_18,
//             fontWeight: FontWeight.w700,
//             color: ColorHelper.goldColor,
//           ),
//         ),
//       ),
//       body: _buildMainBody(),
//     );
//   }
//
//
//   //------build main body -----
//
//   _buildMainBody(){
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             AppString.navigateToLocationSub,
//             style: AppTextStyles().nunitoSansTextStyle(
//               fontSize: FontHelper.size_16,
//               fontWeight: FontWeight.w400,
//               color: ColorHelper.primaryColor,
//             ),
//           ),
//           vGap(2.0.h),
//           titleWidget(text: 'GPS Coordinates'),
//           subTitleWidget(subText: '37.7321° N, 23.4563° E'),
//            Divider(color: ColorHelper.textFieldFillColor,thickness: DimensHelper.dimens_2,height: 3.0.h),
//
//           titleWidget(text: 'Route'),
//           subTitleWidget(subText: 'From Marina Zeas'),
//           Divider(color: ColorHelper.textFieldFillColor,thickness: DimensHelper.dimens_2,height: 3.0.h),
//
//           titleWidget(text: 'Estimated Time'),
//           subTitleWidget(subText: '38 minutes'),
//
//       vGap(4.0.h),

//
//           ClipRRect(
//               borderRadius: BorderRadius.circular(DimensHelper.dimens_12),
//               child: customAssetImage(imgName: AppImages.mapImg,
//               height: 45.0.h,
//               boxFit: BoxFit.fill,
//               width: double.maxFinite)),
//
//
//         ],
//       ).paddingAll(DimensHelper.dimens_30),
//     );
//   }
//
// }






