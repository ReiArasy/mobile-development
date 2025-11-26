import 'package:flutter/material.dart';
import 'camera.dart'; // pastikan nama file benar dan ada di lib/

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget { 
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Camera & Gallery Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Camera(), // ⬅ langsung buka halaman Camera
    );
  }
}
