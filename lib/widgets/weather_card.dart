import 'package:flutter/material.dart';
import 'package:weather_icons/weather_icons.dart';

class WeatherCard extends StatelessWidget {
  final String ciudad;
  final double temperatura;
  final String descripcion;

  const WeatherCard({
    super.key,
    required this.ciudad,
    required this.temperatura,
    required this.descripcion,
  });

  IconData _getWeatherIcon(String descripcion) {
    descripcion = descripcion.toLowerCase();
    if (descripcion.contains("nube")) return WeatherIcons.cloud;
    if (descripcion.contains("lluvia")) return WeatherIcons.rain;
    if (descripcion.contains("tormenta")) return WeatherIcons.thunderstorm;
    if (descripcion.contains("nieve")) return WeatherIcons.snow;
    if (descripcion.contains("despejado") || descripcion.contains("soleado")) {
      return WeatherIcons.day_sunny;
    }
    return WeatherIcons.cloud_refresh;
  }

  Color _getBackgroundColor(double temp) {
    if (temp <= 10) return Colors.blue.shade400; // frío
    if (temp > 10 && temp <= 25) return Colors.green.shade400; // templado
    return Colors.orange.shade400; // caluroso
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: _getBackgroundColor(temperatura),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              ciudad,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            BoxedIcon(
              _getWeatherIcon(descripcion),
              size: 60,
              color: Colors.white,
            ),
            const SizedBox(height: 10),
            Text(
              "${temperatura.toStringAsFixed(1)} °C",
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              descripcion,
              style: const TextStyle(
                fontSize: 20,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
