import 'package:flutter/material.dart';
import 'package:weather_app/Models/hourly_weather_model.dart';

class HourlyData extends StatelessWidget {
  final WeatherDataHourly hourlyWeather;
  const HourlyData({super.key, required this.hourlyWeather});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: hourlyWeather.hourly.length,
        itemBuilder: (context, index) {
          final hour = hourlyWeather.hourly[index];
          final time = hour.dt.split(" ")[1];
          final temp = hour.temp;
          final icon = hour.icon.startsWith('//') ? 'https:${hour.icon}' : hour.icon;

          return Container(
            width: 90,
            margin: const EdgeInsets.only(left: 20, right: 5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [
                  Color(0xff408ADE),
                  Color(0xff5286CD),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0.5, 0),
                  blurRadius: 30,
                  spreadRadius: 1,
                  color: Color(0xffE4E4EE).withAlpha(150),
                )
              ],
            ),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 10),
                  child: Text(
                    time,
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.all(5),
                  child: Image.network(
                    icon,
                    width: 50,
                    height: 50,
                    fit: BoxFit.contain,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    "$temp°C",
                    style: TextStyle(color: Color(0xff171717)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
