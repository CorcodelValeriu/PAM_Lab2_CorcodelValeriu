import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'theme.dart';

void main() => runApp(const ELearnApp());

class ELearnApp extends StatelessWidget {
  const ELearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      colorSchemeSeed: AppTheme.seed,
      useMaterial3: true,
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eLearning',
      theme: AppTheme.build(base),
      home: const HomeScreen(userName: 'Sidra'),
    );
  }
}
