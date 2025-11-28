import 'package:flutter/material.dart';

class PlantDetailPage extends StatelessWidget {
  final String plantName;
  final String image;
  final int lastWaterDays; // berapa hari lalu disiram
  final int scheduleDays;  // jadwal misal setiap 7 hari

  const PlantDetailPage({
    super.key,
    required this.plantName,
    required this.image,
    this.lastWaterDays = 0,
    this.scheduleDays = 7,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xff1e9f6e),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          plantName,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // FOTO TANAMAN
            Image.asset(
              image,
              height: 180,
            ),
            const SizedBox(height: 20),

            // STATUS DISIRAM
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.15),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 8),
                  Text(
                    "Sudah Disiram",
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ======= CARD JADWAL =======
            _buildInfoCard(
              title: "Jadwal Penyiraman",
              icon: Icons.calendar_today,
              value: "Setiap $scheduleDays hari",
              bg: Colors.green.shade50,
            ),

            const SizedBox(height: 12),

            // ======= CARD TERAKHIR DISIRAM =======
            _buildInfoCard(
              title: "Terakhir Disiram",
              icon: Icons.history,
              value: "14/10/2025",
              bg: Colors.blue.shade50,
            ),

            const SizedBox(height: 12),

            // ======= CARD PENYIRAMAN BERIKUTNYA =======
            _buildInfoCard(
              title: "Penyiraman Berikutnya",
              icon: Icons.water_drop,
              value: "Dalam 1 hari",
              valueColor: Colors.red,
              bg: Colors.purple.shade50,
            ),
          ],
        ),
      ),
    );
  }

  // CARD TEMPLATE
  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required String value,
    Color? bg,
    Color? valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg ?? Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.black54),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.black87),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: valueColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
