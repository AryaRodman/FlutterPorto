import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBEFE6), // warna background soft
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Foto profil
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/images/fotoprofil.jpg"),
            ),
            const SizedBox(height: 12),

            // Nama
            const Text(
              "Arya Rodman Karale",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Card About
            _buildCard(
              title: "About",
              text:
                  "Hi, I’m Arya Rodman Karale, a UI/UX Designer and Frontend Developer. I love crafting user-friendly interfaces and building digital experiences that combine design with technology.",
              color: Colors.amber.shade200,
            ),

            const SizedBox(height: 12),

            // Card History
           _buildCard(
              title: "History",
              text:
                  "• 2023: Awal belajar UI/UX dan Frontend Development.\n\n"
                  "• 2024: Magang di bidang software development.\n\n"
                  "• 2025: Explore project bebas & pengembangan skill mandiri.",
              color: Colors.white,
            ),


            const SizedBox(height: 12),

            // Card Skill
           _buildCard(
              title: "Skills",
              text:
                  "• UI/UX Design\n"
                  "• Frontend Development (Laravel, Flutter)\n"
                  "• Graphic Design\n"
                  "• Problem Solving & Collaboration",
              color: Colors.white,
            ),

          ],
        ),
      ),
    );
  }

  // Fungsi reusable untuk Card
  static Widget _buildCard({
    required String title,
    required String text,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
