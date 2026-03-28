import 'package:flutter/material.dart';
import '../views/schedule_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Đặt Lịch Hẹn',
      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
      home: const SchedulePage(),
    );
  }
}
