import 'package:flutter/material.dart';

class ChallengeDetailPage extends StatelessWidget {
  final String title;
  final String description;
  final int progress;
  final int total;
  final int participants;

  const ChallengeDetailPage({
    super.key,
    required this.title,
    required this.description,
    required this.progress,
    required this.total,
    required this.participants,
  });

  @override
  Widget build(BuildContext context) {
    double ratio = progress / total;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xff1e9f6e),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Tantangan",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 15),

            // TROPHY ICON
            const Icon(Icons.emoji_events_rounded,
                size: 60, color: Colors.orange),

            const SizedBox(height: 10),

            // TITLE
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            // DESCRIPTION
            Text(
              description,
              style: const TextStyle(fontSize: 14, color: Colors.black54),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 25),

            // PROGRESS CARD
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xfffff4f7),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Progress label
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Progres"),
                      Text("$progress/$total",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold)),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Progress bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: ratio,
                      minHeight: 10,
                      backgroundColor: Colors.grey[300],
                      color: Colors.pinkAccent,
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Badge earned
                  Center(
                    child: Column(
                      children: const [
                        Icon(Icons.star, color: Colors.amber, size: 40),
                        SizedBox(height: 5),
                        Text("Lencana Pro",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // PARTICIPANTS BANNER
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xffe8f1ff),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.groups, color: Colors.blue),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "$participants peserta\nBergabunglah dengan komunitas!",
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // RECENT ACTIVITY TITLE
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Aktivitas Terkini",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 15),

            // LIST EXAMPLE OF USERS
            _activityItem("Pengguna 1", "Menyelesaikan hari ke-3"),
            _activityItem("Pengguna 2", "Menyelesaikan hari ke-2"),
            _activityItem("Pengguna 3", "Menyelesaikan hari ke-1"),
          ],
        ),
      ),
    );
  }

  Widget _activityItem(String name, String info) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xfff8f8f8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.person, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Text("$name\n$info",
                style: const TextStyle(fontSize: 14)),
          ),
          const Icon(Icons.check_circle, color: Colors.green),
        ],
      ),
    );
  }
}
