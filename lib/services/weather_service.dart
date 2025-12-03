
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../weather_forecast.dart';

class WeatherService {
  Future<WeatherForecast> fetchWeather() async {
    final response = await http.get(Uri.parse(
        'https://api.openweathermap.org/data/2.5/forecast?lat=46.7867&lon=-92.1005&units=imperial&cnt=8&appid=5aa6c40803fbb300fe98c6728bdafce7'));

    if (response.statusCode == 200) {
      return WeatherForecast.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather data: ${response.body}');
    }
  }
}
