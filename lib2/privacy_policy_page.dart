import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  final List<Map<String, String>> _sections = const [
    {
      'title': 'Information We Collect',
      'body': 'We collect information you provide directly, such as your name, email, phone number, and any content you submit through the app.',
    },
    {
      'title': 'How We Use Your Data',
      'body': 'Your data is used to provide and improve our services, personalize your experience, send important notifications, and ensure account security.',
    },
    {
      'title': 'Data Sharing',
      'body': 'We do not sell your personal data. We may share it with trusted service providers who assist in operating our app, under strict confidentiality agreements.',
    },
    {
      'title': 'Data Security',
      'body': 'We implement industry-standard security measures including encryption and secure servers to protect your personal information.',
    },
    {
      'title': 'Your Rights',
      'body': 'You have the right to access, correct, or delete your personal data at any time. Contact us at privacy@yourapp.com to exercise these rights.',
    },
    {
      'title': 'Cookies',
      'body': 'We use cookies and similar tracking technologies to enhance your experience. You can manage cookie preferences through your device settings.',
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
          'Privacy Policy',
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
              children: _sections.asMap().entries.map((entry) {
                final isLast = entry.key == _sections.length - 1;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF534AB7),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                entry.value['title']!,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: isDark ? Colors.white : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Padding(
                            padding: const EdgeInsets.only(left: 14),
                            child: Text(
                              entry.value['body']!,
                              style: TextStyle(
                                fontSize: 13,
                                color: isDark ? Colors.grey[400] : const Color(0xFF666666),
                                height: 1.6,
                              ),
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
