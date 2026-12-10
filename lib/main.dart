import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Surname MobProg',
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'My First Flutter App for Mobile Programming Class So Hard',
                style: TextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                'Jonjuan Untalan Cruz',
                style: TextStyle(fontSize: 22, color: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
