// part of 'splash_cubit.dart';
//
// @immutable
// abstract class SplashState {}
//
// class SplashInitial extends SplashState {}
//
// class SplashLoading extends SplashState {}
//
// class SplashLoaded extends SplashState {
//   final bool isLogin;
//
//   SplashLoaded({required this.isLogin});
//
//   @override
//   bool operator ==(Object other) {
//     if (identical(this, other)) return true;
//     return other is SplashLoaded && other.isLogin == isLogin ;
//   }
//
//   @override
//   int get hashCode => isLogin.hashCode;
// }
//
// class SplashError extends SplashState {
//   final String message;
//
//   SplashError(this.message);
//
//   @override
//   bool operator ==(Object other) {
//     if (identical(this, other)) return true;
//     return other is SplashError && other.message == message;
//   }
//
//   @override
//   int get hashCode => message.hashCode;
// }
