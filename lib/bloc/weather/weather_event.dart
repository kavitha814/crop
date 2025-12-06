
abstract class WeatherEvent {}

class FetchCurrentWeather extends WeatherEvent {
  final double lat;
  final double lon;

  FetchCurrentWeather({required this.lat, required this.lon});
}


class FetchWeatherForecast extends WeatherEvent {
  final double lat;
  final double lon;
  final int days;

  FetchWeatherForecast({required this.lat, required this.lon, this.days = 3});
}