class ConstantsStrings {
  final appName = 'Grana';
  final appSlug = 'grana';
  final useLocalApiServer = false;

  bool get _useProductionApi {
    const bool isProduction = bool.fromEnvironment('dart.vm.product');
    return isProduction || !useLocalApiServer;
  }

  String get baseUrl {
    if (_useProductionApi) {
      return 'https://grana.gammagamma.co/rates';
    } else {
      return 'http://localhost:3002/api';
    }
  }

  String get currenciesPath {
    if (_useProductionApi) {
      return '/currencies.json';
    } else {
      return '/currencies';
    }
  }
}
