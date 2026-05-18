import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'equation_screen.dart';

class QRScanScreen extends StatefulWidget {
  const QRScanScreen({super.key});

  @override
  State<QRScanScreen> createState() => _QRScanScreenState();
}

class _QRScanScreenState extends State<QRScanScreen> {
  bool scanned = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Scan QR Code",
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
        ),
      ),
      body: MobileScanner(
        onDetect: (BarcodeCapture capture) {
          if (scanned) return;

          final Barcode barcode = capture.barcodes.first;
          final String? code = barcode.rawValue;

          if (code != null) {
            scanned = true;
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => EquationScreen(
                  equationName: code,
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
