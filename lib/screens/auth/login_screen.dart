import 'package:flutter/material.dart';
import '../../core/widgets/bottom_navbar.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {
  final TextEditingController
  emailController =
  TextEditingController();

  final TextEditingController
  passwordController =
  TextEditingController();

  bool obscurePassword = true;
  bool isLoading = false;

  // ================= TEMP LOGIN (NO FIREBASE) =================
  Future<void> loginUser() async {
    final email =
    emailController.text.trim();

    final password =
    passwordController.text.trim();

    if (email.isEmpty ||
        password.isEmpty) {
      _show("Please fill all fields");
      return;
    }

    if (!email.contains("@")) {
      _show("Enter a valid email");
      return;
    }

    if (password.length < 6) {
      _show(
        "Password must be at least 6 characters",
      );
      return;
    }

    try {
      setState(() {
        isLoading = true;
      });

      await Future.delayed(
        const Duration(seconds: 2),
      );

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      _show("Welcome $email 🎉");

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
          const BottomNavBarScreen(),
        ),
      );
    } catch (e) {
      _show("Login failed");
    }
  }

  // ================= TEMP SOCIAL BUTTONS =================
  void signInWithGoogle() {
    _show(
      "Google login coming soon 🚀",
    );
  }

  void signInWithFacebook() {
    _show(
      "Facebook login coming soon 🚀",
    );
  }

  // ================= SNACKBAR =================
  void _show(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(msg),
      ),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF5F8FD),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),

              // ================= LOGO =================
              Container(
                height: 180,
                width: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green
                      .withValues(
                    alpha: 0.08,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/logo.png',
                    fit: BoxFit.cover,
                    width: 180,
                    height: 180,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ================= TITLE =================
              const Text(
                "Welcome Back",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Login to your account",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 30),

              // ================= LOGIN CARD =================
              Container(
                margin:
                const EdgeInsets.all(
                  20,
                ),
                padding:
                const EdgeInsets.all(
                  24,
                ),
                decoration:
                BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(
                    28,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black
                          .withValues(
                        alpha: 0.06,
                      ),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // ================= EMAIL =================
                    TextField(
                      controller:
                      emailController,
                      decoration:
                      InputDecoration(
                        hintText:
                        "Email or Phone",
                        prefixIcon:
                        const Icon(
                          Icons
                              .person_outline,
                        ),
                        filled: true,
                        fillColor:
                        Colors.grey
                            .shade100,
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
                      height: 18,
                    ),

                    // ================= PASSWORD =================
                    TextField(
                      controller:
                      passwordController,
                      obscureText:
                      obscurePassword,
                      decoration:
                      InputDecoration(
                        hintText:
                        "Password",
                        prefixIcon:
                        const Icon(
                          Icons
                              .lock_outline,
                        ),
                        suffixIcon:
                        IconButton(
                          icon: Icon(
                            obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed:
                              () {
                            setState(
                                  () {
                                obscurePassword =
                                !obscurePassword;
                              },
                            );
                          },
                        ),
                        filled: true,
                        fillColor:
                        Colors.grey
                            .shade100,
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
                      height: 12,
                    ),

                    // ================= FORGOT =================
                    Align(
                      alignment:
                      Alignment
                          .centerRight,
                      child: TextButton(
                        onPressed:
                            () {},
                        child:
                        const Text(
                          "Forgot Password?",
                          style:
                          TextStyle(
                            color:
                            Colors.green,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    // ================= CONTINUE =================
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
                        onPressed:
                        isLoading
                            ? null
                            : loginUser,
                        child: isLoading
                            ? const CircularProgressIndicator(
                          color:
                          Colors.white,
                        )
                            : const Text(
                          "Continue",
                          style:
                          TextStyle(
                            fontSize:
                            18,
                            color:
                            Colors.white,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 24,
                    ),

                    // ================= DIVIDER =================
                    Row(
                      children: [
                        const Expanded(
                          child: Divider(),
                        ),
                        Padding(
                          padding:
                          const EdgeInsets.symmetric(
                            horizontal:
                            10,
                          ),
                          child: Text(
                            "or",
                            style: TextStyle(
                              color: Colors
                                  .grey
                                  .shade600,
                            ),
                          ),
                        ),
                        const Expanded(
                          child: Divider(),
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    // ================= GOOGLE + FACEBOOK =================
                    Row(
                      children: [
                        Expanded(
                          child:
                          OutlinedButton.icon(
                            style:
                            OutlinedButton.styleFrom(
                              padding:
                              const EdgeInsets.symmetric(
                                vertical:
                                14,
                              ),
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                  16,
                                ),
                              ),
                            ),
                            onPressed:
                            signInWithGoogle,
                            icon:
                            const Icon(
                              Icons
                                  .g_mobiledata,
                              color:
                              Colors.red,
                              size:
                              28,
                            ),
                            label:
                            const Text(
                              "Google",
                              style:
                              TextStyle(
                                color:
                                Colors.black,
                                fontSize:
                                15,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(
                          width: 14,
                        ),

                        Expanded(
                          child:
                          OutlinedButton.icon(
                            style:
                            OutlinedButton.styleFrom(
                              padding:
                              const EdgeInsets.symmetric(
                                vertical:
                                14,
                              ),
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                  16,
                                ),
                              ),
                            ),
                            onPressed:
                            signInWithFacebook,
                            icon:
                            const Icon(
                              Icons
                                  .facebook,
                              color:
                              Colors.blue,
                              size:
                              22,
                            ),
                            label:
                            const Text(
                              "Facebook",
                              style:
                              TextStyle(
                                color:
                                Colors.black,
                                fontSize:
                                15,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 22,
                    ),

                    // ================= SIGN UP =================
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .center,
                      children: [
                        const Text(
                          "Don't have an account? ",
                        ),
                        GestureDetector(
                          onTap:
                              () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (
                                    context,
                                    ) =>
                                const SignupScreen(),
                              ),
                            );
                          },
                          child:
                          const Text(
                            "Sign Up",
                            style:
                            TextStyle(
                              color:
                              Colors.green,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}