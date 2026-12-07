import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

import '../models/city.dart';
import '../models/weather.dart';
import '../repo/weather_repo.dart';

// Dio Provider
final dioProvider = Provider<Dio>((ref) {
  return Dio();
});

// Weather Repository Provider
final weatherRepoProvider = Provider<WeatherRepo>((ref) {
  final dio = ref.watch(dioProvider);

  return WeatherRepo(dio);
});

// City Notifier
class CityNotifier extends Notifier<City> {
  @override
  City build() {
    return cities.first;
  }

  void selectCity(City city) {
    state = city;
  }
}

// Selected City Provider
final selectedCityProvider =
NotifierProvider<CityNotifier, City>(
  CityNotifier.new,
);

// Weather Provider
final weatherProvider = FutureProvider<Weather>((ref) async {
  final selectedCity = ref.watch(selectedCityProvider);
  final repo = ref.watch(weatherRepoProvider);

  return repo.getWeather(
    selectedCity.latitude,
    selectedCity.longitude,
  );
});