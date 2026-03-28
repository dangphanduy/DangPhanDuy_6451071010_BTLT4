import 'package:flutter/material.dart';
import '../views/personal_information_page.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Register Form Demo',
      debugShowCheckedModeBanner: false,
      home: PersonalInformationPage(),
    );
  }
}
