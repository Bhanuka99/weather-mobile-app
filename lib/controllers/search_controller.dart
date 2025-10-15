import 'dart:ui';

import 'package:weather_app/Models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';

import '../Models/hourly_weather_model.dart';

class SearchWeatherController extends GetxController{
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


  void fetchWeatherByCity(String cityName) async{
    if(cityName.isEmpty) return;
    try{
      isLoading(true);
      final WeatherService weatherService = WeatherService(apiKey: dotenv.env["WEATHER_API_KEY"] ?? "");
      var result = await weatherService.getWeatherName(cityName);
      var hourlyResult = await weatherService.getHourlyWeather(cityName);
      hourlyWeather.value =hourlyResult;
      weather.value =result;
    }catch(err){
      Get.snackbar(
          "Error",
          "Could not fetch weather for $cityName",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Color(0xFFFFE0E0),
          colorText: Color(0xFFB00020)
      );
    }finally{
      isLoading(false);
    }
  }
}