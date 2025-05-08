import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app_update/models/weather_model.dart';
import 'package:weather_app_update/services/weather_service.dart';

import '../provider/weather_provider.dart';

class SearchPage extends StatelessWidget {
  String ?cityName;
   TextInputType? inputType;
   SearchPage({this.updateUi});
  VoidCallback? updateUi;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       // backgroundColor: Colors.lightBlueAccent,
        title: Text(
          'Search a City',
        ),
      ),
      body: Center(
        child: TextField(
          onChanged:(data){
          cityName= data; },
          onSubmitted: (data)async{
            cityName= data;

          },

          keyboardType: inputType,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 35,horizontal: 24),
            label: Text('search',),
            border: OutlineInputBorder(),
            hintText: 'Enter a City',
            suffixIcon: GestureDetector(
                onTap: ()async
                {
                  WeatherService service=WeatherService();
                  WeatherModel weather = await service.getWeather(cityName: cityName!);
                  Provider.of<WeatherProvider>(context,listen: false).weatherData=weather;
                  Provider.of<WeatherProvider>(context,listen: false).cityName=cityName!;
                  Navigator.pop(context);
                },
                child: Icon(Icons.search)),
          ),
        ),
      ),
    );
  }
}

