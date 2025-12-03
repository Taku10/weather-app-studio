
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../weather_forecast.dart';

class HourlyForecast extends StatelessWidget {
  final List<WeatherEntry> hourlyForecast;

  const HourlyForecast({super.key, required this.hourlyForecast});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('3-Hour Forecast', style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 16),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: hourlyForecast.length,
              itemBuilder: (context, index) {
                return _buildForecastDay(context, hourlyForecast[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForecastDay(BuildContext context, WeatherEntry day) {
    final hour = DateFormat('ha').format(day.dateTime);
    final temp = day.temp.round();
    final icon = 'https://openweathermap.org/img/wn/${day.icon}@2x.png';

    return InkWell(
      onTap: () => _showDetailedMetrics(context, day),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 110,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor.withAlpha(51),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(hour, style: Theme.of(context).textTheme.bodyLarge),
            Image.network(icon, width: 60, height: 60),
            Text('$temp°F', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  void _showDetailedMetrics(BuildContext context, WeatherEntry day) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('EEEE, MMMM d, ha').format(day.dateTime),
                style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 16),
              _buildMetricRow(context, 'Humidity', '${day.humidity}%'),
              _buildMetricRow(context, 'Wind Speed', '${day.windSpeed} mph'),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMetricRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyLarge),
          Text(value, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
