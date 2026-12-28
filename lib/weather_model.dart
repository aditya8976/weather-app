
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
class DailyForecast {
  final String date;
  final int weatherCode;
  final double maxTemperature;
  final double minTemperature;

  DailyForecast({
    required this.date,
    required this.weatherCode,
    required this.maxTemperature,
    required this.minTemperature,
  });

  factory DailyForecast.fromJson(Map<String, dynamic> json) {
    return DailyForecast(
      date: json['date'],
      weatherCode: json['weather_code'],
      maxTemperature: (json['temperature_2m_max'] as num).toDouble(),
      minTemperature: (json['temperature_2m_min'] as num).toDouble(),
    );
  }
}
class HourlyForecast {
  final DateTime time;
  final double temperature;
  final double humidity;
  final int weatherCode;

  HourlyForecast({
    required this.time,
    required this.temperature,
    required this.humidity,
    required this.weatherCode,
  });

  factory HourlyForecast.fromJson(Map<String, dynamic> json) {
    return HourlyForecast(
      time: DateTime.parse(json['time']),
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      weatherCode: json['weather_code'],
    );
  }
}

