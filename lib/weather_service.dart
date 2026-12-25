import 'dart:convert';
import 'package:http/http.dart' as http;
import 'location_model.dart';
import 'weather_model.dart';
class WeatherService {
  Future<LocationModel> searchLocation(String cityName) async{
   final url=Uri.https('geocoding-api.open-meteo.com','/v1/search',{'name': cityName,
    'count': '1',
    'language': 'en',
    'format': 'json',});
    final response=await http.get(url);
    if( response.statusCode==200){
      final data=jsonDecode(response.body);
      if (data['results'].isNotEmpty)
      {final loc=data['results'][0];
      final location = LocationModel.fromJson(loc);
    return location;}
      throw Exception("city not found");
    }
    throw Exception("Something went wrong");
  }
  Future <WeatherModel> fetchWeather(
    double latitude,
    double longitude
  )async{
    final url=Uri.https('api.open-meteo.com','/v1/forecast',{'latitude':latitude.toString(),'longitude':longitude.toString(),'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,is_day,weather_code,wind_speed_10m'});
    final response=await http.get(url);
    if(response.statusCode==200){
      final data=jsonDecode(response.body);
      final weather=WeatherModel.fromJson(data);
      return weather; 
    }
    throw Exception('location cannot be accessed');
  }
  Future<WeatherModel> getWeatherByCity(String cityName) async {
    final location=await searchLocation(cityName);
    final weather=await fetchWeather(location.latitude,location.longitude);
    return weather;
}
}