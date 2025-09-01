import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Foto profil besar
            CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage(
                'images/rapii.jpg',
              ), // sama kayak Page1
            ),
            const SizedBox(height: 20),

            const Text(
              "Raffi Gusti Putra",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            // About
            _buildCard(
              title: "About",
              content:
                  "Saya Raffi Gusti Putra, seorang siswa SMK Wikrama Bogor jurusan Pengembangan Perangkat Lunak dan Gim. Saat ini saya aktif mempelajari pemrograman web, mobile, dan pengembangan game.",
              color: Colors.amber[200]!,
              isCentered: false,
            ),

            const SizedBox(height: 16),

            // History
            _buildCard(
              title: "History",
              content:
                  "• Magang di Median Talenta Raya sebagai Frontend Developer (Nuxt.js).\n"
                  "• Pernah membuat project Klinik K24 Bogor berbasis Django.\n"
                  "• Mengerjakan project Arduino dengan sensor PIR, LDR, LED, dan LCD I2C.",
              isCentered: false,
            ),

            const SizedBox(height: 16),

            /// Skill
            SizedBox(
              width: double.infinity, // biar full sama kaya History
              child: _buildSkillCard(
                title: "Skill",
                content:
                    "• HTML\n• CSS\n• JavaScript\n• Vue.js\n• Nuxt.js\n• Flutter\n• Django\n• Python\n• Arduino",
              ),
            ),

            const SizedBox(height: 16),

            // Contact
            SizedBox(
              width: double.infinity, // biar full juga
              child: _buildCard(
                title: "Contact",
                content:
                    "📧 raffigustiputra@gmail.com\n📱 +62 896-3939-1046\n📍 Bogor, Indonesia",
              ),
            ),
          ],
        ),
      ),
    );
  }

// Card biasa (History, Contact, dsb.)
Widget _buildCard({
  required String title,
  required String content,
  bool isCentered = true,
  Color? color,
}) {
  return Card(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12), // <-- radius biar ga kotak
    ),
    color: color ?? Colors.white,
    elevation: 4,
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment:
            isCentered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: isCentered ? TextAlign.center : TextAlign.start,
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(fontSize: 16),
            textAlign: isCentered ? TextAlign.center : TextAlign.start,
          ),
        ],
      ),
    ),
  );
}

Widget _buildSkillCard({
  required String title,
  required String content,
}) {
  return Card(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    elevation: 4,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header (kuning amber)
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.amber[200]!,  // <- warna header Skill
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        // Isi putih
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12),
            ),
          ),
          child: Text(
            content,
            style: const TextStyle(fontSize: 16, color: Colors.black),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    ),
  );
}
}