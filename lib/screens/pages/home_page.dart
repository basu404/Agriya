import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:sihproject/screens/pages/camera_page.dart';
import 'package:sihproject/screens/pages/community_page.dart';
import 'package:sihproject/screens/pages/transportation_page.dart';
import 'dart:convert';
import 'dart:async';

// Add the missing pages
import 'package:sihproject/screens/pages/insurance_page.dart';
import 'package:sihproject/screens/pages/fertilizers_pesticides_page.dart';
import 'package:sihproject/screens/pages/profit_calculation_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Map<String, dynamic>? _currentWeather;
  List<Map<String, dynamic>> _forecast = [];
  bool _isLoading = true;

  final String apiKey = '58d02f36a846e0031754f40e558f68a1'; // Your API key
  final String city = 'Chennai'; // Desired city
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePageContent(), // Home page content (new separate widget)
    const CameraPage(), // Camera page
    const CommunityPage(), // Community page
  ];

  void onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchWeatherForecast();
    // Refresh the weather every 10 minutes
    Timer.periodic(const Duration(minutes: 10), (timer) {
      _fetchWeatherForecast();
    });
  }

  Future<void> _fetchWeatherForecast() async {
    final String apiUrl =
        'https://api.openweathermap.org/data/2.5/forecast?q=$city&units=metric&appid=$apiKey';

    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        List<Map<String, dynamic>> forecastData = [];

        // Get current date and time
        DateTime now = DateTime.now();
        String todayDate = now.toIso8601String().split('T')[0];

        // Filter the forecast for today and the closest to the current time
        List<dynamic> list = data['list'];

        Map<String, dynamic>? closestForecast;
        Duration closestTimeDiff =
            const Duration(hours: 24); // Start with large time difference

        for (var item in list) {
          String forecastDateTime = item['dt_txt'];
          String date = forecastDateTime.split(' ')[0]; // Extract date
          String time = forecastDateTime.split(' ')[1]; // Extract time

          if (date == todayDate) {
            DateTime forecastTime = DateTime.parse(forecastDateTime);
            Duration timeDiff = forecastTime.difference(now).abs();

            // Find the forecast closest to the current time
            if (timeDiff < closestTimeDiff) {
              closestTimeDiff = timeDiff;
              closestForecast = {
                'date': forecastDateTime,
                'temp': item['main']['temp'].toString(),
                'humidity': item['main']['humidity'].toString(),
                'windSpeed': item['wind']['speed'].toString(),
                'precipitation': item['pop'].toString(),
                'icon': item['weather'][0]['icon'],
              };
            }
          }

          // Gather one forecast per day for the upcoming days (12:00 time is midday)
          if (time == '12:00:00') {
            forecastData.add({
              'date': item['dt_txt'],
              'temp': item['main']['temp'].toString(),
              'humidity': item['main']['humidity'].toString(),
              'windSpeed': item['wind']['speed'].toString(),
              'precipitation': item['pop'].toString(),
              'icon': item['weather'][0]['icon'],
            });
          }
        }

        setState(() {
          _currentWeather = closestForecast;
          _forecast = forecastData;
          _isLoading = false;
        });
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (error) {
      setState(() {
        _isLoading = false;
      });
      print('Error fetching weather: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shadowColor: const Color.fromARGB(255, 177, 177, 84),
        title: const Text("AIGRIYA"),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: onTabTapped,
        currentIndex: _currentIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera),
            label: 'Camera',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Community',
          ),
        ],
      ),
    );
  }
}

// Separate HomePageContent widget to handle the home screen content
class HomePageContent extends StatefulWidget {
  const HomePageContent({super.key});

  @override
  _HomePageContentState createState() => _HomePageContentState();
}

class _HomePageContentState extends State<HomePageContent> {
  Map<String, dynamic>? _currentWeather;
  List<Map<String, dynamic>> _forecast = [];
  bool _isLoading = true;

  final String apiKey = '58d02f36a846e0031754f40e558f68a1'; // Your API key
  final String city = 'Chennai'; // Desired city

  @override
  void initState() {
    super.initState();
    _fetchWeatherForecast();
    // Refresh the weather every 10 minutes
    Timer.periodic(const Duration(minutes: 10), (timer) {
      _fetchWeatherForecast();
    });
  }

