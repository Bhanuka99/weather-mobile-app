import 'package:weather_app/Models/hourly_weather_model.dart';
import 'package:weather_app/Models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';

class WeatherController extends GetxController{
  var weather = Weather(
                  cityName: '',
                  country: '',
                  condition: '',
                  icon: '',
                  temp: 0.0,
                  humidity: 0.0,
                  windSpeed: 0.0,
                  pressure: 0.0,
                ).obs;
  var isLoading = false.obs;

  var hourlyWeather = WeatherDataHourly(hourly: []).obs;

  @override
  void onInit() {
    fetchWeather();
    ever(weather, (_) => fetchHourlyWeather());
    super.onInit();
  }

  void fetchWeather() async{
    try {
      isLoading(true);
      final WeatherService weatherService = WeatherService(apiKey: dotenv.env["WEATHER_API_KEY"] ?? "");
      var result = await weatherService.getWeatherName("colombo");
      weather.value = result;
    } finally {
      isLoading(false);
    }
  }

  void fetchHourlyWeather() async{
    try {
      isLoading(true);
      final WeatherService weatherService = WeatherService(apiKey: dotenv.env["WEATHER_API_KEY"] ?? "");
      var result = await weatherService.getHourlyWeather("colombo");
      hourlyWeather.value = result;
    } finally {
      isLoading(false);
    }
  }
}