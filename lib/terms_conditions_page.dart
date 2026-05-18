import 'package:flutter/material.dart';
import 'app_localizations.dart';

class TermsConditionsPage extends StatelessWidget {
  const TermsConditionsPage({super.key});

  List<Map<String, String>> _getTerms(AppLocalizations loc) {
    return [
      {
        'title': loc.translate('terms_title1'),
        'body': loc.translate('terms_body1'),
      },
      {
        'title': loc.translate('terms_title2'),
        'body': loc.translate('terms_body2'),
      },
      {
        'title': loc.translate('terms_title3'),
        'body': loc.translate('terms_body3'),
      },
      {
        'title': loc.translate('terms_title4'),
        'body': loc.translate('terms_body4'),
      },
      {
        'title': loc.translate('terms_title5'),
        'body': loc.translate('terms_body5'),
      },
      {
        'title': loc.translate('terms_title6'),
        'body': loc.translate('terms_body6'),
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);
    final terms = _getTerms(loc);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          loc.translate('terms_conditions'),
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(color: isDark ? Colors.grey[800] : const Color(0xFFE0E0E0), height: 0.5),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${loc.translate('last_updated')}: May 2025',
            style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isDark ? Colors.grey[800]! : const Color(0xFFE0E0E0), width: 0.5),
            ),
            child: Column(
              children: terms.asMap().entries.map((entry) {
                final isLast = entry.key == terms.length - 1;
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
