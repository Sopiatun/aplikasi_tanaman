import 'package:flutter/material.dart';
import 'challenge_detail_page.dart';

class ChallengePage extends StatelessWidget {
  const ChallengePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: const Color(0xff1e9f6e),
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Tantangan",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Selesaikan tantangan 🎯",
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
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildStreakCard(),
            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Tantangan Aktif",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            // ========== LIST KARTU ==========
            ChallengeCard(
              title: "Tantangan Hijau 30 Hari",
              description: "Sirami tanaman secara konsisten selama 30 hari",
              progress: 15,
              total: 30,
              participants: 1240,
              badgeColor: Colors.orange,
              icon: Icons.sunny,
            ),

            ChallengeCard(
              title: "Orang Tua Tanaman Pro",
              description: "Tambahkan 5 jenis tanaman berbeda ke koleksimu",
              progress: 3,
              total: 5,
              participants: 855,
              badgeColor: Colors.yellow.shade700,
              icon: Icons.star,
            ),

            ChallengeCard(
              title: "Penolong Komunitas",
              description: "Bagikan 10 tips berguna dengan komunitas",
              progress: 7,
              total: 10,
              participants: 523,
              badgeColor: Colors.green,
              icon: Icons.favorite,
            ),
          ],
        ),
      ),
    );
  }

  // =================== STREAK CARD ===================
  Widget _buildStreakCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xffe7f7ed),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.emoji_events_rounded,
              size: 40, color: Colors.orange),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "15",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff1e9f6e),
                  ),
                ),
                Text(
                  "Hari Beruntun",
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
          ),
          const Icon(Icons.local_florist, color: Colors.green, size: 28),
          const SizedBox(width: 10),
          const Icon(Icons.water_drop, color: Colors.blue, size: 28),
        ],
      ),
    );
  }
}

//
// =========================================================
//                    CHALLENGE CARD CLICKABLE
// =========================================================
//
class ChallengeCard extends StatelessWidget {
  final String title;
  final String description;
  final int progress;
  final int total;
  final int participants;
  final Color badgeColor;
  final IconData icon;

  const ChallengeCard({
    super.key,
    required this.title,
    required this.description,
    required this.progress,
    required this.total,
    required this.participants,
    required this.badgeColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    double ratio = progress / total;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChallengeDetailPage(
              title: title,
              description: description,
              progress: progress,
              total: total,
              participants: participants,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Icon(icon, color: badgeColor, size: 26),
              ],
            ),

            const SizedBox(height: 6),
            Text(
              description,
              style: const TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Progres"),
                Text(
                  "$progress/$total",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 6),

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 8,
                color: const Color(0xff1e9f6e),
                backgroundColor: Colors.grey[300],
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "👤 $participants peserta",
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
