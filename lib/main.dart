import 'package:flutter/material.dart';
import 'package:googlemapsgeolocatorassignment/real_time_location_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RealTimeLocationScreen(),
    );
  }
}