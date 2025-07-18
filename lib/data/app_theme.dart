import 'package:google_fonts/google_fonts.dart';
import '../utils/export_files.dart';

buildTheme() {
  return ThemeData(
    textTheme: GoogleFonts.nunitoSansTextTheme(ThemeData.light().textTheme),
    appBarTheme: const AppBarTheme(color: Colors.white, elevation: 0.0),
    bottomSheetTheme: const BottomSheetThemeData(backgroundColor: ColorHelper.primaryColor),
    colorScheme: ColorScheme.fromSeed(
      background: ColorHelper.whiteColor,
      surface: ColorHelper.whiteColor,
      surfaceTint: ColorHelper.whiteColor,
      seedColor: ColorHelper.primaryColor,
    ),
    useMaterial3: true,
  );
}
