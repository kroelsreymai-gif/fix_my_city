import 'package:flutter/material.dart';
import '../auth/login_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFEFF8EF),

      body: SafeArea(
        child: Padding(
          padding:
          const EdgeInsets.all(
            24,
          ),
          child: Column(
            children: [
              const Spacer(),

              // ================= LOGO =================
              ClipRRect(
                borderRadius:
                BorderRadius.circular(
                  28,
                ),
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 180,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(
                height: 30,
              ),

              // ================= TITLE =================
              const Text(
                "FIX MY CITY",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight:
                  FontWeight.bold,
                  color:
                  Colors.green,
                  letterSpacing: 1.2,
                ),
              ),

              const SizedBox(
                height: 12,
              ),

              // ================= SUBTITLE =================
              const Text(
                "Report city problems simply.\nHelp build a cleaner, greener future.",
                textAlign:
                TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  color:
                  Colors.black54,
                  height: 1.5,
                ),
              ),

              const SizedBox(
                height: 28,
              ),

              // ================= SMALL TAGS =================
              Row(
                mainAxisAlignment:
                MainAxisAlignment
                    .center,
                children: [
                  _tag("Road"),
                  const SizedBox(
                    width: 10,
                  ),
                  _tag("Water"),
                  const SizedBox(
                    width: 10,
                  ),
                  _tag("Trash"),
                ],
              ),

              const Spacer(),

              // ================= BUTTON =================
              SizedBox(
                width:
                double.infinity,
                height: 58,
                child:
                ElevatedButton(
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
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        const LoginScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "Get Started",
                    style: TextStyle(
                      fontSize: 18,
                      color:
                      Colors.white,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _tag(
      String text,
      ) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      decoration:
      BoxDecoration(
        color:
        Colors.green.shade100,
        borderRadius:
        BorderRadius.circular(
          20,
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color:
          Colors.green,
          fontWeight:
          FontWeight.w600,
        ),
      ),
    );
  }
}