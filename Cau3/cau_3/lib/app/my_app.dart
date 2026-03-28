import 'package:flutter/material.dart';
import '../views/survey_form_page.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Survey Form Demo',
      debugShowCheckedModeBanner: false,
      home: SurveyFormPage(),
    );
  }
}
