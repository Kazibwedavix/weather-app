class Weather {
  final String city;
  final double temperature;
  final int humidity;
  final String description;
    final String icon; 


  Weather({
    required this.city,
    required this.temperature,
    required this.humidity,
    required this.description,
    required this.icon,

  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['name'],
      temperature: json['main']['temp'].toDouble(),
      humidity: json['main']['humidity'],
      description: json['weather'][0]['description'],
            icon: json['weather'][0]['icon'], 

    );
  }
}
