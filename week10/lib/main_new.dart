import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State<WeatherApp> createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {
  bool isDark = false;

  void toggleTheme() {
    setState(() => isDark = !isDark);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF0F7FF),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFF0B1120),
      ),
      home: WeatherPage(isDark: isDark, toggleTheme: toggleTheme),
    );
  }
}

class WeatherPage extends StatefulWidget {
  final bool isDark;
  final VoidCallback toggleTheme;

  const WeatherPage({super.key, required this.isDark, required this.toggleTheme});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final TextEditingController cityController = TextEditingController();

  String cityName = '';
  String temperature = '';
  String weatherDescription = '';
  String weatherMain = '';
  bool isLoading = false;

  final String apiKey = '83e0897916d8a4df591666bf8f6cfd5c';

  Future<void> getWeather() async {
    if (cityController.text.isEmpty) return;

    setState(() => isLoading = true);

    final url = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
      'q': cityController.text,
      'appid': apiKey,
      'units': 'metric',
      'lang': 'kr', // 修改为韩语返回
    });

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          cityName = data['name'];
          temperature = data['main']['temp'].round().toString();
          weatherDescription = data['weather'][0]['description'];
          weatherMain = data['weather'][0]['main'];
          isLoading = false;
        });
      } else {
        _showError("도시를 찾을 수 없습니다"); // 未找到城市
      }
    } catch (e) {
      _showError("네트워크 오류가 발생했습니다"); // 网络错误
    } finally {
      setState(() => isLoading = false);
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('현재 날씨', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: widget.toggleTheme,
            icon: Icon(widget.isDark ? Icons.wb_sunny_rounded : Icons.dark_mode_rounded),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: widget.isDark
                ? [const Color(0xFF1E293B), const Color(0xFF0B1120)]
                : [const Color(0xFFBAE6FD), const Color(0xFFF0F7FF)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSearchField(),
                const SizedBox(height: 30),

                if (isLoading)
                  const Center(child: Padding(padding: EdgeInsets.all(50), child: CircularProgressIndicator()))
                else if (cityName.isNotEmpty)
                  _buildMainWeatherCard()
                else
                  _buildWelcomePlaceholder(),

                const SizedBox(height: 40),

                const Text('인기 도시', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                _buildHorizontalQuickList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: TextField(
          controller: cityController,
          decoration: InputDecoration(
            hintText: '도시 검색 (예: 서울)',
            prefixIcon: const Icon(Icons.search, color: Colors.blueAccent),
            filled: true,
            fillColor: widget.isDark ? Colors.white10 : Colors.white54,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
          ),
          onSubmitted: (_) => getWeather(),
        ),
      ),
    );
  }

  Widget _buildMainWeatherCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: LinearGradient(
          colors: _getWeatherColors(),
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: _getWeatherColors()[0].withOpacity(0.4),
            blurRadius: 25,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        children: [
          Text(cityName, style: const TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text('$temperature°', style: const TextStyle(fontSize: 85, color: Colors.white, fontWeight: FontWeight.w200)),
          Text(weatherDescription, style: const TextStyle(fontSize: 20, color: Colors.white70)),
        ],
      ),
    );
  }

  List<Color> _getWeatherColors() {
    if (weatherMain.contains('Cloud')) return [Colors.blueGrey.shade400, Colors.blueGrey.shade700];
    if (weatherMain.contains('Rain')) return [Colors.indigo.shade400, Colors.indigo.shade800];
    if (weatherMain.contains('Clear')) return [Colors.orange.shade300, Colors.deepOrange.shade600];
    if (weatherMain.contains('Snow')) return [Colors.lightBlue.shade100, Colors.blue.shade300];
    return [Colors.blue.shade400, Colors.lightBlue.shade700];
  }

  Widget _buildHorizontalQuickList() {
    return Row(
      children: [
        Expanded(child: _buildSmallCard('Seoul', '서울', '22°', Icons.wb_cloudy)),
        const SizedBox(width: 10),
        Expanded(child: _buildSmallCard('Tokyo', '도쿄', '25°', Icons.wb_sunny)),
        const SizedBox(width: 10),
        Expanded(child: _buildSmallCard('London', '런던', '15°', Icons.umbrella)),
        const SizedBox(width: 10),
        Expanded(child: _buildSmallCard('New York', '뉴욕', '21°', Icons.cloud)),
        const SizedBox(width: 10),
        Expanded(child: _buildSmallCard('Paris', '파리', '19°', Icons.wb_twilight)),
      ],
    );
  }

  Widget _buildSmallCard(String city, String sub, String temp, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
      decoration: BoxDecoration(
          color: widget.isDark ? Colors.white.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: widget.isDark ? Colors.white10 : Colors.white.withOpacity(0.5)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 24, color: Colors.blueAccent),
          const SizedBox(height: 16),
          Text(
            city,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
          Text(
            sub,
            style: TextStyle(fontSize: 11, color: widget.isDark ? Colors.white54 : Colors.black45),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(
              temp,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomePlaceholder() {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 60),
          Icon(Icons.wb_twilight_rounded, size: 100, color: Colors.blueAccent.withOpacity(0.2)),
          const SizedBox(height: 20),
          Text("도시 이름을 입력하여 날씨를 확인하세요",
              style: TextStyle(color: widget.isDark ? Colors.white38 : Colors.grey, fontSize: 14)),
        ],
      ),
    );
  }
}