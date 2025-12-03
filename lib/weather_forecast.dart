
class WeatherForecast {
  final List<WeatherEntry> entries;

  WeatherForecast({required this.entries});

  factory WeatherForecast.fromJson(Map<String, dynamic> json) {
    final List<dynamic> list = json['list'] as List<dynamic>;
    final entries = list
        .map((item) => WeatherEntry.fromJson(item as Map<String, dynamic>))
        .toList();
    return WeatherForecast(entries: entries);
  }
}

class WeatherEntry {
  final DateTime dateTime;
  final num temp;
  final String description;
  final String icon;
  final num humidity;
  final num windSpeed;

  WeatherEntry({
    required this.dateTime,
    required this.temp,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
  });

  factory WeatherEntry.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>;
    final weather = json['weather'] as List<dynamic>;
    final firstWeather = weather[0] as Map<String, dynamic>;
    final wind = json['wind'] as Map<String, dynamic>;

    return WeatherEntry(
      dateTime: DateTime.fromMillisecondsSinceEpoch((json['dt'] as int) * 1000),
      temp: main['temp'] as num,
      description: firstWeather['description'] as String,
      icon: firstWeather['icon'] as String,
      humidity: main['humidity'] as num,
      windSpeed: wind['speed'] as num,
    );
  }
}
