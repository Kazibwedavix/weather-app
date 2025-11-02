import 'package:flutter/material.dart';

class WeatherTheme {
  static LinearGradient getBackground(String description) {
    description = description.toLowerCase();

    if (description.contains('rain')) {
      return const LinearGradient(
        colors: [Color(0xFF4A90E2), Color(0xFF145DA0)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else if (description.contains('cloud')) {
      return const LinearGradient(
        colors: [Color(0xFF859398), Color(0xFF283048)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else if (description.contains('clear')) {
      return const LinearGradient(
        colors: [Color(0xFFFFC371), Color(0xFFFF5F6D)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else if (description.contains('snow')) {
      return const LinearGradient(
        colors: [Color(0xFFE6DADA), Color(0xFF274046)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else {
      return const LinearGradient(
        colors: [Color(0xFF74ABE2), Color(0xFF5563DE)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    }
  }

  static String getWeatherIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@4x.png';
  }
}
