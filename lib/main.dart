import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

import 'location.dart';
import 'networking.dart';
import 'weather_model.dart';

void main() => runApp(const ClimaApp());

const _outdoors = Color(0xFFF0F6FD);
const _blue = Color(0xFF1769B4);
const _ink = Color(0xFF132C47);

class ClimaApp extends StatelessWidget {
  const ClimaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clima',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _blue),
        scaffoldBackgroundColor: _outdoors,
        appBarTheme: const AppBarTheme(backgroundColor: _outdoors),
      ),
      home: const WeatherPage(),
    );
  }
}

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _city = TextEditingController();
  final _service = WeatherService();
  Weather? _weather;
  String? _error;
  bool _loading = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load(() => _service.forCity('Hanoi')));
  }

  void _search() {
    final name = _city.text.trim();
    if (name.isEmpty) {
      setState(() {
        _requestId++;
        _loading = false;
        _error = 'Hãy nhập tên thành phố.';
      });
      return;
    }
    FocusScope.of(context).unfocus();
    unawaited(_load(() => _service.forCity(name)));
  }

  void _useLocation() {
    FocusScope.of(context).unfocus();
    unawaited(
      _load(() async {
        final position = await readDeviceLocation();
        return _service.forCoordinates(position.latitude, position.longitude);
      }),
    );
  }

  Future<void> _load(Future<Weather> Function() request) async {
    final id = ++_requestId;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await request();
      if (!mounted || id != _requestId) return;
      setState(() {
        _weather = result;
        _loading = false;
      });
    } catch (error) {
      if (!mounted || id != _requestId) return;
      setState(() {
        _loading = false;
        _error = switch (error) {
          WeatherFailure(:final message) => message,
          LocationFailure(:final message) => message,
          PermissionDeniedException() => 'Bạn chưa cấp quyền vị trí. Hãy kiểm tra quyền hoặc tìm theo thành phố.',
          LocationServiceDisabledException() =>
            'Hãy bật dịch vụ vị trí trên thiết bị.',
          TimeoutException() => 'Yêu cầu mất quá nhiều thời gian. Hãy thử lại.',
          http.ClientException() =>
            'Không kết nối được dịch vụ thời tiết. Hãy kiểm tra mạng.',
          _ =>
            'Không lấy được dữ liệu. Hãy thử lại hoặc tìm một thành phố khác.',
        };
      });
    }
  }

  @override
  void dispose() {
    _city.dispose();
    _service.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final weather = _weather;
    final error = _error;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima'),
        centerTitle: true,
        foregroundColor: _ink,
        actions: [
          IconButton(
            tooltip: 'Vị trí hiện tại',
            onPressed: _useLocation,
            icon: const Icon(Icons.my_location),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _city,
                        textInputAction: TextInputAction.search,
                        onSubmitted: (_) => _search(),
                        decoration: InputDecoration(
                          hintText: 'Nhập tên thành phố',
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: _search,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(64, 54),
                      ),
                      child: const Text('Tìm'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (_loading)
                  const LinearProgressIndicator(
                    semanticsLabel: 'Đang tải thời tiết',
                  ),
                if (error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Semantics(
                      liveRegion: true,
                      child: Text(
                        error,
                        style: textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  ),
                if (weather != null) ...[
                  const SizedBox(height: 12),
                  _WeatherCard(weather: weather),
                  const SizedBox(height: 10),
                  Text(
                    'Nguồn: ${weather.source}',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WeatherCard extends StatelessWidget {
  const _WeatherCard({required this.weather});

  final Weather weather;

  String _degrees(double value) => '${value.round()} °C';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final icon = switch (weather.condition) {
      WeatherCondition.clear => Icons.wb_sunny_outlined,
      WeatherCondition.clouds => Icons.cloud_outlined,
      WeatherCondition.fog => Icons.blur_on,
      WeatherCondition.rain => Icons.water_drop_outlined,
      WeatherCondition.snow => Icons.ac_unit,
      WeatherCondition.storm => Icons.thunderstorm_outlined,
      WeatherCondition.unknown => Icons.cloud_queue,
    };

    final stats = [
      (
        icon: Icons.water_drop_outlined,
        label: 'Độ ẩm',
        value: '${weather.humidity}%',
      ),
      (
        icon: Icons.air,
        label: 'Tốc độ gió',
        value: '${weather.windKph.toStringAsFixed(1)} km/h',
      ),
      (
        icon: Icons.arrow_downward,
        label: 'Thấp nhất',
        value: _degrees(weather.minimum),
      ),
      (
        icon: Icons.arrow_upward,
        label: 'Cao nhất',
        value: _degrees(weather.maximum),
      ),
    ];

    return Column(
      children: [
        Card(
          elevation: 0,
          color: const Color(0xFFE0EFFD),
          margin: EdgeInsets.zero,
          child: SizedBox(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                children: [
                  Text(
                    weather.place,
                    textAlign: TextAlign.center,
                    style: textTheme.titleLarge?.copyWith(
                      color: _ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Icon(icon, color: _blue, size: 68),
                  const SizedBox(height: 8),
                  Text(
                    _degrees(weather.temperature),
                    style: textTheme.displayMedium?.copyWith(
                      color: _ink,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    weather.description,
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium?.copyWith(color: _ink),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth < 350
                ? constraints.maxWidth
                : (constraints.maxWidth - 10) / 2;
            return Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final stat in stats)
                  SizedBox(
                    width: width,
                    child: Card(
                      margin: EdgeInsets.zero,
                      elevation: 0,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Icon(stat.icon, color: _blue),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(stat.label, style: textTheme.bodySmall),
                                  Text(
                                    stat.value,
                                    style: textTheme.titleSmall?.copyWith(
                                      color: _ink,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
