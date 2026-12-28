import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'weather_service.dart';
import 'weather_model.dart';
import 'package:shimmer/shimmer.dart';
import 'dart:ui';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WeatherHomePage(),
      theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF1976D2),
  ),
   scaffoldBackgroundColor: const Color(0xFFEAF4FB),
),
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key});

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final TextEditingController cityController = TextEditingController();
  final WeatherService weatherService = WeatherService();
  WeatherModel? weatherData;
  String? searchedCity;
  bool isLoading = false;
  List<DailyForecast> forecastData = [];
  List<HourlyForecast> hourlyData = [];
  Color getBackgroundColor() {
  final hour = DateTime.now().hour;

  if (hour >= 5 && hour < 12) {
    return Colors.lightBlue.shade100;
  } else if (hour >= 12 && hour < 17) {
    return Colors.orange.shade100;
  } else if (hour >= 17 && hour < 20) {
    return Colors.deepOrange.shade100;
  } else {
    return Colors.indigo.shade900;
  }
}
Color getForegroundColor() {
  final hour = DateTime.now().hour;

  if (hour >= 5 && hour < 12) {
    return Color(0xFF123B63);
  } else if (hour >= 12 && hour < 17) {
    return Color(0xFF704214);
  } else if (hour >= 17 && hour < 20) {
    return Color(0xFF702D2D);
  } else {
    return Colors.white;
  }
}
String getBackgroundImage() {
  final hour = DateTime.now().hour;

  if (hour >= 5 && hour < 12) {
    return 'assets/images/morning.jpeg';
  } else if (hour >= 12 && hour < 17) {
    return 'assets/images/noon.jpeg';
  } else if (hour >= 17 && hour < 20) {
    return 'assets/images/eve.jpeg';
  } else {
    return 'assets/images/night.jpeg';
  }
}
final Map<int, String> weatherConditions = {
  0: "Clear Sky",
  1: "Mainly Clear",
  2: "Partly Cloudy",
  3: "Overcast",
  45: "Foggy",
  48: "Depositing Rime Fog",
  51: "Light Drizzle",
  61: "Slight Rain",
  63: "Moderate Rain",
  65: "Heavy Rain",
  71: "Snowfall",
  80: "Rain Showers",
  95: "Thunderstorm",
};
String getWeatherDescription() {
  return weatherConditions[weatherData!.weathercode]
      ?? "Unknown Weather";
}
IconData getWeatherIcon() {
  final code = weatherData!.weathercode;

  if (code == 0) {
    return Icons.wb_sunny;
  } else if (code <= 3) {
    return Icons.cloud;
  } else if (code == 45 || code == 48) {
    return Icons.air;
  } else if (code >= 51 && code <= 67) {
    return Icons.grain;
  } else if (code >= 71 && code <= 86) {
    return Icons.ac_unit;
  } else if (code >= 95) {
    return Icons.thunderstorm;
  }

  return Icons.cloud;
}
IconData getHourlyWeatherIcon(int code) {
  if (code == 0) {
    return Icons.wb_sunny;
  } else if (code <= 3) {
    return Icons.cloud;
  } else if (code == 45 || code == 48) {
    return Icons.air;
  } else if (code >= 51 && code <= 67) {
    return Icons.grain;
  } else if (code >= 71 && code <= 86) {
    return Icons.ac_unit;
  } else if (code >= 95) {
    return Icons.thunderstorm;
  }

  return Icons.cloud;
}
  @override
  
  Widget build(BuildContext context) {
    
    return Scaffold(
  extendBodyBehindAppBar: true,

  appBar: AppBar(
  title: const Text("Weather App"),
  backgroundColor: Colors.transparent,
  elevation: 0,
  foregroundColor: Colors.white,
),

  body: Container(
  width: double.infinity,
  height: double.infinity,
  decoration: BoxDecoration(
    image: DecorationImage(
      image: AssetImage(getBackgroundImage()),
      fit: BoxFit.cover,
    ),
  ),

    child: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children:
          [ TextField(
               controller: cityController,
               style: TextStyle(color: getForegroundColor()),
                 decoration:  InputDecoration(
                   hintText: "Enter City Name",
                   hintStyle: TextStyle(
                    color: getForegroundColor()
                   ),
                   border: OutlineInputBorder(),
                   prefixIcon: Icon(Icons.search,color: getForegroundColor(),)
                 ),
             ),
             const SizedBox(height: 20,),
      
              ElevatedButton(
                onPressed: () async {
                  final city = cityController.text.trim();
      
                  setState(() {
                    if (city.isEmpty) {
                    return;
                  }
                    isLoading = true;
                  });
      
                  try {
                    final weather = await weatherService.getWeatherByCity(city);
                    final location=await weatherService.searchLocation(city);
                    final forecast = await weatherService.fetchDailyForecast(
                      location.latitude,
                      location.longitude,);
                    final hourly = await weatherService.fetchHourlyForecast(
                    location.latitude,
                    location.longitude,
                  );
              
                    setState(() {
                      weatherData = weather;
                      searchedCity=city;
                       forecastData = forecast;
                       hourlyData=hourly;
                    });
                    
                  } 
                  catch (e) {
                      debugPrint("Error fetching weather: $e");
                    }
                    finally {
                    setState(() {
                      isLoading = false;
                    });
                  }
                },
                child: const Text("Search Weather"),
              ),
              
                if (isLoading)
                const WeatherShimmer()
                else if (weatherData != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 10,
                          sigmaY: 10,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                searchedCity ?? "",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: getForegroundColor(),
                                ),
                              ),
                              Text(
                                "${weatherData!.temperature} °C",
                                style:  TextStyle(
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: getForegroundColor(),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                      getWeatherDescription(),
                                      style: TextStyle(
                                        fontSize: 23,
                                        fontWeight: FontWeight.w600,
                                        color: getForegroundColor(),
                                      ),
                                    ),
                                  Icon(getWeatherIcon(),
                                  size: 40,
                                  color: getForegroundColor(),)
                                ],
                              ),
                              const SizedBox(height: 10,),
                              Text("Feels like: ${weatherData!.apparentTemperature} °C",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: getForegroundColor()
                              ),
                              ),
                              const SizedBox(height:20),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Column(
                                    children: [
                                      Icon(Icons.water_drop,color: getForegroundColor(),size: 25,),
                                      Text("${weatherData!.humidity}%",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: getForegroundColor()
                                      ),
                                      ),
                                      Text("Humidity",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: getForegroundColor()
                                      ),
                                      ),
                                    ],
                                  ),
                                
                              
                              Column(
                                children: [
                                  Icon(Icons.air,color: getForegroundColor(),size: 25,),
                                  Text("${weatherData!.windspeed} km/h",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: getForegroundColor()
                                  ),
                                  ),
                                  Text("Wind Speed",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: getForegroundColor()
                                  ),
                                  ),
                                ],
                              ),
                              ],
                              ),
                           

                            

                            ],
                          ),
                        ),
                      ),
                    ),
                     const SizedBox(height: 20),
              

              SizedBox(
                height: 160,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: hourlyData.length,
                  itemBuilder: (context, index) {
                    final hourly = hourlyData[index];

                    return Container(
                      width: 100,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            "${hourly.time.hour.toString().padLeft(2, '0')}:00",
                            style: TextStyle(
                              color: getForegroundColor(),
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          Icon(
                            getHourlyWeatherIcon(hourly.weatherCode),
                            size: 30,
                            color: getForegroundColor(),
                          ),

                          Text(
                            "${hourly.temperature.toStringAsFixed(1)}°C",
                            style: TextStyle(
                              color: getForegroundColor(),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ), 
            ]
          )
          
        ),
        
    )
    ),
    );
  }
  @override
void dispose() {
  cityController.dispose();
  super.dispose();
}
}
class WeatherShimmer extends StatelessWidget {
  const WeatherShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(24),
),
child: Column(
  children: [
    Container(
      height: 45,
      width: 150,
      color: Colors.white,
    ),
    const SizedBox(height: 12),

    Container(
      height: 18,
      width: 120,
      color: Colors.white,
    ),
    const SizedBox(height: 25),

    Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Container(
          height: 65,
          width: 100,
          color: Colors.white,
        ),
        Container(
          height: 65,
          width: 100,
          color: Colors.white,
        ),
      ],
    ),
  ],
),
      ),
    );
  }
}