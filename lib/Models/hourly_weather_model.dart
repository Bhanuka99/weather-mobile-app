class WeatherDataHourly {
  List<Hourly> hourly;

  WeatherDataHourly({required this.hourly});

  factory WeatherDataHourly.fromJson(Map<String, dynamic> json) {
    var hourList = json["forecast"]["forecastday"][0]["hour"] as List;
    List<Hourly> hourly = hourList.map((e) => Hourly.fromJson(e)).toList();
    return WeatherDataHourly(hourly: hourly);
  }
}

class Hourly {
  final String dt;
  final double temp;
  final String condition;
  final String icon;

  Hourly({
    required this.dt,
    required this.temp,
    required this.condition,
    required this.icon,
  });

  factory Hourly.fromJson(Map<String, dynamic> json) {
    return Hourly(
      dt: json["time"],
      temp: (json["temp_c"] as num).toDouble(),
      condition: json["condition"]["text"],
      icon: json["condition"]["icon"],
    );
  }
}
