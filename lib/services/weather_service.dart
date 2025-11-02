import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  final String apiKey = '60e9863fdf295470b5f7b4f586329dee';

  final String geoUrl = 'https://api.openweathermap.org/geo/1.0/direct';
  final String weatherUrl = 'https://api.openweathermap.org/data/2.5/weather';

  /// Fetches weather data for a valid city.
  /// Uses OpenWeather Geocoding API to verify real cities before fetching weather.
  Future<Weather> fetchWeather(String city) async {
    // 1️⃣ Verify if the city exists
    final geoResponse = await http.get(
      Uri.parse('$geoUrl?q=$city&limit=1&appid=$apiKey'),
    );

    if (geoResponse.statusCode != 200) {
      throw Exception('Failed to validate city name. Try again.');
    }

    final geoData = jsonDecode(geoResponse.body);

    // 2️⃣ No city found
    if (geoData.isEmpty) {
      throw Exception('City not found. Please enter a valid city name.');
    }

    // 3️⃣ Extract latitude and longitude from verified city
    final lat = geoData[0]['lat'];
    final lon = geoData[0]['lon'];

    // 4️⃣ Fetch actual weather data using coordinates
    final weatherResponse = await http.get(
      Uri.parse('$weatherUrl?lat=$lat&lon=$lon&appid=$apiKey&units=metric'),
    );

    if (weatherResponse.statusCode != 200) {
      throw Exception('Failed to load weather data.');
    }

    final weatherData = jsonDecode(weatherResponse.body);
    return Weather.fromJson(weatherData);
  }
}
