import 'package:flutter/material.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  Widget locationCard({
    required String title,
    required String location,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor:
            color.withValues(alpha: 0.12),
            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  location,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            size: 18,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F7),

      appBar: AppBar(
        backgroundColor: Colors.green,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "City Issue Map",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            // SEARCH
            TextField(
              decoration: InputDecoration(
                hintText: "Search location...",
                prefixIcon:
                const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // MAP PLACEHOLDER
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFD8F3DC),
                    Color(0xFFB7E4C7),
                  ],
                ),
                borderRadius:
                BorderRadius.circular(24),
              ),
              child: Stack(
                children: const [
                  Center(
                    child: Icon(
                      Icons.map,
                      size: 120,
                      color: Colors.green,
                    ),
                  ),

                  Positioned(
                    top: 50,
                    left: 70,
                    child: Icon(
                      Icons.location_pin,
                      color: Colors.red,
                      size: 40,
                    ),
                  ),

                  Positioned(
                    bottom: 60,
                    right: 80,
                    child: Icon(
                      Icons.location_pin,
                      color: Colors.orange,
                      size: 40,
                    ),
                  ),

                  Positioned(
                    top: 90,
                    right: 60,
                    child: Icon(
                      Icons.location_pin,
                      color: Colors.blue,
                      size: 40,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Nearby Issues",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            locationCard(
              title: "Garbage Overflow",
              location: "Street 12, Green Park",
              color: Colors.green,
              icon: Icons.delete,
            ),

            locationCard(
              title: "Broken Road",
              location: "Main Street",
              color: Colors.purple,
              icon: Icons.add_road,
            ),

            locationCard(
              title: "Water Leakage",
              location: "Sector 5",
              color: Colors.blue,
              icon: Icons.water_drop,
            ),
          ],
        ),
      ),
    );
  }
}