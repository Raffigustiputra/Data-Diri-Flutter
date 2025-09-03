import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); // ambil tema global dari main.dart

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.primary,
        title: Text(
          "My Profile",
          style: TextStyle(color: theme.colorScheme.onPrimary),
        ),
        iconTheme: IconThemeData(color: theme.colorScheme.onPrimary),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Foto profil besar
            const CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage("images/rapii.jpg"),
            ),
            const SizedBox(height: 20),

            Text(
              "Raffi Gusti Putra",
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // About
            _buildCard(
              context,
              title: "About",
              content:
                  "I am Raffi Gusti Putra, a student at SMK Wikrama Bogor majoring in Software and Game Development. I am currently actively studying web programming, mobile programming, and game development.",
            ),

            const SizedBox(height: 16),

            // History
            _buildCard(
              context,
              title: "History",
              content:
                  "• Interned at Median Talenta Raya as a Frontend Developer (Nuxt.js).\n"
                  "• Created a Django-based project for the K24 Bogor Clinic.\n"
                  "• Worked on an Arduino project with PIR, LDR, LED, and I2C LCD sensors.",
            ),

            const SizedBox(height: 16),

            // Skill
            _buildSkillCard(
              context,
              title: "Skill",
              content:
                  "• HTML\n• CSS\n• JavaScript\n• Vue.js\n• Nuxt.js\n• Flutter\n• Django\n• Python\n• Arduino",
            ),

            const SizedBox(height: 16),

            // Contact
            _buildSkillCard(
              context,
              title: "Contact",
              content:
                  "📧 raffigustiputra@gmail.com\n📱 +62 896-3939-1046\n📍 Bogor, Indonesia",
            ),
          ],
        ),
      ),
    );
  }

  // Card biasa (About, History, Contact)
  Widget _buildCard(
    BuildContext context, {
    required String title,
    required String content,
  }) {
    final theme = Theme.of(context);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: theme.cardColor,
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(content, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }

  // Card khusus Skill dengan header warna accent
  Widget _buildSkillCard(
    BuildContext context, {
    required String title,
    required String content,
  }) {
    final theme = Theme.of(context);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.15),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          // Isi
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Text(
              content,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