  Future<void> _fetchWeatherForecast() async {
    final String apiUrl =
        'https://api.openweathermap.org/data/2.5/forecast?q=$city&units=metric&appid=$apiKey';

    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        List<Map<String, dynamic>> forecastData = [];

        // Get current date and time
        DateTime now = DateTime.now();
        String todayDate = now.toIso8601String().split('T')[0];

        // Filter the forecast for today and the closest to the current time
        List<dynamic> list = data['list'];

        Map<String, dynamic>? closestForecast;
        Duration closestTimeDiff =
            const Duration(hours: 24); // Start with large time difference

        for (var item in list) {
          String forecastDateTime = item['dt_txt'];
          String date = forecastDateTime.split(' ')[0]; // Extract date
          String time = forecastDateTime.split(' ')[1]; // Extract time

          if (date == todayDate) {
            DateTime forecastTime = DateTime.parse(forecastDateTime);
            Duration timeDiff = forecastTime.difference(now).abs();

            // Find the forecast closest to the current time
            if (timeDiff < closestTimeDiff) {
              closestTimeDiff = timeDiff;
              closestForecast = {
                'date': forecastDateTime,
                'temp': item['main']['temp'].toString(),
                'humidity': item['main']['humidity'].toString(),
                'windSpeed': item['wind']['speed'].toString(),
                'precipitation': item['pop'].toString(),
                'icon': item['weather'][0]['icon'],
              };
            }
          }

          // Gather one forecast per day for the upcoming days (12:00 time is midday)
          if (time == '12:00:00') {
            forecastData.add({
              'date': item['dt_txt'],
              'temp': item['main']['temp'].toString(),
              'humidity': item['main']['humidity'].toString(),
              'windSpeed': item['wind']['speed'].toString(),
              'precipitation': item['pop'].toString(),
              'icon': item['weather'][0]['icon'],
            });
          }
        }

        setState(() {
          _currentWeather = closestForecast;
          _forecast = forecastData;
          _isLoading = false;
        });
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (error) {
      setState(() {
        _isLoading = false;
      });
      print('Error fetching weather: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 101, 99, 99), // Light background color
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Column(children: [
            if (_isLoading)
              const CircularProgressIndicator()
            else ...[
              // Current Weather Card
              Card(
                color: const Color.fromARGB(255, 255, 249, 127),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 8,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Current Weather in $city',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 16, 16, 16),
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (_currentWeather != null)
                        Column(
                          children: [
                            // Weather Icon (clouds, rain, etc.)
                            Image.network(
                              'https://openweathermap.org/img/wn/${_currentWeather!['icon']}@2x.png',
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${_currentWeather!['temp']}°C',
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 16, 16, 16),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Humidity: ${_currentWeather!['humidity']}%',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 12, 12, 12),
                              ),
                            ),
                            Text(
                              'Wind Speed: ${_currentWeather!['windSpeed']} m/s',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 16, 16, 16),
                              ),
                            ),
                            Text(
                              'Precipitation: ${_currentWeather!['precipitation']}%',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 16, 15, 15),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Forecast for the next 5 days (Scrollable horizontally)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _forecast.map((dailyForecast) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Card(
                        color: const Color.fromARGB(255, 182, 213, 248),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 8,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Text(
                                'Date: ${dailyForecast['date'].split(' ')[0]}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(255, 6, 6, 6),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Image.network(
                                'https://openweathermap.org/img/wn/${dailyForecast['icon']}@2x.png',
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${dailyForecast['temp']}°C',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(255, 5, 5, 5),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Humidity: ${dailyForecast['humidity']}%',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color.fromARGB(255, 11, 11, 11),
                                ),
                              ),
                              Text(
                                'Wind Speed: ${dailyForecast['windSpeed']} m/s',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color.fromARGB(255, 9, 9, 9),
                                ),
                              ),
                              Text(
                                'Precipitation: ${dailyForecast['precipitation']}%',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color.fromARGB(255, 11, 11, 11),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),
              // Option Cards
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  buildOptionCard(
                    'Insurance',
                    Icons.security,
                    const Color.fromARGB(255, 199, 243, 188),
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const InsurancePage(),
                      ),
                    ),
                  ),
                  buildOptionCard(
                    'Fertilizers',
                    Icons.local_florist,
                    const Color.fromARGB(248, 249, 247, 137),
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FertilizersPesticidesPage(),
                      ),
                    ),
                  ),
                  buildOptionCard(
                    'Transportation',
                    Icons.directions_bus,
                    const Color.fromARGB(255, 194, 245, 243),
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TransportationPage(),
                      ),
                    ),
                  ),
                  buildOptionCard(
                    'Profit Calculation',
                    Icons.attach_money,
                    const Color.fromARGB(255, 218, 202, 240),
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfitCalculationPage(),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ]),
        ],
      ),
    );
  }

  Widget buildOptionCard(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 8,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 40,
                color: const Color.fromARGB(255, 8, 7, 7),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 18, 18, 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
