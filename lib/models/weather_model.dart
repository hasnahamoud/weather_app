import 'package:flutter/material.dart';

class WeatherModel {
  String description;
  DateTime dt_txt;
  double temp;
  double temp_min;
  double temp_max;
  WeatherModel({
    required this.description,
    required this.dt_txt,
    required this.temp,
    required this.temp_max,
    required this.temp_min});
  factory WeatherModel.fromJson(Map<String, dynamic> data) {
    return WeatherModel(
      description: data['weather'][0]['description'] ?? 'No description',
      dt_txt:DateTime.parse(data['dt_txt'] ?? 'No date') ,
      temp: ((data['main']['temp'] as num) - 273.15).toDouble(),
      temp_max: ((data['main']['temp_max'] as num) - 273.15).toDouble(),
      temp_min: ((data['main']['temp_min'] as num) - 273.15).toDouble(),);
  }



  String getImage(){
    if (description=='clear sky')
    { return 'assets/images/clear.png';}
    if (description=='few clouds'||description=='scattered clouds'||description=='broken clouds'||description== 'overcast clouds')
    { return 'assets/images/cloudy.png';}
    if (description=='shower rain'||description=='rain'||description=='light rain')
    { return 'assets/images/rainy.png';}
    if (description=='thunderstorm')
    { return 'assets/images/thunderstorm.png';}
    if (description=='snow')
    { return 'assets/images/snow.png';}
    if (description=='mist')
    { return 'assets/images/images (1).png';}

    else{
      return'assets/images/cloudy.png';
    }
  }
  MaterialColor getColor() {
    if (description == 'clear sky') {
      return Colors.orange;
    }
    if (description == 'few clouds' || description == 'scattered clouds' ||
        description == 'broken clouds'||description== 'overcast clouds') {
      return Colors.grey;
    }
    if (description == 'shower rain' || description == 'rain'||description=='light rain') {
      return Colors.cyan;
    }
    if (description == 'thunderstorm') {
      return Colors.grey;
    }
    if (description == 'snow') {
      return Colors.blue;
    }
    if (description == 'mist') {
      return Colors.grey;
    }

    else {
      return Colors.orange;
    }}}