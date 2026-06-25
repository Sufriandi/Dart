import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import '../models/weather_model.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  WeatherData? _weatherData;
  bool _isLoading = false;
  String _errorMessage = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadDefaultLocationWeather();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception(
        'Layanan lokasi perangkat nonaktif. Harap aktifkan GPS Anda.',
      );
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Izin akses lokasi ditolak.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Izin lokasi ditolak permanen, ubah lewat pengaturan perangkat.',
      );
    }

    return await Geolocator.getCurrentPosition();
  }

  // Mengambil cuaca berdasarkan koordinat GPS saat ini
  Future<void> _loadDefaultLocationWeather() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });
    try {
      Position position = await _determinePosition();
      await _fetchWeatherApi(
        position.latitude,
        position.longitude,
        "Lokasi Saat Ini",
      );
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceAll('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  // Mencari cuaca kota menggunakan Open-Meteo Geocoding
  Future<void> _searchCityWeather() async {
    final String city = _searchController.text.trim();
    if (city.isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      // Langkah 1: Merubah nama kota menjadi garis lintang dan bujur
      final geoUrl =
          'https://geocoding-api.open-meteo.com/v1/search?name=$city&count=1&language=id&format=json';
      final geoResponse = await http.get(Uri.parse(geoUrl));
      final geoJson = jsonDecode(geoResponse.body);

      if (geoJson['results'] != null && geoJson['results'].isNotEmpty) {
        final lat = geoJson['results'][0]['latitude'];
        final lon = geoJson['results'][0]['longitude'];
        final cityName =
            geoJson['results'][0]['name']; // Mengambil nama kota terstandarisasi

        // Langkah 2: Mengambil cuaca di lokasi tersebut
        await _fetchWeatherApi(lat, lon, cityName);
      } else {
        setState(() {
          _errorMessage = 'Kota "$city" tidak ditemukan.';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Terjadi gangguan pencarian kota.';
        _isLoading = false;
      });
    }
  }

  // Permintaan data asinkron menuju Open-Meteo Weather API
  Future<void> _fetchWeatherApi(double lat, double lon, String cityName) async {
    try {
      final url =
          'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current=temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        setState(() {
          _weatherData = WeatherData.fromOpenMeteo(
            jsonDecode(response.body) as Map<String, dynamic>,
            cityName,
          );
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage =
              'Gagal memuat data cuaca server (${response.statusCode})';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Terjadi gangguan koneksi jaringan internet.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Evaluasi Cuaca'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location),
            tooltip: 'Gunakan Lokasi Saat Ini',
            onPressed: _loadDefaultLocationWeather,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Cari kota lain...',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => _searchController.clear(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 16,
                    ),
                  ),
                  onPressed: _searchCityWeather,
                  child: const Icon(Icons.search),
                ),
              ],
            ),
            const SizedBox(height: 30),

            if (_isLoading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (_errorMessage.isNotEmpty)
              Expanded(
                child: Center(
                  child: Text(
                    _errorMessage,
                    style: const TextStyle(color: Colors.red, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            else if (_weatherData != null)
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Card(
                        elevation: 6,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _weatherData!.cityName,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 10),

                              // Ikon dirender otomatis dari logika yang kita buat di model
                              Icon(
                                _weatherData!.icon,
                                size: 90,
                                color: Theme.of(context).colorScheme.primary,
                              ),

                              const SizedBox(height: 10),
                              Text(
                                '${_weatherData!.temperature.toStringAsFixed(1)}°C',
                                style: Theme.of(context).textTheme.displayLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                    ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                _weatherData!.description.toUpperCase(),
                                style: Theme.of(context).textTheme.titleLarge
                                    ?.copyWith(
                                      color: Colors.grey[700],
                                      fontWeight: FontWeight.w600,
                                    ),
                                textAlign: TextAlign.center,
                              ),
                              const Divider(height: 40, thickness: 1.5),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Column(
                                    children: [
                                      const Icon(
                                        Icons.water_drop,
                                        color: Colors.blue,
                                        size: 30,
                                      ),
                                      const SizedBox(height: 8),
                                      const Text(
                                        'Kelembapan',
                                        style: TextStyle(fontSize: 14),
                                      ),
                                      Text(
                                        '${_weatherData!.humidity}%',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      const Icon(
                                        Icons.air,
                                        color: Colors.green,
                                        size: 30,
                                      ),
                                      const SizedBox(height: 8),
                                      const Text(
                                        'Kec. Angin',
                                        style: TextStyle(fontSize: 14),
                                      ),
                                      Text(
                                        '${_weatherData!.windSpeed} km/h',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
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
                    ],
                  ),
                ),
              )
            else
              const Expanded(
                child: Center(
                  child: Text(
                    'Masukkan nama kota atau gunakan deteksi lokasi.',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
