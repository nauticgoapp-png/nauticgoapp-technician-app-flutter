// import 'package:technician/config/helper/storage_helper.dart';
// import 'package:technician/utils/export_files.dart';
// part 'splash_state.dart';
//
//
//
// class SplashCubit extends Cubit<SplashState> {
//   SplashCubit() : super(SplashInitial());
//
//   Future<void> initializeApp() async {
//     emit(SplashLoading());
//     try {
//       bool isLogin = StorageHelper().getIsLogin();
//       await Future.delayed(const Duration(seconds: 3));
//       emit(SplashLoaded(isLogin: isLogin));
//     } catch (e) {
//       emit(SplashError("Failed to initialize app: $e"));
//     }
//   }
// }