import 'package:flutter/material.dart';
import 'package:weather_app/Models/weather_model.dart';

class DisplayWeather extends StatelessWidget { 
  final Weather weather;
  const DisplayWeather({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                'https:${weather.icon}'.replaceAll('64x64', '128x128'),
                width: 350,
                height: 350,
                fit: BoxFit.contain,
              ),
            ),
            Text("${weather.cityName} | ${weather.country}", style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w300
            ),
            ),
            SizedBox(height: 10,),
            Text(
              '${weather.temp.toStringAsFixed(1)} °C',
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10,),
            Text(weather.condition,style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
            ),
            ),
            SizedBox(height: 30,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Color(0xffE9ECF1)
                      ),
                      child: Image.asset("assets/windspeed.png"),
                    ),
                    SizedBox(height: 5,),
                    Text("Wind speed"),
                    Text("${weather.windSpeed} km/h"),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Color(0xffE9ECF1)
                      ),
                      child: Image.asset("assets/pressure.png"),
                    ),
                    SizedBox(height: 5,),
                    Text("Pressure"),
                    Text("${weather.pressure} hPa"),
                  ],
                ),
                Column(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Color(0xffE9ECF1)
                      ),
                      child: Image.asset("assets/humidity.png"),
                    ),
                    SizedBox(height: 5,),
                    Text("Humidity"),
                    Text("${weather.humidity} %"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      );
  }

}