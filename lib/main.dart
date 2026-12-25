import 'package:flutter/material.dart';
import 'weather_service.dart';
import 'weather_model.dart';
import 'package:shimmer/shimmer.dart';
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
  scaffoldBackgroundColor: const Color.fromARGB(255, 221, 238, 250),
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
  Color getBackgroundColor() {
  final hour = DateTime.now().hour;

  if (hour >= 5 && hour < 12) {
    return Colors.lightBlue.shade100;
  } else if (hour >= 12 && hour < 17) {
    return Colors.orange.shade100;
  } else if (hour >= 17 && hour < 19) {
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
  } else if (hour >= 17 && hour < 19) {
    return Color(0xFF702D2D);
  } else {
    return Colors.white;
  }
}

  @override
  
  Widget build(BuildContext context) {
    
    return  Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        backgroundColor: getBackgroundColor(),
        foregroundColor: getForegroundColor(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
    
        child:Column(
          children: [ TextField(
             controller: cityController,
               decoration: const InputDecoration(
                 hintText: "Enter City Name",
                 border: OutlineInputBorder(),
                 prefixIcon: Icon(Icons.search)
               ),
           ),
           const SizedBox(height: 20,),

            ElevatedButton(
              onPressed: () async{
                final city=cityController.text.trim();
                final weather= await weatherService.getWeatherByCity(city);
                setState(() {
                  weatherData=weather;
                });
              },
              child: const Text("Search Weather"),
            ),
            
              
              if (weatherData != null)
                  Card(
                    margin: const EdgeInsets.only(top: 24),
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  
                    child: Container(
                          decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              getBackgroundColor(),
                              getBackgroundColor().withValues(alpha: 0.7),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        
                        child: Column(
                          children: [
                            Text(
                              "${weatherData!.temperature} °C",
                              style:  TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: getForegroundColor(),
                              ),
                            ),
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
          ]
        )
      )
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
        // Our skeleton layout goes here
      ),
    );
  }
}