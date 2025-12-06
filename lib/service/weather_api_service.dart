import 'package:dio/dio.dart';
import 'package:smart_agri_app/models/weather/weather_model.dart';


class WeatherApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://api.weatherapi.com/v1',
    connectTimeout: Duration(seconds: 30),
    receiveTimeout: Duration(seconds: 30),
  ));

  final String _apiKey = 'weather_api_key';

  Future<WeatherResponse> getCurrentWeather(double lat, double lon) async {
   try {
     final res = await _dio.get(
       '/current.json',
       queryParameters: {
         'key' : _apiKey,
         'q' : '$lat,$lon',
       }
     );

     return WeatherResponse.fromJson(res.data);

   } on DioException catch (e){
     throw Exception('Failed to load weather data: ${e.message}');
   }
  }

  Future<WeatherResponse> getForecast(double lat, double lon, int days) async {
    try {
      final res = await _dio.get(
          '/forecast.json',
          queryParameters: {
            'key' : _apiKey,
            'q' : '$lat,$lon',
            'days' : days,
            'alerts' : 'yes',
          }
      );

      return WeatherResponse.fromJson(res.data);

    } on DioException catch (e){
      throw Exception('Failed to load forecast: ${e.message}');
    }
  }



}