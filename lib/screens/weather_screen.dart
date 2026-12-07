
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../models/weather.dart';
import '../providers/weather_providers.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  IconData getWeatherIcon(double temperature) {
    if (temperature >= 30) {
      return Icons.wb_sunny_rounded;
    } else if (temperature >= 15) {
      return Icons.cloud_rounded;
    } else {
      return Icons.ac_unit_rounded;
    }
  }

  String getWeatherDescription(double temperature) {
    if (temperature >= 30) return 'Hot & Sunny';
    if (temperature >= 15) return 'Pleasant Weather';
    return 'Cold Weather';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(selectedCityProvider);
    final weatherAsync = ref.watch(weatherProvider);

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF101D40),
              Color(0xFF183C70),
              Color(0xFF2563A5),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'WEATHER',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            letterSpacing: 3,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Forecast',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: IconButton(
                        onPressed: () {
                          ref.invalidate(weatherProvider);
                        },
                        icon: const Icon(
                          Icons.refresh_rounded,
                          color: Colors.white,
                          size: 25,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 35),

                // City Selector
                const Text(
                  'YOUR LOCATION',
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 11,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.15),
                    ),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<City>(
                      value: selectedCity,
                      isExpanded: true,
                      dropdownColor: const Color(0xFF183C70),
                      icon: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: Colors.white,
                      ),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                      items: cities.map((city) {
                        return DropdownMenuItem(
                          value: city,
                          child: Row(
                            children: [
                              const Icon(
                                Icons.location_on_rounded,
                                color: Color(0xFF70D6FF),
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Text(city.name),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (city) {
                        if (city != null) {
                          ref
                              .read(selectedCityProvider.notifier)
                              .selectCity(city);
                        }
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                // Weather Content
                weatherAsync.when(
                  loading: () => _buildLoading(),

                  error: (error, stackTrace) => _buildError(ref),

                  data: (weather) => _buildWeatherContent(
                    selectedCity.name,
                    weather,
                  ),
                ),

                const SizedBox(height: 35),

                // Footer
                Center(
                  child: Text(
                    'WEATHER DATA BY OPEN-METEO',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.45),
                      fontSize: 10,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherContent(String cityName, Weather weather) {
    return Column(
      children: [
        const SizedBox(height: 15),

        Text(
          cityName.toUpperCase(),
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
            letterSpacing: 4,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 25),

        // Weather Icon
        Icon(
          getWeatherIcon(weather.temperature),
          color: const Color(0xFFFFD166),
          size: 115,
        ),

        const SizedBox(height: 20),

        // Temperature
        Text(
          '${weather.temperature.toStringAsFixed(1)}°',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 90,
            fontWeight: FontWeight.w300,
            height: 1,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          getWeatherDescription(weather.temperature),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 45),

        // Weather Details Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: Colors.white.withOpacity(0.15),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'WEATHER DETAILS',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 11,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              Row(
                children: [
                  Expanded(
                    child: _buildDetailItem(
                      Icons.air_rounded,
                      'Wind Speed',
                      '${weather.windSpeed.toStringAsFixed(1)} km/h',
                    ),
                  ),

                  Container(
                    width: 1,
                    height: 65,
                    color: Colors.white24,
                  ),

                  Expanded(
                    child: _buildDetailItem(
                      Icons.thermostat_rounded,
                      'Temperature',
                      '${weather.temperature.toStringAsFixed(1)} °C',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailItem(
      IconData icon,
      String title,
      String value,
      ) {
    return Column(
      children: [
        Icon(
          icon,
          color: const Color(0xFF70D6FF),
          size: 28,
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildLoading() {
    return const SizedBox(
      height: 420,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: Color(0xFF70D6FF),
              strokeWidth: 3,
            ),
            SizedBox(height: 20),
            Text(
              'Getting weather data...',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildError(WidgetRef ref) {
    return SizedBox(
      height: 420,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              color: Color(0xFFFFD166),
              size: 75,
            ),
            const SizedBox(height: 20),
            const Text(
              'Oops! No weather data',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Check your internet connection\nand try again.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white60,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: () {
                ref.invalidate(weatherProvider);
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                foregroundColor: const Color(0xFF183C70),
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
