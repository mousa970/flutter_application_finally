import 'package:flutter/material.dart';

class EquationScreen extends StatelessWidget {
  final String equationName;
  const EquationScreen({super.key, required this.equationName});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          equationName,
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
        ),
      ),
      body: Center(
        child: Text(
          "This is where the AR Animation for $equationName will appear",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isDark ? Colors.white70 : Colors.black87,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
