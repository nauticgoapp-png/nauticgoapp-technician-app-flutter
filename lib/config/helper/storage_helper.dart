import 'package:shared_preferences/shared_preferences.dart';
import 'package:technician/main.dart';
import 'package:technician/network_manager/auth_device_data.dart';
import '../../utils/export_files.dart';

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

  Future<void> clear({String? routeName}) async{
    // try{
    //   if(StorageHelper().getUserLogInType() == 'google'){
    //     await GoogleSignIn().signOut();
    //   }else if (StorageHelper().getUserLogInType() == 'Apple'){
    //     await FirebaseAuth.instance.signOut();
    //   }
    // }catch (e){
    //   printValue(tag: 'Error while signout && clear data:=====> ',e.toString());
    // }
    _pref.clear();
    await UserAuthenticationApis().getId();
    navigatorKey.currentContext?.goNamed(RoutePath.loginScreen);
    // navigatorContext?.pushNamed(RoutePath.loginScreen);
    // Navigator.pushNamedAndRemoveUntil(navigatorKey.currentContext!, routeName??RouteName.logIn, (route) => false);
    debugPrint("LOGOUT ISSUE: clearing local pref");
  }



  void setIsLogin({value}){_pref.setBool("isLogin", value ?? true);}
  bool getIsLogin(){return _pref.getBool('isLogin')??false;}


  void setNotificationPermission({value}){_pref.setBool("setNotificationPermission", value ?? true);}
  bool getNotificationPermission(){return _pref.getBool('setNotificationPermission')??false;}


  void setUserBearerToken(value){_pref.setString("token", value ?? '');}
  String getUserBearerToken(){return _pref.getString('token')?? '';}

  void setUserRefreshToken(value){_pref.setString("refresh_token", value ?? '');}
  String getUserRefreshToken(){return _pref.getString('refresh_token')?? '';}


  void setUserId(value){_pref.setString("uid", value ?? '');}
  String getUserId(){return _pref.getString('uid')?? '';}


  void setUserName(value){_pref.setString("user_name", value ?? '');}
  String getUserName(){return _pref.getString('user_name')?? '';}


  void setUserContact(value){_pref.setString("user_contact", value ?? '');}
  String getUserContact(){return _pref.getString('user_contact')?? '';}



  void setCountyCode(value){_pref.setString("user_country_code", value ?? '');}
  String getCountryCode(){return _pref.getString('user_country_code')?? '';}


  void setAppVersionId(value){_pref.setString("appId", value ?? '');}
  String getAppVersionId(){return _pref.getString('ApId')?? '';}


  void setDeviceId(value){_pref.setString("device_id", value ?? '');}
  String getDeviceId(){return _pref.getString('device_id')?? '';}



  void setDeviceType(value){_pref.setString("device_type", value ?? '');}
  String getDeviceType(){return _pref.getString('device_type')?? '';}


  void setResetPasswordToken(value){_pref.setString("reset_password_token", value ?? '');}
  String getResetPasswordToken(){return _pref.getString('reset_password_token')?? '';}




  void setAddress(value){_pref.setString("app_location", value ?? '');}
  String getAddress(){return _pref.getString('app_location')?? '';}




  void setLat(value){_pref.setString("lat", value ?? '0.0');}
  String getLat(){return _pref.getString('lat')?? '0.0';}

  void setLong(value){_pref.setString("lng", value ?? '0.0');}
  String getLong(){return _pref.getString('lng')?? '0.0';}

// --------- client location-----

  void setClientLat(value){_pref.setString("lat", value ?? '0.0');}
  String getClientLat(){return _pref.getString('lat')?? '0.0';}

  void setClientLong(value){_pref.setString("lng", value ?? '0.0');}
  String getClientLong(){return _pref.getString('lng')?? '0.0';}


  void setClientId(value){_pref.setString("client_id", value ?? '');}
  String getClientId(){return _pref.getString('client_id')?? '';}


  void setTicketId(value){_pref.setString("ticket_id", value ?? '');}
  String getTicketId(){return _pref.getString('ticket_id')?? '';}




}