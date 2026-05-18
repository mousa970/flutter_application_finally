import 'package:flutter/material.dart';
import 'app_localizations.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          loc.translate('about_app'),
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
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isDark ? Colors.grey[800]! : const Color(0xFFE0E0E0), width: 0.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFF185FA5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Atomic Vision',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${loc.translate('version')} 2.4.1 · Build 2025050801',
                      style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            loc.translate('app_info'),
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFF888888), letterSpacing: 0.8),
          ),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isDark ? Colors.grey[800]! : const Color(0xFFE0E0E0), width: 0.5),
            ),
            child: Column(
              children: [
                _infoRow(context, loc.translate('version'), '2.4.1', showDivider: true),
                _infoRow(context, loc.translate('released'), 'May 2025', showDivider: true),
                _infoRow(context, loc.translate('developer'), 'Atomic Vision Team', showDivider: true),
                _infoRow(context, loc.translate('platform'), 'iOS & Android', showDivider: false),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            loc.translate('about'),
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFF888888), letterSpacing: 0.8),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isDark ? Colors.grey[800]! : const Color(0xFFE0E0E0), width: 0.5),
            ),
            child: Text(
              loc.translate('about_desc'),
              style: TextStyle(fontSize: 13, color: isDark ? Colors.grey[400] : const Color(0xFF666666), height: 1.7),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _actionBtn(context, Icons.star_outline_rounded, loc.translate('rate_us'), const Color(0xFFFAEEDA), const Color(0xFF854F0B)),
              const SizedBox(width: 8),
              _actionBtn(context, Icons.share_outlined, loc.translate('share_app'), const Color(0xFFE6F1FB), const Color(0xFF185FA5)),
              const SizedBox(width: 8),
              _actionBtn(context, Icons.system_update_outlined, loc.translate('update'), const Color(0xFFEAF3DE), const Color(0xFF3B6D11)),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _infoRow(BuildContext context, String label, String value, {required bool showDivider}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF888888))),
              Text(value, style: TextStyle(fontSize: 13, color: isDark ? Colors.white : Colors.black87)),
            ],
          ),
        ),
        if (showDivider) Divider(height: 0.5, thickness: 0.5, color: isDark ? Colors.grey[800] : const Color(0xFFE0E0E0)),
      ],
    );
  }

  Widget _actionBtn(BuildContext context, IconData icon, String label, Color bg, Color iconColor) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Expanded(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isDark ? Colors.grey[800]! : const Color(0xFFE0E0E0), width: 0.5),
          ),
          child: Column(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(height: 6),
              Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF666666))),
            ],
          ),
        ),
      ),
    );
  }
}
