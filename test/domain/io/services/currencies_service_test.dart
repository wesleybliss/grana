import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grana/domain/constants/constants.dart';
import 'package:grana/domain/io/net/dio_client.dart';
import 'package:grana/domain/io/net/i_dio_client.dart';
import 'package:grana/domain/io/services/currencies_service.dart';
import 'package:grana/utils/logger.dart';

class _FakeDioClient implements IDioClient {
  _FakeDioClient(this._responseData);

  final Map<String, dynamic> _responseData;
  String? lastPath;

  @override
  final log = Logger('FakeDioClient');

  @override
  final Dio dio = Dio();

  @override
  Future<Response> get(String path) async {
    lastPath = path;
    return Response(
      requestOptions: RequestOptions(
        baseUrl: Constants.strings.baseUrl,
        path: path,
      ),
      statusCode: 200,
      data: _responseData,
    );
  }
}

void main() {
  group('Currencies API configuration', () {
    test('resolves to Cloudflare rates endpoint', () {
      final client = DioClient();
      final request = RequestOptions(
        baseUrl: client.dio.options.baseUrl,
        path: Constants.strings.currenciesPath,
      );

      expect(
        request.uri.toString(),
        equals('https://grana.gammagamma.co/rates/currencies.json'),
      );
    });

    test('fetches currencies from currenciesPath and parses response', () async {
      final fakeClient = _FakeDioClient({
        'source': 'r2',
        'timestamp': 1796423620035,
        'data': {
          'currencies': [
            {
              'symbol': 'AED',
              'name': 'United Arab Emirates Dirham',
              'rate': 3.6725,
            },
            {
              'symbol': 'USD',
              'name': 'United States Dollar',
              'rate': 1,
            },
          ],
        },
      });

      final service = CurrenciesService(fakeClient);
      final response = await service.fetchCurrencies();

      expect(fakeClient.lastPath, equals('/currencies.json'));
      expect(response, isNotNull);
      expect(response!.source, equals('r2'));
      expect(response.timestamp, equals(1796423620035));
      expect(response.data.currencies, hasLength(2));
      expect(response.data.currencies.first.symbol.value, equals('AED'));
      expect(response.data.currencies.first.rate.value, equals(3.6725));
      expect(response.data.currencies.last.symbol.value, equals('USD'));
      expect(response.data.currencies.last.rate.value, equals(1.0));
    });
  });
}
