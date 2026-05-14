import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Widget featureTile(
      IconData icon,
      String title,
      String subtitle,
      Color color,
      ) {
    return Container(
      margin:
      const EdgeInsets.only(
        bottom: 14,
      ),
      padding:
      const EdgeInsets.all(
        16,
      ),
      decoration:
      BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
          20,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withValues(
              alpha: 0.04,
            ),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor:
            color.withValues(
              alpha: 0.14,
            ),
            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(
            width: 14,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                Text(
                  title,
                  style:
                  const TextStyle(
                    fontSize: 16,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 4,
                ),

                Text(
                  subtitle,
                  style:
                  TextStyle(
                    color: Colors
                        .grey
                        .shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(
      BuildContext context,
      ) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFEFF8EF),

      appBar: AppBar(
        backgroundColor:
        Colors.green,
        centerTitle: true,
        title: const Text(
          "About Fix My City",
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
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [
            // ================= HERO =================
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
                    radius: 42,
                    backgroundColor:
                    Colors.white,
                    child: ClipOval(
                      child:
                      Image.asset(
                        'assets/images/logo.png',
                        width:
                        70,
                        height:
                        70,
                        fit: BoxFit
                            .cover,
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 14,
                  ),

                  const Text(
                    "Fix My City 🌿",
                    style:
                    TextStyle(
                      color:
                      Colors.white,
                      fontSize: 26,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  const Text(
                    "A smart civic engagement platform helping citizens report city issues, protect nature, and improve communities.",
                    textAlign:
                    TextAlign.center,
                    style:
                    TextStyle(
                      color:
                      Colors.white70,
                      height:
                      1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 24,
            ),

            const Text(
              "Our Mission",
              style: TextStyle(
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
                color:
                Colors.green,
              ),
            ),

            const SizedBox(
              height: 14,
            ),

            featureTile(
              Icons.report,
              "Report Problems",
              "Citizens can report road damage, water leaks, trash, and environmental issues quickly.",
              Colors.orange,
            ),

            featureTile(
              Icons.eco,
              "Protect Nature",
              "Encourages greener communities through tree care and environmental awareness.",
              Colors.green,
            ),

            featureTile(
              Icons.card_giftcard,
              "Earn Rewards",
              "Users gain eco points and gifts for helping improve their city.",
              Colors.purple,
            ),

            const Spacer(),

            // ================= FOOTER =================
            Center(
              child: Column(
                children: [
                  const Text(
                    "Together, we build a cleaner city 🏙",
                    style: TextStyle(
                      fontWeight:
                      FontWeight.bold,
                      color:
                      Colors.green,
                    ),
                  ),

                  const SizedBox(
                    height: 6,
                  ),

                  Text(
                    "Version 1.0",
                    style:
                    TextStyle(
                      color: Colors
                          .grey
                          .shade600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}