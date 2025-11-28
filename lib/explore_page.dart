import 'package:flutter/material.dart';
import 'create_post_page.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f5f2),

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xff1e9f6e),
        elevation: 0,
        title: const Text(
          'Komunitas Tanaman',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // --- Search Box ---
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Cari tanaman...",
                  border: InputBorder.none,
                  icon: Icon(Icons.search, color: Colors.grey),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // --- Button Bagikan Tanaman ---
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CreatePostPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff1e9f6e),
                padding: const EdgeInsets.symmetric(
                    horizontal: 25, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                "Bagikan Tanamanmu 💚",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),

            const SizedBox(height: 20),

            // --- Daftar Postingan ---
            Expanded(
              child: ListView(
                children: [
                  _buildPostCard(
                    username: "Budi",
                    plantName: "Monstera",
                    description: "Monstera baru tumbuh daun baru!",
                    image: "https://i.ibb.co/4f1Lx4C/monstera.jpg",
                  ),
                  _buildPostCard(
                    username: "Siti",
                    plantName: "Aglonema",
                    description: "Warnanya makin cerah!",
                    image: "https://i.ibb.co/6Zq0P0d/aglonema.jpg",
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildPostCard({
    required String username,
    required String plantName,
    required String description,
    required String image,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(username,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 6),
          Text(plantName, style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 8),

          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(image, height: 180, width: double.infinity, fit: BoxFit.cover),
          ),

          const SizedBox(height: 10),
          Text(description, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}
