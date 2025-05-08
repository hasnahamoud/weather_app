import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app_update/models/weather_model.dart';
import 'package:weather_app_update/pages/home_page.dart';
import 'package:weather_app_update/provider/weather_provider.dart';

void main() {
  runApp( ChangeNotifierProvider(
      create: (context){
        return WeatherProvider();
      },
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  WeatherModel?weatherData;


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return
      MaterialApp(
        theme: ThemeData(
          primarySwatch:Provider.of<WeatherProvider>(context).weatherData==null ?Colors.blue: Provider.of<WeatherProvider>(context).weatherData!.getColor(),
        ),
        home: HomePage(),

    );
  }
}
