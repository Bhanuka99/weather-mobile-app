import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/Pages/search_weather_page.dart';
import 'package:weather_app/controllers/weather_controller.dart';
import 'package:weather_app/widgets/display_weather.dart';
import 'package:weather_app/widgets/hourly_data.dart';

class HomePage extends StatelessWidget {
  final WeatherController weatherController = Get.put(WeatherController());

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('Weather App',style: TextStyle(
            fontWeight: FontWeight.w400
            ),
          ),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              Get.to(() => SearchWeatherPage());
            },
          ),
        ],
      ),
      body: Obx(() {
        if (weatherController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final weather = weatherController.weather.value;
        final hourlyWeather = weatherController.hourlyWeather.value;

        // Check if data is available
        if (weather.cityName.isEmpty) {
          return const Center(child: Text('No weather data available'));
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DisplayWeather(weather: weather),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text("Hourly Weather Forecast",style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold
                ),),
              ),
              if (hourlyWeather.hourly.isNotEmpty)
                HourlyData(hourlyWeather: hourlyWeather)
              else
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text("Loading hourly forecast..."),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}
