import 'package:flutter/material.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:lottie/lottie.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  //api key
  final _weatherService = WeatherService("73d88046597bb120d98fe9ab1022ac13");
  Weather? _weather;
  // fech weather
  _fetchWeather() async {
    //get current city
    String city = await _weatherService.getCurrentCity();
    // fetch weather for city
    try {
      Weather weather = await _weatherService.getWeather(city);
      setState(() {
        _weather = weather;
      });
    }
    // catch any errors
    catch (e) {
      print(e);
    }
  }

  //weather animations
  String getWeatherAnimation(String? mainCondition) {
    if (mainCondition == null) return 'assets/sunny.json';
    switch (mainCondition.toLowerCase()) {
      case 'clouds':
        return 'assets/cloudy.json';
      case 'mist':
        return 'assets/cloudy.json';
      case 'smoke':
        return 'assets/cloudy.json';
      case 'haze':
        return 'assets/cloudy.json';
      case 'dust':
        return 'assets/cloudy.json';
      case 'thunderstorm':
        return 'assets/thunder.json';
      case 'fog':
        return 'assets/cloudy.json';
      case 'rain':
        return 'assets/rain.json';
      case 'drizzle':
        return 'assets/rain.json';
      case 'shower rain':
        return 'assets/rain.json';
      default:
        return 'assets/sunny.json';
    }
  }

  //init state
  @override
  void initState() {
    super.initState();
    //fetch weather on startup
    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //city name
            Text(_weather?.cityName ?? "Loading...", style: TextStyle(
              color: Colors.grey, fontSize: 30, fontWeight: FontWeight.bold
              
              ),),

            //animation
            Lottie.asset(getWeatherAnimation(_weather?.mainCondition)),

            //Temp
            Text('${_weather?.temperature.round()} °C', style: TextStyle(
              color: Colors.grey, fontSize: 30, fontWeight: FontWeight.bold
              
              ),),

            // weather condition
            Text(_weather?.mainCondition ?? "", style: TextStyle(
              color: Colors.grey, fontSize: 30, fontWeight: FontWeight.bold
              
              ),),
          ],
        ),
      ),
    );
  }
}
