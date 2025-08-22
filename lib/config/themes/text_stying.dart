import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:technician/config/helper/dimens_helper.dart';
import 'package:technician/config/themes/ColorHelper.dart';

class AppTextStyles {
  static final TextStyle primaryStyle = GoogleFonts.nunitoSans(
    fontSize: DimensHelper.dimens_26,
    fontWeight: FontWeight.w800,
  );
  static final TextStyle appBarStyle = GoogleFonts.nunitoSans(
    fontSize: DimensHelper.dimens_16,
    fontWeight: FontWeight.w700,
  );

  static final TextStyle onBoardingHeadTextStyle = GoogleFonts.nunitoSans(
    fontSize: DimensHelper.dimens_20,
    color: ColorHelper.greenColor,
    fontWeight: FontWeight.w700,
  );


  TextStyle nunitoSansTextStyle({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.normal,
    Color color = Colors.black,
    double? height,
    FontStyle fontStyle = FontStyle.normal,
    TextDecoration? decoration,

  }) {
    return GoogleFonts.nunitoSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      fontStyle: fontStyle,
      decoration: decoration,
    );
  }



}
