import 'package:flutter/material.dart';

class ReportDetailsScreen extends StatelessWidget {
  final String title;
  final String category;
  final String location;
  final String date;
  final String status;

  const ReportDetailsScreen({
    super.key,
    required this.title,
    required this.category,
    required this.location,
    required this.date,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFEFF8EF),

      appBar: AppBar(
        backgroundColor:
        Colors.green,
        title: const Text(
          "Report Details",
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(
          20,
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style:
              const TextStyle(
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            Text(
              "Category: $category",
            ),
            Text(
              "Location: $location",
            ),
            Text(
              "Date: $date",
            ),

            const SizedBox(
              height: 16,
            ),

            Text(
              "Status: $status",
              style: const TextStyle(
                color: Colors.green,
                fontWeight:
                FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}