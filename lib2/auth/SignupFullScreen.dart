import 'dart:ui';
import 'package:flutter/material.dart';
import '../main_screen.dart';
import 'login_screen.dart';

class SignupFullScreen extends StatefulWidget {
  const SignupFullScreen({super.key});

  @override
  State<SignupFullScreen> createState() => _SignupFullScreenState();
}

class _SignupFullScreenState extends State<SignupFullScreen>
    with SingleTickerProviderStateMixin {

  List<bool> showItems = List.generate(8, (index) => false);

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 300), () {
      for (int i = 0; i < showItems.length; i++) {
        Future.delayed(Duration(milliseconds: i * 150), () {
          if (mounted) {
            setState(() => showItems[i] = true);
          }
        });
      }
    });
  }

  Widget buildField({
    required BuildContext context,
    required String hint,
    required IconData icon,
    required int index,
    bool obscure = false,
    bool isLast = false,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 500),
      opacity: showItems[index] ? 1 : 0,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 500),
        offset: showItems[index] ? Offset.zero : const Offset(0, 0.3),
        child: Padding(
          padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
          child: TextField(
            obscureText: obscure,
            style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontSize: 16),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: isDark ? Colors.grey[500] : Colors.black54),
              filled: true,
              fillColor: theme.cardTheme.color,
              prefixIcon: Icon(icon, color: isDark ? Colors.grey[400] : Colors.black54),
              suffixIcon: obscure
                  ? Icon(Icons.visibility_off_outlined, color: isDark ? Colors.grey[400] : Colors.black54)
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/13.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: isDark ? Colors.black.withOpacity(0.6) : Colors.white.withOpacity(0.05),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    isDark ? Colors.black.withOpacity(0.3) : Colors.white.withOpacity(0.05),
                    isDark ? Colors.black.withOpacity(0.5) : Colors.white.withOpacity(0.12),
                  ],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 600),
                  opacity: showItems[0] ? 1 : 0,
                  child: Text(
                    "Create Your Account",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 600),
                  opacity: showItems[1] ? 1 : 0,
                  child: Text(
                    "Experience atomic chemistry in 3D",
                    style: TextStyle(
                      fontSize: 16,
                      color: isDark ? Colors.white70 : Colors.black54,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                buildField(context: context, hint: "Full Name", icon: Icons.person_outlined, index: 2),
                buildField(context: context, hint: "Email", icon: Icons.email_outlined, index: 3),
                buildField(context: context, hint: "Password", icon: Icons.lock_outlined, index: 4, obscure: true),
                buildField(context: context, hint: "Confirm Password", icon: Icons.lock_outlined, index: 5, obscure: true, isLast: true),
                const SizedBox(height: 32),
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 600),
                  opacity: showItems[6] ? 1 : 0,
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4ECDC4),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        elevation: 0,
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const MainScreen()),
                        );
                      },
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Sign Up", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_rounded, size: 20),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 600),
                  opacity: showItems[7] ? 1 : 0,
                  child: Row(
                    children: [
                      Expanded(child: Divider(color: isDark ? Colors.white38 : Colors.black38)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text("or", style: TextStyle(color: isDark ? Colors.white70 : Colors.black54)),
                      ),
                      Expanded(child: Divider(color: isDark ? Colors.white38 : Colors.black38)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 600),
                  opacity: showItems[7] ? 1 : 0,
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: isDark ? Colors.white38 : Colors.black26),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      icon: Image.asset('assets/images/google.png', height: 24),
                      label: Text(
                        "Continue with Google",
                        style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontSize: 16),
                      ),
                      onPressed: () {},
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(color: isDark ? Colors.white70 : Colors.black54),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Log In",
                        style: TextStyle(
                          color: Color(0xFF4ECDC4),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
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
    );
  }
}
