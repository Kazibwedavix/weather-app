import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';
import '../widgets/weather_card.dart';
import '../utils/weather_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _controller = TextEditingController();
  Weather? _weather;
  bool _loading = false;
  String? _error;

 Future<void> _getWeather() async {
  final input = _controller.text.trim();

  // ✅ 1. Check empty
  if (input.isEmpty) {
    setState(() => _error = 'Please enter a city name.');
    return;
  }

  // ✅ 2. Check invalid characters
  final isValid = RegExp(r'^[a-zA-Z\s]+$').hasMatch(input);
  if (!isValid) {
    setState(() => _error = 'City name should only contain letters.');
    return;
  }

  // ✅ 3. Start loading
  setState(() {
    _loading = true;
    _error = null;
  });

  try {
    final data = await _weatherService.fetchWeather(input);
    setState(() => _weather = data);
  } catch (e) {
    if (e.toString().contains('404')) {
      setState(() => _error = 'City not found. Try another name.');
    } else {
      setState(() => _error = 'Error: ${e.toString()}');
    }
  } finally {
    setState(() => _loading = false);
  }
}


  @override
  Widget build(BuildContext context) {
    final gradient = _weather != null
        ? WeatherTheme.getBackground(_weather!.description)
        : const LinearGradient(
            colors: [Color(0xFF74ABE2), Color(0xFF5563DE)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          );

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Weather App',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Search city...',
                      hintStyle: const TextStyle(color: Colors.white70),
                      border: InputBorder.none,
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search, color: Colors.white),
                        onPressed: _getWeather,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: Center(
                    child: _loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : _error != null
                            ? Text(
                                _error!,
                                style: const TextStyle(color: Colors.redAccent),
                              )
                            : _weather != null
                                ? WeatherCard(weather: _weather!)
                                : const Text(
                                    'Search a city to see weather 🌤️',
                                    style: TextStyle(color: Colors.white70),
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
}
