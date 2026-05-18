import 'package:flutter/material.dart';

class WishlistTab extends StatefulWidget {
  const WishlistTab({super.key});

  @override
  State<WishlistTab> createState() => _WishlistTabState();
}

class _WishlistTabState extends State<WishlistTab> {
  bool showUsed = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Wishlist"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          /// Buttons (Used / Favourite)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: showUsed
                          ? theme.primaryColor
                          : (isDark ? Colors.grey[800] : Colors.grey.shade300),
                      foregroundColor: showUsed
                          ? Colors.white
                          : (isDark ? Colors.white70 : Colors.black),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        showUsed = true;
                      });
                    },
                    child: const Text("Used"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !showUsed
                          ? theme.primaryColor
                          : (isDark ? Colors.grey[800] : Colors.grey.shade300),
                      foregroundColor: !showUsed
                          ? Colors.white
                          : (isDark ? Colors.white70 : Colors.black),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        showUsed = false;
                      });
                    },
                    child: const Text("Favourites"),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          /// Empty State
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    showUsed ? Icons.history : Icons.favorite_border,
                    size: 90,
                    color: isDark ? Colors.grey[700] : Colors.grey.shade400,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    showUsed
                        ? "No equations used yet"
                        : "No favourite equations yet",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    showUsed
                        ? "Scan a QR code to start learning"
                        : "Add equations to favourites to see them here",
                    style: TextStyle(
                      color: isDark ? Colors.grey[500] : Colors.grey.shade600,
                    ),
                    textAlign: TextAlign.center,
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
