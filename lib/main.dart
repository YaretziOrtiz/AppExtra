import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const TeamCoachApp());
}

class TeamCoachApp extends StatelessWidget {
  const TeamCoachApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TeamCoach',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}
