import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Match Game',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const GamePage(),
    );
  }
}git init

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  static const List<String> images = [
    'assets/images/img1.png',
    'assets/images/img2.png',
    'assets/images/img3.png',
    'assets/images/img4.png',
    'assets/images/img5.png',
    'assets/images/img6.png',
    'assets/images/img7.png',
    'assets/images/img8.png',
  ];

  final Random _random = Random();
  int? _first;
  int? _second;

  bool get _won => _first != null && _second != null && _first == _second;

  void _pickFirst() => setState(() => _first = _random.nextInt(images.length));
  void _pickSecond() => setState(() => _second = _random.nextInt(images.length));
  void _reset() => setState(() {
    _first = null;
    _second = null;
  });

  Widget _imageBox(int? index) {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: index == null
          ? const Center(child: Icon(Icons.help_outline, size: 48, color: Colors.grey))
          : ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(
          images[index],
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) =>
              Center(child: Text('صورة ${index + 1}\nمش موجودة')),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Match Game'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(children: [
                  _imageBox(_first),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: _pickFirst, child: const Text('Button 1')),
                ]),
                Column(children: [
                  _imageBox(_second),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: _pickSecond, child: const Text('Button 2')),
                ]),
              ],
            ),
            const SizedBox(height: 40),
            if (_won) ...[
              const Text(
                '🎉 مبروك! فزت 🎉',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green),
              ),
              const SizedBox(height: 16),
              OutlinedButton(onPressed: _reset, child: const Text('العب تاني')),
            ],
          ],
        ),
      ),
    );
  }
}
