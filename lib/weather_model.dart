
class WeatherModel{
  final double temperature;
  final double  humidity;
  final double apparentTemperature;
  final double windspeed;
  final int  weathercode;
  final int isday;
  WeatherModel({required this.temperature,
  required this.humidity,
  required this. apparentTemperature,
  required this.windspeed,
  required this. weathercode,
  required this.isday});
  factory WeatherModel.fromJson(Map<String, dynamic> json){
    final current=json['current'];
    final temperature=(current['temperature_2m'] as num).toDouble();
    final humidity=(current['relative_humidity_2m'] as num).toDouble();
    final apparentTemperature=(current['apparent_temperature'] as num).toDouble();
    final windspeed=(current['wind_speed_10m'] as num).toDouble();
    final weathercode=(current['weather_code'] as num).toInt();
    final isday=(current['is_day'] as num).toInt();
    return WeatherModel(temperature: temperature, humidity: humidity, apparentTemperature: apparentTemperature, windspeed: windspeed, weathercode: weathercode, isday: isday);
  }
  
}
