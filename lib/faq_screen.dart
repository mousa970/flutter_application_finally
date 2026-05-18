import 'package:flutter/material.dart';

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "FAQ",
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          "Q: How do I scan a QR code?\n"
          "A: Go to Home and press Scan.\n\n"
          "Q: Is internet required?\n"
          "A: Internet is required for login only.",
          style: TextStyle(
            fontSize: 16,
            height: 1.5,
            color: isDark ? Colors.white70 : Colors.black87,
          ),
        ),
      ),
    );
  }
}
