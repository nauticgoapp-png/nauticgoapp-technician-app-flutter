enum Environment {dev, prod}

abstract class AppEnvironment {

  static late String baseUrl;
  static late Environment _environment;
  static Environment get environment => _environment;

  static setUpEnv(Environment env){
    _environment = env;

    switch (env){

      case Environment.prod:
        baseUrl = 'https://nauticgo-api.alcax.com';
        break;

      case Environment.dev:
        baseUrl = 'https://nauticgo-api.alcax.com';
        // baseUrl = 'https://845539fb215d.ngrok-free.app/api/v1';
        break;

      default:
        baseUrl = "";
        break;
    }
  }
}