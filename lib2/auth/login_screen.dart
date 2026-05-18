import 'package:flutter/material.dart';
import 'package:flutter_application_1/auth/SignupFullScreen.dart';
import '../main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {

  List<bool> showItems = List.generate(7, (index) => false);

  bool _obscurePassword = true;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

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
          padding: const EdgeInsets.only(bottom: 20),
          child: Container(
            height: 65,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(icon, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                const SizedBox(width: 10),
                Container(
                  width: 2,
                  height: 20,
                  color: const Color(0xFF2E7D6B),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextField(
                        controller: obscure
                            ? _passwordController
                            : _emailController,
                        obscureText: obscure,
                        style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                        decoration: InputDecoration(
                          hintText: hint,
                          hintStyle: TextStyle(color: isDark ? Colors.grey[500] : Colors.grey[400]),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 6),
                        height: 1,
                        color: isDark ? Colors.grey[700] : Colors.grey[300],
                      ),
                    ],
                  ),
                ),
                if (obscure)
                  IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                    onPressed: () {
                      setState(() => _obscurePassword = !_obscurePassword);
                    },
                  ),
              ],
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
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/10.jpeg',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: isDark ? Colors.black.withOpacity(0.6) : Colors.white.withOpacity(0.35),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 500),
                    opacity: showItems[0] ? 1 : 0,
                    child: AnimatedSlide(
                      duration: const Duration(milliseconds: 500),
                      offset: showItems[0] ? Offset.zero : const Offset(0, 0.3),
                      child: Column(
                        children: [
                          Text(
                            "Welcome back",
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Experience the weather in nature",
                            style: TextStyle(color: isDark ? Colors.white70 : Colors.black54, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                  buildField(
                    context: context,
                    hint: "Email",
                    icon: Icons.email,
                    index: 1,
                  ),
                  buildField(
                    context: context,
                    hint: "Password",
                    icon: Icons.lock,
                    index: 2,
                    obscure: true,
                  ),
                  const SizedBox(height: 30),
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 500),
                    opacity: showItems[3] ? 1 : 0,
                    child: AnimatedSlide(
                      duration: const Duration(milliseconds: 500),
                      offset: showItems[3] ? Offset.zero : const Offset(0, 0.3),
                      child: Container(
                        height: 55,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF4DB6AC), Color(0xFF2E7D6B)],
                          ),
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                          ),
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => const MainScreen()),
                            );
                          },
                          child: const Text(
                            "Continue with email",
                            style: TextStyle(color: Colors.white, fontSize: 17),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 500),
                    opacity: showItems[4] ? 1 : 0,
                    child: AnimatedSlide(
                      duration: const Duration(milliseconds: 500),
                      offset: showItems[4] ? Offset.zero : const Offset(0, 0.3),
                      child: Container(
                        height: 55,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: theme.cardTheme.color,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 10,
                              offset: Offset(0, 5),
                            )
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("assets/images/google.png", height: 22),
                            const SizedBox(width: 10),
                            Text(
                              "Continue with Google",
                              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 500),
                    opacity: showItems[5] ? 1 : 0,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const SignupFullScreen()),
                        );
                      },
                      child: RichText(
                        text: TextSpan(
                          text: "Don't have an account? ",
                          style: TextStyle(color: isDark ? Colors.white70 : Colors.black),
                          children: const [
                            TextSpan(
                              text: "Sign up",
                              style: TextStyle(
                                color: Color(0xFF2E7D6B),
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
