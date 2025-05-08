import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app_update/pages/search_page.dart';
import 'package:weather_app_update/provider/weather_provider.dart';
import '../models/weather_model.dart';
class HomePage extends StatefulWidget {
   HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void updateUi(){
    setState(() {

    });
  }
  @override
  Widget build(BuildContext context) {
    WeatherModel? weatherData =
        Provider.of<WeatherProvider>(context).weatherData;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: weatherData?.getColor()?? Colors.blue,
        title: Text(
          'Weather App',
          style: TextStyle(
              color: Colors.white,
          ),
        ),
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context){
              return SearchPage(updateUi:updateUi);
            }));
               },
            icon: Icon(Icons.search),
            color: Colors.white),
        ],
      ),
      body:Provider.of<WeatherProvider>(context).weatherData==null? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('There is no weather 😔 '
                'start searching now🔎 ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
              ),
            ),
          ],
        ),
      ) :Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              weatherData!.getColor(),
              weatherData.getColor()[300]!,
              weatherData.getColor()[100]!,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          )
        ) ,

        child: Column(
          children: [
            Spacer(flex: 3),
            Text(
              Provider.of<WeatherProvider>(context).cityName!,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              ' updated :${weatherData.dt_txt.hour.toString()}:'
                  '${weatherData.dt_txt.second.toString()}',

              style: TextStyle(
                fontSize: 23,
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image.asset(weatherData.getImage()),
                Text(weatherData.temp.toInt().toString(),
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Column(
                  children: [
                    Text('maxTemp: ${weatherData.temp_max.toInt()}'),
                    Text('minTemp: ${weatherData.temp_min.toInt()}'),
                  ],
                ),
              ],
            ),
            Spacer(),
            Text(
              weatherData.description,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(flex: 5),
          ],
        ),
      ),
    );
  }
}
