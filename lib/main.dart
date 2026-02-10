import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'おみくじアプリ',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const OmikujiPage(),
    );
  }
}

class OmikujiPage extends StatefulWidget {
  const OmikujiPage({super.key});

  @override
  State<OmikujiPage> createState() => _OmikujiPageState();
}

class _OmikujiPageState extends State<OmikujiPage> {
  String _currentFortune = '';
  IconData _currentIcon = Icons.help_outline;
  Color _currentColor = Colors.grey;

  final List<Map<String, dynamic>> _fortunes = [
    {
      'name': '大吉',
      'icon': Icons.sentiment_very_satisfied,
      'color': Colors.red,
    },
    {
      'name': '中吉',
      'icon': Icons.sentiment_satisfied,
      'color': Colors.orange,
    },
    {
      'name': '小吉',
      'icon': Icons.sentiment_satisfied_alt,
      'color': Colors.amber,
    },
    {
      'name': '吉',
      'icon': Icons.sentiment_neutral,
      'color': Colors.green,
    },
    {
      'name': '末吉',
      'icon': Icons.sentiment_dissatisfied,
      'color': Colors.blue,
    },
    {
      'name': '凶',
      'icon': Icons.sentiment_very_dissatisfied,
      'color': Colors.purple,
    },
  ];

  void _drawFortune() {
    final random = DateTime.now().millisecond % _fortunes.length;
    final fortune = _fortunes[random];
    
    setState(() {
      _currentFortune = fortune['name'];
      _currentIcon = fortune['icon'];
      _currentColor = fortune['color'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text('おみくじアプリ'),
        backgroundColor: Colors.blue[100],
        foregroundColor: Colors.blue[900],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '今日のアドバイス',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 40),
              if (_currentFortune.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Icon(
                        _currentIcon,
                        size: 80,
                        color: _currentColor,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _currentFortune,
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: _currentColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ] else ...[
                Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.help_outline,
                        size: 80,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'おみくじを引いてみましょう',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
              ElevatedButton(
                onPressed: _drawFortune,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32.0,
                    vertical: 16.0,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  elevation: 4,
                ),
                child: const Text(
                  'おみくじを引く',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
