import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/controllers/search_controller.dart';
import 'package:weather_app/widgets/display_weather.dart';
import 'package:weather_app/widgets/hourly_data.dart';

class SearchWeatherPage extends StatelessWidget {

  final SearchWeatherController searchController = Get.put(SearchWeatherController());
  final TextEditingController _controller = TextEditingController();

  SearchWeatherPage({super.key});

  void _searchWeather() {
    final city = _controller.text.trim();
    if(city.isEmpty){
      Get.snackbar(
          "Warning",
          "Please Enter a City Name",
          backgroundColor: Colors.orange.shade100,
          colorText: Colors.black87,
      );
      return;
    }
    searchController.fetchWeatherByCity(city);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Weather"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  labelText: 'City Name',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: _searchWeather,
                  ),
                ),
                onSubmitted: (value) => _searchWeather(),
              ),
              SizedBox(height: 20,),
              Obx((){
                if(searchController.isLoading.value){
                  Center(child: CircularProgressIndicator());
                }
                final weather = searchController.weather.value;
                final hourlyWeather = searchController.hourlyWeather.value;
                if (weather.cityName.isEmpty) {
                  return const SizedBox();
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DisplayWeather(weather: weather),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text("Hourly Weather Forecast",style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold
                      ),),
                    ),
                    HourlyData(hourlyWeather: hourlyWeather,)
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
