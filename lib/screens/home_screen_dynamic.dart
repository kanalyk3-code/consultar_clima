import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_icons/weather_icons.dart';
import '../providers/weather_provider.dart';

class HomeScreenDynamic extends StatefulWidget {
  const HomeScreenDynamic({super.key});

  @override
  State<HomeScreenDynamic> createState() => _HomeScreenDynamicState();
}

class _HomeScreenDynamicState extends State<HomeScreenDynamic> {
  final TextEditingController _cityController = TextEditingController();
  String? selectedCity;

  final List<String> cities = [
    "La Paz",
    "Cochabamba",
    "Santa Cruz",
    "Oruro",
    "Sucre",
    "Potosí",
    "Beni",
    "Tarija",
    "Pando",
  ];

  IconData _getWeatherIcon(String description) {
    description = description.toLowerCase();
    if (description.contains("nube")) return WeatherIcons.cloud;
    if (description.contains("lluvia")) return WeatherIcons.rain;
    if (description.contains("tormenta")) return WeatherIcons.thunderstorm;
    if (description.contains("nieve")) return WeatherIcons.snow;
    if (description.contains("despejado") || description.contains("soleado")) {
      return WeatherIcons.day_sunny;
    }
    return WeatherIcons.cloud_refresh;
  }

  Gradient _getBackgroundGradient(String description, double temp) {
    description = description.toLowerCase();

    if (description.contains("nieve")) {
      return LinearGradient(colors: [Colors.blue.shade100, Colors.blue.shade300]);
    }
    if (description.contains("lluvia") || description.contains("tormenta")) {
      return LinearGradient(colors: [Colors.grey.shade600, Colors.blueGrey.shade900]);
    }
    if (description.contains("nube")) {
      return LinearGradient(colors: [Colors.blueGrey.shade400, Colors.blueGrey.shade700]);
    }
    if (description.contains("despejado") || description.contains("soleado")) {
      if (temp <= 10) return LinearGradient(colors: [Colors.lightBlue.shade200, Colors.lightBlue.shade400]);
      if (temp > 10 && temp <= 25) return LinearGradient(colors: [Colors.green.shade200, Colors.green.shade400]);
      return LinearGradient(colors: [Colors.orange.shade300, Colors.orange.shade600]);
    }
    return LinearGradient(colors: [Colors.grey.shade300, Colors.grey.shade500]);
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("🌤️ Consulta de Clima"),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: AnimatedContainer(
        duration: const Duration(seconds: 1),
        decoration: BoxDecoration(
          gradient: weatherProvider.weather != null
              ? _getBackgroundGradient(
                  weatherProvider.weather!.description,
                  weatherProvider.weather!.temperature)
              : LinearGradient(colors: [Colors.blueGrey.shade200, Colors.blueGrey.shade400]),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _cityController,
                        decoration: const InputDecoration(
                          labelText: "Escribe una ciudad",
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.white70,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.search, color: Colors.blue),
                      onPressed: () {
                        if (_cityController.text.isNotEmpty) {
                          weatherProvider.getWeather(_cityController.text);
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                DropdownButton<String>(
                  hint: const Text("Selecciona una ciudad"),
                  value: selectedCity,
                  items: cities
                      .map((city) => DropdownMenuItem(
                            value: city,
                            child: Text(city),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCity = value;
                    });
                    if (value != null) {
                      weatherProvider.getWeather(value);
                    }
                  },
                ),
                const SizedBox(height: 20),
                if (weatherProvider.isLoading)
                  const CircularProgressIndicator(),
                if (weatherProvider.weather != null)
                  Center(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      color: Colors.black54,
                      elevation: 8,
                      margin: const EdgeInsets.all(16),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              weatherProvider.weather!.cityName,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            BoxedIcon(
                              _getWeatherIcon(weatherProvider.weather!.description),
                              size: 60,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "${weatherProvider.weather!.temperature.toStringAsFixed(1)} °C",
                              style: const TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              weatherProvider.weather!.description,
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                if (weatherProvider.weather == null && !weatherProvider.isLoading)
                  const Text(
                    "No hay datos aún",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
