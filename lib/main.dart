import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Main App
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Secondary Numbers UI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF161B1D),
      ),
      home: const SecondaryNumbersScreen(),
    );
  }
}

// Screen
class SecondaryNumbersScreen extends StatelessWidget {
  const SecondaryNumbersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 20),

              const Text(
                'Rayhan khan',
                style: TextStyle(
                  color: Color(0xFF9EAAAF),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const PhoneNumberCard(
                phoneNumber: '01743353969',
                label: 'Rayhan khan',
                status: 'Added just now',
              ),

              const SizedBox(height: 16),

              const PhoneNumberCard(
                phoneNumber: '22-CSE-002',
                label: 'Roll Number',
                status: 'Verified',
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class PhoneNumberCard extends StatelessWidget {
  final String phoneNumber;
  final String label;
  final String status;

  const PhoneNumberCard({
    super.key,
    required this.phoneNumber,
    required this.label,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2629),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: <Widget>[
          const Icon(Icons.phone, color: Colors.white),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(phoneNumber,
                  style: const TextStyle(color: Colors.white)),
              Text(label,
                  style: const TextStyle(color: Colors.grey)),
              Text(status,
                  style: const TextStyle(color: Colors.green)),
            ],
          ),
        ],
      ),
    );
  }
}