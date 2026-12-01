import 'dart:convert';

import 'package:http/http.dart' as http;

import 'weather_model.dart';

class WeatherFailure implements Exception {
  const WeatherFailure(this.message);

  final String message;
}

class WeatherService {
  WeatherService({
    http.Client? client,
    String apiKey = const String.fromEnvironment('OPENWEATHERMAP_API_KEY'),
  }) : _client = client ?? http.Client(),
       _apiKey = apiKey.trim();

  static const _openWeatherHost = 'api.openweathermap.org';
  final http.Client _client;
  final String _apiKey;

  bool get _usesOpenWeather => _apiKey.isNotEmpty;

  Future<Weather> forCity(String city) async {
    final query = city.trim();
    if (query.isEmpty) {
      throw const WeatherFailure('Hãy nhập tên thành phố.');
    }

    final (uri, resultsKey) = _usesOpenWeather
        ? (
            Uri.https(_openWeatherHost, '/geo/1.0/direct', {
              'q': query,
              'limit': '1',
              'appid': _apiKey,
            }),
            null,
          )
        : (
            Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
              'name': query,
              'count': '1',
              'language': 'vi',
            }),
            'results',
          );

    final data = await _get(uri);
    final results = resultsKey == null
        ? data as List<dynamic>
        : (data as Map<String, dynamic>)[resultsKey] as List<dynamic>? ?? [];
    if (results.isEmpty) {
      throw const WeatherFailure(
        'Không tìm thấy thành phố. Hãy kiểm tra tên và thử lại.',
      );
    }

    final match = results.first as Map<String, dynamic>;
    final latitude = (match[_usesOpenWeather ? 'lat' : 'latitude'] as num)
        .toDouble();
    final longitude = (match[_usesOpenWeather ? 'lon' : 'longitude'] as num)
        .toDouble();
    final names = match['local_names'] as Map<String, dynamic>?;
    final name = (names?['vi'] ?? match['name']) as String;
    final country =
        (match[_usesOpenWeather ? 'country' : 'country_code'] as String?) ?? '';
    return forCoordinates(
      latitude,
      longitude,
      place: _placeName(name, country),
    );
  }

  Future<Weather> forCoordinates(
    double latitude,
    double longitude, {
    String? place,
  }) {
    return _usesOpenWeather
        ? _openWeather(latitude, longitude, place)
        : _openMeteo(latitude, longitude, place);
  }

  Future<Weather> _openWeather(
    double latitude,
    double longitude,
    String? place,
  ) async {
    final data = await _get(
      Uri.https(_openWeatherHost, '/data/2.5/weather', {
        'lat': latitude.toString(),
        'lon': longitude.toString(),
        'units': 'metric',
        'lang': 'vi',
        'appid': _apiKey,
      }),
    ) as Map<String, dynamic>;
    final main = data['main'] as Map<String, dynamic>;
    final wind = data['wind'] as Map<String, dynamic>;
    final conditions = data['weather'] as List<dynamic>;
    if (conditions.isEmpty) {
      throw const FormatException('Empty weather conditions');
    }
    final condition = conditions.first as Map<String, dynamic>;
    final system = data['sys'] as Map<String, dynamic>?;
    final name = data['name'] as String? ?? '';
    final code = (condition['id'] as num).toInt();
    return Weather(
      place: place ?? _placeName(name, system?['country'] as String? ?? ''),
      temperature: (main['temp'] as num).toDouble(),
      description: condition['description'] as String,
      condition: switch (code) {
        >= 200 && < 300 => WeatherCondition.storm,
        >= 300 && < 600 => WeatherCondition.rain,
        >= 600 && < 700 => WeatherCondition.snow,
        >= 700 && < 800 => WeatherCondition.fog,
        800 => WeatherCondition.clear,
        >= 801 && <= 804 => WeatherCondition.clouds,
        _ => WeatherCondition.unknown,
      },
      humidity: (main['humidity'] as num).round(),
      windKph: (wind['speed'] as num).toDouble() * 3.6,
      minimum: (main['temp_min'] as num).toDouble(),
      maximum: (main['temp_max'] as num).toDouble(),
      source: 'OpenWeatherMap',
    );
  }

  Future<Weather> _openMeteo(
    double latitude,
    double longitude,
    String? place,
  ) async {
    final data = await _get(
      Uri.https('api.open-meteo.com', '/v1/forecast', {
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'current':
            'temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m',
        'daily': 'temperature_2m_min,temperature_2m_max',
        'forecast_days': '1',
        'timezone': 'auto',
        'wind_speed_unit': 'kmh',
      }),
    ) as Map<String, dynamic>;
    final current = data['current'] as Map<String, dynamic>;
    final daily = data['daily'] as Map<String, dynamic>;
    final low = daily['temperature_2m_min'] as List<dynamic>;
    final high = daily['temperature_2m_max'] as List<dynamic>;
    if (low.isEmpty || high.isEmpty) {
      throw const FormatException('Empty temperature range');
    }
    final code = (current['weather_code'] as num).toInt();
    final (condition, description) = switch (code) {
      0 => (WeatherCondition.clear, 'Trời quang'),
      1 || 2 => (WeatherCondition.clouds, 'Có mây'),
      3 => (WeatherCondition.clouds, 'Nhiều mây'),
      45 || 48 => (WeatherCondition.fog, 'Sương mù'),
      51 || 53 || 55 || 56 || 57 => (WeatherCondition.rain, 'Mưa phùn'),
      61 ||
      63 ||
      65 ||
      66 ||
      67 ||
      80 ||
      81 ||
      82 => (WeatherCondition.rain, 'Có mưa'),
      71 || 73 || 75 || 77 || 85 || 86 => (WeatherCondition.snow, 'Có tuyết'),
      95 || 96 || 99 => (WeatherCondition.storm, 'Có dông'),
      _ => (WeatherCondition.unknown, 'Chưa rõ điều kiện thời tiết'),
    };

    return Weather(
      place: place ?? 'Vị trí hiện tại',
      temperature: (current['temperature_2m'] as num).toDouble(),
      description: description,
      condition: condition,
      humidity: (current['relative_humidity_2m'] as num).round(),
      windKph: (current['wind_speed_10m'] as num).toDouble(),
      minimum: (low.first as num).toDouble(),
      maximum: (high.first as num).toDouble(),
      source: 'Open-Meteo',
    );
  }

  Future<Object?> _get(Uri uri) async {
    final response = await _client
        .get(uri)
        .timeout(const Duration(seconds: 12));
    switch (response.statusCode) {
      case 200:
        return jsonDecode(utf8.decode(response.bodyBytes));
      case 401:
      case 403:
        throw const WeatherFailure(
          'Không thể truy cập API thời tiết. Hãy kiểm tra cấu hình khóa OpenWeatherMap nếu bạn đang dùng khóa.',
        );
      case 429:
        throw const WeatherFailure(
          'API thời tiết đang giới hạn lượt truy cập. Hãy thử lại sau.',
        );
      default:
        throw const WeatherFailure(
          'Dịch vụ thời tiết tạm thời không phản hồi. Hãy thử lại.',
        );
    }
  }

  String _placeName(String city, String country) {
    if (city.isEmpty) return 'Vị trí hiện tại';
    return country.isEmpty ? city : '$city, $country';
  }

  void close() => _client.close();
}
