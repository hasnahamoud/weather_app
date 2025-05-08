import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:http/http.dart'as http;
import 'package:weather_app_update/models/weather_model.dart';
class WeatherService{
  String baseUrl='https://api.openweathermap.org/data/2.5';

  Future<WeatherModel>getWeather({required String cityName})async{
    Uri url=Uri.parse('$baseUrl/forecast?q=$cityName&appid=5e85cc6b55c0d1d38a6652137e59aa58');
    http.Response response=await http.get(url);
    Map<String, dynamic>jsondata=jsonDecode(response.body);
    Map<String,dynamic>data=jsondata['list'][0];
    WeatherModel weatherData=WeatherModel.fromJson(data);

    return weatherData;

  }}