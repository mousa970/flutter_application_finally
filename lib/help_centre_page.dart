import 'package:flutter/material.dart';
import 'app_localizations.dart';

class HelpCentrePage extends StatefulWidget {
  const HelpCentrePage({super.key});

  @override
  State<HelpCentrePage> createState() => _HelpCentrePageState();
}

class _HelpCentrePageState extends State<HelpCentrePage> {
  int? _openIndex;

  List<Map<String, String>> _getFaqs(AppLocalizations loc) {
    return [
      {
        'section': loc.translate('getting_started'),
        'q': loc.translate('faq_q1'),
        'a': loc.translate('faq_a1'),
      },
      {
        'section': loc.translate('getting_started'),
        'q': loc.translate('faq_q2'),
        'a': loc.translate('faq_a2'),
      },
      {
        'section': loc.translate('account_profile'),
        'q': loc.translate('faq_q3'),
        'a': loc.translate('faq_a3'),
      },
      {
        'section': loc.translate('account_profile'),
        'q': loc.translate('faq_q4'),
        'a': loc.translate('faq_a4'),
      },
      {
        'section': loc.translate('billing'),
        'q': loc.translate('faq_q5'),
        'a': loc.translate('faq_a5'),
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);
    final faqs = _getFaqs(loc);
    final sections = faqs.map((e) => e['section']!).toSet().toList();

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          loc.translate('help_centre'),
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(color: isDark ? Colors.grey[800] : const Color(0xFFE0E0E0), height: 0.5),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: sections.map((section) {
          final items = faqs.where((f) => f['section'] == section).toList();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 18, bottom: 10),
                child: Text(
                  section.toUpperCase(),
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFF888888), letterSpacing: 0.8),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isDark ? Colors.grey[800]! : const Color(0xFFE0E0E0), width: 0.5),
                ),
                child: Column(
                  children: items.asMap().entries.map((entry) {
                    final idx = faqs.indexOf(entry.value);
                    final isOpen = _openIndex == idx;
                    final isLast = entry.key == items.length - 1;
                    return Column(
                      children: [
                        InkWell(
                          onTap: () => setState(() => _openIndex = isOpen ? null : idx),
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    entry.value['q']!,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: isDark ? Colors.white : Colors.black87,
                                    ),
                                  ),
                                ),
                                AnimatedRotation(
                                  turns: isOpen ? 0.5 : 0,
                                  duration: const Duration(milliseconds: 200),
                                  child: const Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFF888888)),
                                ),
                              ],
                            ),
                          ),
                        ),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 200),
                          child: isOpen
                              ? Padding(
                                  padding: const EdgeInsets.only(left: 14, right: 14, bottom: 13),
                                  child: Text(
                                    entry.value['a']!,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: isDark ? Colors.grey[400] : const Color(0xFF666666),
                                      height: 1.6,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                        if (!isLast) Divider(height: 0.5, thickness: 0.5, color: isDark ? Colors.grey[800] : const Color(0xFFE0E0E0)),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
