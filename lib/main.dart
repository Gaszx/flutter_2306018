import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Root aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Project Bagas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HalamanUtama(),
    );
  }
}

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    // Data
    String nama = "Bagas";
    String angka1 = "pertama";

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Aplikasi Pertamaku',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true, // Rata tengah
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.teal[800],
      ),

      body: Center(
        child: Container(
          padding: const EdgeInsets.all(30.0), // uk dalam
          margin: const EdgeInsets.symmetric(horizontal: 24.0), // uk luar
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24), // Sudut 
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.rocket_launch_rounded, //roroketan
                size: 70,
                color: Colors.teal[400],
              ),
              const SizedBox(height: 24),

              Text(
                "Halo, Selamat Datang!",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal[900],
                ),
              ),
              const SizedBox(height: 12),

              Text(
                "Ini project flutter $nama, yang $angka1.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
