import 'package:shared_preferences/shared_preferences.dart';
class StorageHelper {
  StorageHelper._();
  static final StorageHelper storageHelper = StorageHelper._();

  factory StorageHelper (){
    return storageHelper;
  }

  late SharedPreferences _pref;

  Future<void> init() async {
    _pref = await SharedPreferences.getInstance();
  }

  // Future<void> clear({String? routeName}) async{
  //   try{
  //     if(StorageHelper().getUserLogInType() == 'google'){
  //       await GoogleSignIn().signOut();
  //     }else if (StorageHelper().getUserLogInType() == 'Apple'){
  //       await FirebaseAuth.instance.signOut();
  //     }
  //   }catch (e){
  //     printValue(tag: 'Error while signout && clear data:=====> ',e.toString());
  //   }
  //   _pref.clear();
  //   Navigator.pushNamedAndRemoveUntil(navigatorKey.currentContext!, routeName??RouteName.logIn, (route) => false);
  //   debugPrint("LOGOUT ISSUE: clearing local pref");
  // }



  void setIsLogin({value}){_pref.setBool("isLogin", value ?? true);}
  bool getIsLogin(){return _pref.getBool('isLogin')??false;}



}