import 'package:flutter/material.dart';
import 'plant_detail_page.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  String searchQuery = "";

  // List tanaman
  final List<Map<String, String>> plants = [
    {
      "name": "Monstera",
      "type": "Tropis",
      "image": "https://cdn-icons-png.flaticon.com/512/7662/7662656.png"
    },
    {
      "name": "Lidah Mertua",
      "type": "Sukulen",
      "image": "https://cdn-icons-png.flaticon.com/512/7662/7662660.png"
    },
    {
      "name": "Kaktus",
      "type": "Gurun",
      "image": "https://cdn-icons-png.flaticon.com/512/4151/4151450.png"
    },
    {
      "name": "Sirih Gading",
      "type": "Tropis",
      "image": "https://cdn-icons-png.flaticon.com/512/7662/7662658.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Filter tanaman berdasarkan pencarian
    List filteredPlants = plants
        .where((p) => p["name"]!
            .toLowerCase()
            .contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xff1e9f6e),
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Galeri Tanaman",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
            Text("Temukan tanaman baru 🌿",
                style: TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ================= SEARCH BAR ==================
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: const InputDecoration(
                  icon: Icon(Icons.search),
                  border: InputBorder.none,
                  hintText: "Cari tanaman...",
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ================= GRID VIEW ===================
            GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: filteredPlants.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final plant = filteredPlants[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PlantDetailPage(
                          plantName: plant["name"]!,
                          image: plant["image"]!,
                        ),
                      ),
                    );
                  },
                  child: PlantCard(
                    name: plant["name"]!,
                    type: plant["type"]!,
                    image: plant["image"]!,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ====================================================
//                    PLANT CARD
// ====================================================
class PlantCard extends StatelessWidget {
  final String name;
  final String type;
  final String image;

  const PlantCard({
    super.key,
    required this.name,
    required this.type,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Image.network(image, height: 70),
          const SizedBox(height: 10),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(
            type,
            style: const TextStyle(fontSize: 12, color: Colors.green),
          ),
        ],
      ),
    );
  }
}
