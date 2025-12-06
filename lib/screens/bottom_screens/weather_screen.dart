import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_agri_app/bloc/weather/weather_bloc.dart';
import 'package:smart_agri_app/bloc/weather/weather_state.dart';
import 'package:smart_agri_app/models/weather/weather_model.dart';

import '../../bloc/weather/weather_event.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final double latitude = 26.183;
  final double longitude = 91.733;

  @override
  void initState() {
    super.initState();
    context.read<WeatherBloc>().add(
      FetchCurrentWeather(lat: latitude, lon: longitude),
    );
    context.read<WeatherBloc>().add(
      FetchWeatherForecast(lat: latitude, lon: longitude, days: 3),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WeatherBloc, WeatherState>(
          builder: (context, state) {
            if(state is WeatherLoading){
              return Center(child: CircularProgressIndicator());
            } else if(state is WeatherLoaded){
              final weatherResponse = state.weatherResponse;
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCurrentWeather(weatherResponse),
                    if (weatherResponse.forecast != null) ..._buildForecast(weatherResponse.forecast!),
                  ],
                ),
              );
            } else if(state is WeatherError){
              return Center(child: Text(state.message));
            }
            return const Center(child: Text('Fetch weather data to get started'),);
          }
      ),
    );
  }



  Widget _buildCurrentWeather(WeatherResponse weather) {
    final iconUrl = 'http:${weather.currentWather.condition.icon}';
    return Card(
      color: Colors.green,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
          padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Image.network(iconUrl, width: 60, height: 60, color: Colors.white,),
            SizedBox(width: 10,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${weather.location.name}, ${weather.location.region}, ${weather.location.country}',
                  style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8,),
                Text(
                  '${weather.currentWather.tempC}°C',
                  style: TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4,),
                Text(
                  '${weather.currentWather.condition.text}',
                  style: TextStyle(fontSize: 16, color: Colors.yellow.shade200, fontWeight: FontWeight.normal),
                ),

                SizedBox(height: 4,),
                Text(
                  '${weather.currentWather.humidity}',
                  style: TextStyle(fontSize: 13, color: Colors.white, fontWeight: FontWeight.normal),
                ),

              ],
            )
          ],
        ),
      ),
    );
  }

  List<Widget> _buildForecast(Forecast forecast) {
    return [
      const SizedBox(height: 24,),
      const Text(
        '3-days Forecast',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8,),
      ...forecast.forecastday.map((day) {
        final iconUrl = 'http:${day.day.condition.icon}';

        return Card(
          color: Colors.white,
          margin: EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          child: ListTile(
            leading: Image.network(iconUrl, width: 40, height: 40,),
            title: Text(
              '${day.date}',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Max: ${day.day.maxtempC}°C, Min: ${day.day.mintempC}°C', style: TextStyle(fontSize: 11),),
            trailing: Text('${day.day.condition.text}', style: TextStyle(fontSize: 9),),
          ),
        );
      })
    ];
  }



}
