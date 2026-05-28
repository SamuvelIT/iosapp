import 'package:flutter/material.dart';
import 'core/theme/clinical_clarity.dart';
import 'core/widgets/navigation_wrapper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kauvery Care',
      debugShowCheckedModeBanner: false,
      theme: ClinicalClarity.themeData,
      home: const NavigationWrapper(),
    );
  }
}
