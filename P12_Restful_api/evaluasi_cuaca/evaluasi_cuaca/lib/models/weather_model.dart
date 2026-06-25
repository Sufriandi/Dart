import 'package:flutter/material.dart';

class WeatherData {
  final String cityName;
  final double temperature;
  final String description;
  final IconData icon;
  final int humidity;
  final double windSpeed;

  WeatherData({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
  });

  // Pemetaan data khusus dari JSON Open-Meteo
  factory WeatherData.fromOpenMeteo(Map<String, dynamic> json, String city) {
    final current = json['current'] as Map<String, dynamic>;

    final temp = (current['temperature_2m'] as num?)?.toDouble() ?? 0.0;
    final hum = current['relative_humidity_2m'] as int? ?? 0;
    final wind = (current['wind_speed_10m'] as num?)?.toDouble() ?? 0.0;
    final code = current['weather_code'] as int? ?? 0;

    String desc = 'Tidak Diketahui';
    IconData wIcon = Icons.cloud;

    // Memetakan standar kode cuaca WMO (World Meteorological Organization) ke dalam Ikon Flutter
    if (code == 0) {
      desc = 'Cerah Bersih';
      wIcon = Icons.wb_sunny;
    } else if (code == 1 || code == 2 || code == 3) {
      desc = 'Berawan';
      wIcon = Icons.cloud;
    } else if (code >= 45 && code <= 48) {
      desc = 'Berkabut';
      wIcon = Icons.foggy;
    } else if (code >= 51 && code <= 67) {
      desc = 'Gerimis / Hujan';
      wIcon = Icons.water_drop;
    } else if (code >= 71 && code <= 77) {
      desc = 'Salju';
      wIcon = Icons.ac_unit;
    } else if (code >= 80 && code <= 99) {
      desc = 'Badai Petir';
      wIcon = Icons.thunderstorm;
    }

    return WeatherData(
      cityName: city,
      temperature: temp,
      description: desc,
      humidity: hum,
      windSpeed: wind,
      icon: wIcon,
    );
  }
}