class Weather {
  final String cityName;
  final String country;
  final String condition;
  final String icon;
  final double temp;
  final double humidity;
  final double windSpeed;
  final double pressure;

  Weather( {
    required this.cityName,
    required this.country,
    required this.condition, 
    required this.icon, 
    required this.temp, 
    required this.humidity, 
    required this.windSpeed, 
    required this.pressure
    });

factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json["location"]["name"],
      country: json["location"]["country"],
      condition: json["current"]["condition"]["text"], 
      icon: json["current"]["condition"]["icon"], 
      temp: json["current"]["temp_c"].toDouble(), 
      humidity: json["current"]["humidity"].toDouble(), 
      windSpeed: json["current"]["wind_kph"].toDouble(), 
      pressure: json["current"]["pressure_in"].toDouble()
    );
  }
}