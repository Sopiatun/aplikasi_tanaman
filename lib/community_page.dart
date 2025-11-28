import 'package:flutter/material.dart';
import 'detail_posting_page.dart';
import 'create_post_page.dart';

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xff1e9f6e),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Komunitas",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Terhubung dengan pecinta tanaman 🌿",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_none, color: Colors.white),
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),

            // ================= BUTTON POST =====================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CreatePostPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff1e9f6e),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Bagikan Tanamanmu 💚",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ================== POST 1 ==================
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPostingPage(
                      name: "Jane Si Hijau",
                      time: "1 hari lalu",
                      content:
                          "Kebun sukulen saya berkembang pesat! Ini bayi-bayi saya 🌵💚",
                      likes: 201,
                      comments: 34,
                      image:
                          "https://cdn-icons-png.flaticon.com/512/4151/4151450.png",
                    ),
                  ),
                );
              },
              child: const PostCard(
                name: "Jane Si Hijau",
                time: "1 hari lalu",
                content:
                    "Kebun sukulen saya berkembang pesat! Ini bayi-bayi saya 🌵💚",
                likes: 201,
                comments: 34,
                image:
                    "https://cdn-icons-png.flaticon.com/512/4151/4151450.png",
              ),
            ),

            // ================== POST 2 ==================
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPostingPage(
                      name: "Ayah Tanaman",
                      time: "5 jam lalu",
                      content:
                          "Tips menyiram lidah mertua: Lebih sedikit lebih baik! Biarkan tanah benar-benar kering sebelum disiram lagi.",
                      likes: 89,
                      comments: 15,
                      image:
                          "https://cdn-icons-png.flaticon.com/512/4151/4151456.png",
                    ),
                  ),
                );
              },
              child: const PostCard(
                name: "Ayah Tanaman",
                time: "5 jam lalu",
                content:
                    "Tips menyiram lidah mertua: Lebih sedikit lebih baik! Biarkan tanah benar-benar kering sebelum disiram lagi.",
                likes: 89,
                comments: 15,
                image:
                    "https://cdn-icons-png.flaticon.com/512/4151/4151456.png",
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// =============== POST CARD WIDGET ===========================
// ============================================================

class PostCard extends StatelessWidget {
  final String name;
  final String time;
  final String content;
  final int likes;
  final int comments;
  final String image;

  const PostCard({
    super.key,
    required this.name,
    required this.time,
    required this.content,
    required this.likes,
    required this.comments,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: Colors.green,
                child: Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    time,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              )
            ],
          ),

          const SizedBox(height: 10),
          Text(content),
          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              color: const Color(0xffe5f6e9),
              padding: const EdgeInsets.all(20),
              child: Image.network(image, height: 120),
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Icon(Icons.favorite, size: 20, color: Colors.red.shade400),
              const SizedBox(width: 4),
              Text(likes.toString()),

              const SizedBox(width: 16),

              const Icon(Icons.comment, size: 20, color: Colors.grey),
              const SizedBox(width: 4),
              Text(comments.toString()),

              const Spacer(),
              const Icon(Icons.share, size: 20, color: Colors.grey),
            ],
          )
        ],
      ),
    );
  }
}
