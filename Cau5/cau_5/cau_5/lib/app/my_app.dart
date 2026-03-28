import 'package:flutter/material.dart';
import '../views/upload_form_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Upload Hồ Sơ',
      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
      home: const UploadFormPage(),
    );
  }
}
