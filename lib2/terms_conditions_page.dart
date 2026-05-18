import 'package:flutter/material.dart';

class TermsConditionsPage extends StatelessWidget {
  const TermsConditionsPage({super.key});

  final List<Map<String, String>> _terms = const [
    {
      'title': '1. Acceptance of Terms',
      'body': 'By accessing or using this app, you agree to be bound by these Terms and Conditions. If you do not agree, please discontinue use immediately.',
    },
    {
      'title': '2. Use of Service',
      'body': 'You agree to use this app only for lawful purposes and in a manner that does not infringe the rights of others or restrict their use of the service.',
    },
    {
      'title': '3. Account Responsibility',
      'body': 'You are responsible for maintaining the confidentiality of your account credentials and for all activities that occur under your account.',
    },
    {
      'title': '4. Intellectual Property',
      'body': 'All content, logos, and features of this app are the exclusive property of the company and are protected by applicable intellectual property laws.',
    },
    {
      'title': '5. Termination',
      'body': 'We reserve the right to suspend or terminate your account at any time if you violate these terms, with or without prior notice.',
    },
    {
      'title': '6. Changes to Terms',
      'body': 'We may update these terms periodically. Continued use of the app after changes constitutes your acceptance of the new terms.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Terms & Conditions',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(color: isDark ? Colors.grey[800] : const Color(0xFFE0E0E0), height: 0.5),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Last updated: May 2025',
            style: TextStyle(fontSize: 12, color: Color(0xFF888888)),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isDark ? Colors.grey[800]! : const Color(0xFFE0E0E0), width: 0.5),
            ),
            child: Column(
              children: _terms.asMap().entries.map((entry) {
                final isLast = entry.key == _terms.length - 1;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.value['title']!,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: isDark ? Colors.white : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            entry.value['body']!,
                            style: TextStyle(
                              fontSize: 13,
                              color: isDark ? Colors.grey[400] : const Color(0xFF666666),
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (!isLast) Divider(height: 0.5, thickness: 0.5, color: isDark ? Colors.grey[800] : const Color(0xFFE0E0E0)),
                  ],
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
