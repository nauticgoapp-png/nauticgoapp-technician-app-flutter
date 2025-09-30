import 'package:shared_preferences/shared_preferences.dart';
import 'package:technician/main.dart';
import 'package:technician/network_manager/auth_device_data.dart';
import '../../utils/export_files.dart';

class StrParam {
  static String isLogin = 'isLogin';
  static String name = 'user_name';
  static String setNotificationPermission = 'setNotificationPermission';
  static String token = 'token';
  static String refreshToken = 'refresh_token';
  static String userEmail = 'user_email';
  static String userContact = 'user_contact';
  static String userCountryCode = 'user_country_code';
  static String appId = 'appId';
  static String deviceId = 'device_id';
  static String deviceType = 'device_type';
  static String resetPasswordToken = 'reset_password_token';
  static String appLocation = 'app_location';
  static String clientId = 'client_id';
  static String ticketId = 'ticket_id';
}

class StorageHelper {
  StorageHelper._();

  static final StorageHelper storageHelper = StorageHelper._();

  factory StorageHelper() {
    return storageHelper;
  }

  late SharedPreferences _pref;

  Future<void> init() async {
    _pref = await SharedPreferences.getInstance();
  }

  Future<void> clear({String? routeName}) async{
    _pref.clear();
    await UserAuthenticationApis().getId();
    navigatorKey.currentContext?.goNamed(RoutePath.loginScreen);
    debugPrint("LOGOUT ISSUE: clearing local pref");
  }

   void setLocation(String key, String value) {
    _pref.setString(key, value);
  }

  String getLocation(String key) {
    return _pref.getString(key) ?? '0.0';
  }
  void setIsLogin({bool value = true}) {
    _pref.setBool(StrParam.isLogin, value);
  }

  bool getIsLogin() {
    return _pref.getBool(StrParam.isLogin) ?? false;
  }

  void setNotificationPermission({bool value = true}) {
    _pref.setBool(StrParam.setNotificationPermission, value);
  }

  bool getNotificationPermission() {
    return _pref.getBool(StrParam.setNotificationPermission) ?? false;
  }

  void setUserBearerToken(String value) {
    _pref.setString(StrParam.token, value);
  }

  String getUserBearerToken() {
    return _pref.getString(StrParam.token) ?? '';
  }

  void setUserRefreshToken(String value) {
    _pref.setString(StrParam.refreshToken, value);
  }

  String getUserRefreshToken() {
    return _pref.getString(StrParam.refreshToken) ?? '';
  }

  void setUserId(String value) {
    _pref.setString("uid", value);
  }

  String getUserId() {
    return _pref.getString("uid") ?? '';
  }

  void setUserEmail(String value) {
    _pref.setString(StrParam.userEmail, value);
  }

  String getUserEmail() {
    return _pref.getString(StrParam.userEmail) ?? '';
  }

  void setUserName(String value) {
    _pref.setString(StrParam.name, value);
  }

  String getUserName() {
    return _pref.getString(StrParam.name) ?? '';
  }

  void setUserContact(String value) {
    _pref.setString(StrParam.userContact, value);
  }

  String getUserContact() {
    return _pref.getString(StrParam.userContact) ?? '';
  }

  void setCountryCode(String value) {
    _pref.setString(StrParam.userCountryCode, value);
  }

  String getCountryCode() {
    return _pref.getString(StrParam.userCountryCode) ?? '';
  }

  void setAppVersionId(String value) {
    _pref.setString(StrParam.appId, value);
  }

  String getAppVersionId() {
    return _pref.getString(StrParam.appId) ?? '';
  }

  void setDeviceId(String value) {
    _pref.setString(StrParam.deviceId, value);
  }

  String getDeviceId() {
    return _pref.getString(StrParam.deviceId) ?? '';
  }

  void setDeviceType(String value) {
    _pref.setString(StrParam.deviceType, value);
  }

  String getDeviceType() {
    return _pref.getString(StrParam.deviceType) ?? '';
  }

  void setResetPasswordToken(String value) {
    _pref.setString(StrParam.resetPasswordToken, value);
  }

  String getResetPasswordToken() {
    return _pref.getString(StrParam.resetPasswordToken) ?? '';
  }

  void setAddress(String value) {
    _pref.setString(StrParam.appLocation, value);
  }

  String getAddress() {
    return _pref.getString(StrParam.appLocation) ?? '';
  }

  void setLat(String value) {
    setLocation('lat', value);
  }

  String getLat() {
    return getLocation('lat');
  }

  void setLong(String value) {
    setLocation('lng', value);
  }

  String getLong() {
    return getLocation('lng');
  }

  // Client location
  void setClientLat(String value) {
    setLocation('lat', value);
  }

  String getClientLat() {
    return getLocation('lat');
  }

  void setClientLong(String value) {
    setLocation('lng', value);
  }

  String getClientLong() {
    return getLocation('lng');
  }

  void setClientId(String value) {
    _pref.setString(StrParam.clientId, value);
  }

  String getClientId() {
    return _pref.getString(StrParam.clientId) ?? '';
  }

  void setTicketId(String value) {
    _pref.setString(StrParam.ticketId, value);
  }

  String getTicketId() {
    return _pref.getString(StrParam.ticketId) ?? '';
  }
}
