import 'package:flutter/material.dart';
import '../views/register_form_page.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Register Form Demo',
      debugShowCheckedModeBanner: false,
      home: RegisterFormPage(),
    );
  }
}
