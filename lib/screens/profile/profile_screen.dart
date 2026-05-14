import 'package:flutter/material.dart';
import '../../models/app_data.dart';
import '../about/about_screen.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String rewardLevel;

    if (ecoPoints >= 300) {
      rewardLevel =
      "Gold Eco Hero 🏆";
    } else if (ecoPoints >= 150) {
      rewardLevel =
      "Silver Green Star 🌟";
    } else if (ecoPoints >= 50) {
      rewardLevel =
      "Bronze Nature Helper 🌱";
    } else {
      rewardLevel =
      "New Green Citizen 🍃";
    }

    return Scaffold(
      backgroundColor:
      const Color(0xFFEFF8EF),

      appBar: AppBar(
        backgroundColor:
        Colors.green,
        centerTitle: true,
        title: const Text(
          "My Profile",
          style: TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(
          20,
        ),
        child: Column(
          children: [
            // ================= PROFILE CARD =================
            Container(
              width:
              double.infinity,
              padding:
              const EdgeInsets.all(
                24,
              ),
              decoration:
              BoxDecoration(
                gradient:
                const LinearGradient(
                  colors: [
                    Color(
                      0xFF2E7D32,
                    ),
                    Color(
                      0xFF66BB6A,
                    ),
                  ],
                ),
                borderRadius:
                BorderRadius.circular(
                  28,
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor:
                    Colors.white,
                    child: const Icon(
                      Icons.person,
                      size: 55,
                      color:
                      Colors.green,
                    ),
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  Text(
                    userName,
                    style:
                    const TextStyle(
                      color:
                      Colors.white,
                      fontSize: 24,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 6,
                  ),

                  Text(
                    userEmail,
                    style:
                    const TextStyle(
                      color:
                      Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 24,
            ),

            // ================= POINTS =================
            Container(
              width:
              double.infinity,
              padding:
              const EdgeInsets.all(
                20,
              ),
              decoration:
              BoxDecoration(
                color:
                Colors.white,
                borderRadius:
                BorderRadius.circular(
                  24,
                ),
              ),
              child: Column(
                children: [
                  const Text(
                    "Eco Reward Points 🎁",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight:
                      FontWeight.bold,
                      color:
                      Colors.green,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  Text(
                    "$ecoPoints Points",
                    style:
                    const TextStyle(
                      fontSize: 34,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  LinearProgressIndicator(

                    value: (ecoPoints / 300).clamp(
                    0.0,
                    1.0,
                  ),

                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  Text(
                    rewardLevel,
                    style:
                    const TextStyle(
                      fontSize: 18,
                      fontWeight:
                      FontWeight.bold,
                      color:
                      Colors.orange,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 24,
            ),

            // ================= GIFT =================
            Container(
              width:
              double.infinity,
              padding:
              const EdgeInsets.all(
                18,
              ),
              decoration:
              BoxDecoration(
                color:
                Colors.green
                    .shade100,
                borderRadius:
                BorderRadius.circular(
                  24,
                ),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.card_giftcard,
                    color:
                    Colors.green,
                    size: 38,
                  ),
                  SizedBox(
                    width: 14,
                  ),
                  Expanded(
                    child: Text(
                      "Submit more reports to unlock eco gifts and community rewards 🌍",
                      style:
                      TextStyle(
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),
// ================= ABOUT APP =================
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.green,
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                      18,
                    ),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                      const AboutScreen(),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.info,
                  color: Colors.white,
                ),
                label: const Text(
                  "About App",
                  style: TextStyle(
                    color:
                    Colors.white,
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(
              height: 14,
            ),
            // ================= LOGOUT =================
            SizedBox(
              width:
              double.infinity,
              height: 55,
              child:
              ElevatedButton.icon(
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.red,
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                      18,
                    ),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(
                    context,
                  );
                },
                icon: const Icon(
                  Icons.logout,
                  color:
                  Colors.white,
                ),
                label: const Text(
                  "Logout",
                  style: TextStyle(
                    color:
                    Colors.white,
                    fontSize: 18,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}