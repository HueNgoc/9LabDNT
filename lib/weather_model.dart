enum WeatherCondition { clear, clouds, fog, rain, snow, storm, unknown }

class Weather {
  const Weather({
    required this.place,
    required this.temperature,
    required this.description,
    required this.condition,
    required this.humidity,
    required this.windKph,
    required this.minimum,
    required this.maximum,
    required this.source,
  });

  final String place;
  final double temperature;
  final String description;
  final WeatherCondition condition;
  final int humidity;
  final double windKph;
  final double minimum;
  final double maximum;
  final String source;
}
