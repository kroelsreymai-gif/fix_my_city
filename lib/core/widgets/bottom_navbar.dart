import 'package:flutter/material.dart';

import '../../screens/home/home_screen.dart';
import '../../screens/report_issue/report_issue_screen.dart';
import '../../screens/reports/reports_screen.dart';
import '../../screens/profile/profile_screen.dart';

class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({
    super.key,
  });

  @override
  State<BottomNavBarScreen>
  createState() =>
      _BottomNavBarScreenState();
}

class _BottomNavBarScreenState
    extends State<
        BottomNavBarScreen> {
  int currentIndex = 0;

  // ================= ALL PAGES =================
  final List<Widget> pages = [
    const HomeScreen(),
    const ReportIssueScreen(),
    const ReportsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(
      BuildContext context,
      ) {
    return Scaffold(
      // SAFETY CHECK
      body: pages[
      currentIndex],

      // ================= NAVBAR =================
      bottomNavigationBar:
      BottomNavigationBar(
        currentIndex:
        currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex =
                index;
          });
        },

        type:
        BottomNavigationBarType.fixed,

        selectedItemColor:
        Colors.green,

        unselectedItemColor:
        Colors.grey,

        backgroundColor:
        Colors.white,

        selectedLabelStyle:
        const TextStyle(
          fontWeight:
          FontWeight.bold,
        ),

        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
            ),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.add_a_photo,
            ),
            label: "Report",
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.article,
            ),
            label: "Reports",
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}