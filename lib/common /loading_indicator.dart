import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:technician/utils/export_files.dart';

Widget fixSizeLoader({size, color}) {
  return Center(
    child: SpinKitCircle(
      color: color ?? Colors.white,
      size: size ?? DimensHelper.dimens_50,
      // controller: AnimationController(duration: const Duration(milliseconds: 1200)),
    ),
  );
}


