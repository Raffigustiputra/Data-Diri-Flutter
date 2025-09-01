import 'package:flutter/material.dart';
import 'Page2.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9efe7),
      body: Stack(
        children: [
          // Background dekorasi lingkaran
          Positioned(
            top: -40,
            right: -40,
            child: CircleAvatar(radius: 60, backgroundColor: Colors.grey[400]),
          ),
          Positioned(
            top: 80,
            left: -20,
            child: const CircleAvatar(
              radius: 30,
              backgroundColor: Color(0xffffd966),
            ),
          ),
          Positioned(
            bottom: 80,
            left: -40,
            child: const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xffff9966),
            ),
          ),

          // Konten utama
          Center(
            child: Card(
              color: const Color(0xffffd966),
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Foto profil
                    const CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage("images/rapii.jpg"),
                    ),
                    const SizedBox(height: 12),

                    // Nama
                    const Text(
                      "Raffi Gusti Putra",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // Status
                    const Text(
                      "Vocational High School Student at SMK Wikrama Bogor",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14),
                    ),

                    const SizedBox(height: 10),

                    // Tombol See More
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Page2(),
                          ),
                        );
                      },
                      child: const Text(
                        "See More",
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
