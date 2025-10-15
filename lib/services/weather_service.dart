import 'dart:convert';
import 'package:weather_app/Models/hourly_weather_model.dart';
import 'package:weather_app/Models/weather_model.dart';
import 'package:http/http.dart' as http;
class WeatherService {

  final String apiKey;
  
  static const String currentbaseUrl = 'https://api.weatherapi.com/v1/current.json';
  static const String forecastBaseUrl = 'https://api.weatherapi.com/v1/forecast.json';

  WeatherService({required this.apiKey});

  //get the weather from city name
  Future<Weather> getWeatherName(String cityName) async{
    try{
      final url = '$currentbaseUrl?key=$apiKey&q=$cityName&aqi=yes';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return Weather.fromJson(json);
      } else {
      throw Exception('Failed to load weather');
      }
    }catch(err){
      throw Exception("Failed to load weather data");
    }
  }

  //get hourly weather
  Future<WeatherDataHourly> getHourlyWeather(String cityName) async{
    try{
      final url = '$forecastBaseUrl?key=$apiKey&q=$cityName&days=1&aqi=no&alerts=no';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return WeatherDataHourly.fromJson(json);
      } else {
        throw Exception('Failed to load hourly weather');
      }
    }catch(err){
      throw Exception("Failed to load weather data hourly");
    }
  }
}