import 'package:flutter/material.dart';
import '../report_issue/report_issue_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget categoryCard(
      BuildContext context,
      String title,
      IconData icon,
      Color color,
      ) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  ReportIssueScreen(
                    initialCategory:
                    title,
                  ),
            ),
          );
        },
        child: Container(
          margin:
          const EdgeInsets.all(
            6,
          ),
          padding:
          const EdgeInsets.symmetric(
            vertical: 18,
          ),
          decoration:
          BoxDecoration(
            color: Colors.white,
            borderRadius:
            BorderRadius.circular(
              18,
            ),
          ),
          child: Column(
            mainAxisAlignment:
            MainAxisAlignment
                .center,
            children: [
              Icon(
                icon,
                color: color,
                size: 32,
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                title,
                style:
                const TextStyle(
                  fontWeight:
                  FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget reportTile(
      String title,
      String status,
      Color color,
      ) {
    return Container(
      margin:
      const EdgeInsets.only(
        bottom: 10,
      ),
      padding:
      const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      decoration:
      BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(
          16,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style:
              const TextStyle(
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),
          Text(
            status,
            style: TextStyle(
              color: color,
              fontWeight:
              FontWeight.bold,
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

      body: SafeArea(
        child: Padding(
          padding:
          const EdgeInsets.all(
            18,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment
                .start,
            children: [
              // ================= HEADER =================
              Container(
                padding:
                const EdgeInsets.all(
                  18,
                ),
                decoration:
                BoxDecoration(
                  color:
                  Colors.green,
                  borderRadius:
                  BorderRadius.circular(
                    24,
                  ),
                ),
                child: Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        'assets/images/logo.png',
                        width: 55,
                        height: 55,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(
                      width: 14,
                    ),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Fix My City",
                            style:
                            TextStyle(
                              color:
                              Colors.white,
                              fontSize:
                              22,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Simple. Clean. Green.",
                            style:
                            TextStyle(
                              color:
                              Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.eco,
                      color:
                      Colors.white,
                    ),
                  ],
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              // ================= SEARCH =================
              TextField(
                decoration:
                InputDecoration(
                  hintText:
                  "Search issues...",
                  prefixIcon:
                  const Icon(
                    Icons.search,
                  ),
                  filled: true,
                  fillColor:
                  Colors.white,
                  border:
                  OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(
                      16,
                    ),
                    borderSide:
                    BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              // ================= TITLE =================
              const Text(
                "Categories",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                  color:
                  Colors.green,
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              // ================= CATEGORY =================
              Row(
                children: [
                  categoryCard(
                    context,
                    "Road",
                    Icons.add_road,
                    Colors.orange,
                  ),
                  categoryCard(
                    context,
                    "Water",
                    Icons.water_drop,
                    Colors.blue,
                  ),
                ],
              ),

              Row(
                children: [
                  categoryCard(
                    context,
                    "Trash",
                    Icons.delete,
                    Colors.green,
                  ),
                  categoryCard(
                    context,
                    "Trees",
                    Icons.park,
                    Colors.teal,
                  ),
                ],
              ),

              const SizedBox(
                height: 18,
              ),

              // ================= REPORTS =================
              const Text(
                "Recent Reports",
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

              reportTile(
                "Broken Road",
                "Pending",
                Colors.orange,
              ),

              reportTile(
                "Water Leak",
                "Resolved",
                Colors.blue,
              ),

              reportTile(
                "Tree Damage",
                "In Progress",
                Colors.green,
              ),

              const Spacer(),

              // ================= BUTTON =================
              SizedBox(
                width:
                double.infinity,
                height: 56,
                child:
                ElevatedButton.icon(
                  style:
                  ElevatedButton.styleFrom(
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
                        const ReportIssueScreen(),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.add_a_photo,
                    color:
                    Colors.white,
                  ),
                  label: const Text(
                    "Report New Issue",
                    style: TextStyle(
                      color:
                      Colors.white,
                      fontSize: 17,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}