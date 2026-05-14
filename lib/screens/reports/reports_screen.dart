import 'package:flutter/material.dart';
import 'report_details_screen.dart';
import '../../models/app_data.dart';
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  Widget reportCard(
      BuildContext context, {
        required String title,
        required String category,
        required String location,
        required String date,
        required String status,
        required Color statusColor,
        required IconData icon,
      }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ReportDetailsScreen(
                  title: title,
                  category: category,
                  location: location,
                  date: date,
                  status: status,
                ),
          ),
        );
      },
      child: Container(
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
              statusColor.withValues(
                alpha: 0.15,
              ),
              child: Icon(
                icon,
                color: statusColor,
              ),
            ),

            const SizedBox(
              width: 14,
            ),

            Expanded(
              child: userReports.isEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.inbox,
                      size: 70,
                      color: Colors
                          .green
                          .shade200,
                    ),
                    const SizedBox(
                      height: 14,
                    ),
                    const Text(
                      "No reports yet 🌿",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                        FontWeight.bold,
                        color:
                        Colors.green,
                      ),
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    const Text(
                      "Submit your first city issue report",
                      style: TextStyle(
                        color:
                        Colors.grey,
                      ),
                    ),
                  ],
                ),
              )
                  : ListView.builder(
                itemCount:
                userReports.length,
                itemBuilder:
                    (context, index) {
                  final report =
                  userReports[index];

                  return reportCard(
                    context,
                    title:
                    report.title,
                    category:
                    report.category,
                    location:
                    report.location,
                    date:
                    report.date,
                    status:
                    report.status,
                    statusColor:
                    report.status ==
                        "Resolved"
                        ? Colors.blue
                        : report.status ==
                        "In Progress"
                        ? Colors.green
                        : Colors.orange,
                    icon:
                    report.category ==
                        "Water"
                        ? Icons
                        .water_drop
                        : report.category ==
                        "Trash"
                        ? Icons
                        .delete
                        : report.category ==
                        "Trees"
                        ? Icons
                        .park
                        : Icons
                        .add_road,
                  );
                },
              ),
            ),

            Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration:
              BoxDecoration(
                color: statusColor
                    .withValues(
                  alpha: 0.14,
                ),
                borderRadius:
                BorderRadius.circular(
                  18,
                ),
              ),
              child: Text(
                status,
                style:
                TextStyle(
                  color:
                  statusColor,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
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
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "My Reports",
          style: TextStyle(
            color:
            Colors.white,
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(
          18,
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [
            // ================= HEADER CARD =================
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
                Colors.green,
                borderRadius:
                BorderRadius.circular(
                  24,
                ),
              ),
              child: const Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  Text(
                    "Your City Impact 🌿",
                    style:
                    TextStyle(
                      color:
                      Colors.white,
                      fontSize: 22,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: 6,
                  ),
                  Text(
                    "Track all your submitted reports",
                    style:
                    TextStyle(
                      color:
                      Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // ================= FILTER =================
            TextField(
              decoration:
              InputDecoration(
                hintText:
                "Search reports...",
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
              height: 14,
            ),

            // ================= REPORT LIST =================
            Expanded(
              child: ListView(
                children: [
                  reportCard(
                    context,
                    title:
                    "Broken Road",
                    category:
                    "Road",
                    location:
                    "Street 271",
                    date:
                    "Today",
                    status:
                    "Pending",
                    statusColor:
                    Colors.orange,
                    icon: Icons
                        .add_road,
                  ),

                  reportCard(
                    context,
                    title:
                    "Water Leak",
                    category:
                    "Water",
                    location:
                    "Street 2004",
                    date:
                    "Yesterday",
                    status:
                    "Resolved",
                    statusColor:
                    Colors.blue,
                    icon: Icons
                        .water_drop,
                  ),

                  reportCard(
                    context,
                    title:
                    "Trash Overflow",
                    category:
                    "Trash",
                    location:
                    "Russian Blvd",
                    date:
                    "2 days ago",
                    status:
                    "In Progress",
                    statusColor:
                    Colors.green,
                    icon: Icons
                        .delete,
                  ),

                  reportCard(
                    context,
                    title:
                    "Tree Damage",
                    category:
                    "Trees",
                    location:
                    "City Park",
                    date:
                    "Last week",
                    status:
                    "Pending",
                    statusColor:
                    Colors.teal,
                    icon: Icons
                        .park,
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