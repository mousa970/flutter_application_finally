import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_provider.dart';
import 'language_provider.dart';
import 'app_localizations.dart';
import 'help_centre_page.dart';
import 'contact_us_page.dart';
import 'about_app_page.dart';
import 'privacy_policy_page.dart';
import 'terms_conditions_page.dart';
import 'change_password_page.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;

  void _changeLanguage(BuildContext context, String langCode) {
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    languageProvider.changeLanguage(langCode);

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(langCode == "ar" ? "تم تغيير اللغة إلى العربية" : "Language changed to English"),
        backgroundColor: const Color(0xFF00B4D8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context);

    String currentLanguageName = languageProvider.appLocale.languageCode == 'ar' ? loc.translate('arabic') : loc.translate('english');

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.translate('settings')),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 26),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              loc.translate('preferences'),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.grey[400] : Colors.grey,
              ),
            ),
            const SizedBox(height: 12),
            _buildSettingsCard(
              theme.cardTheme.color!,
              [
                _buildSettingsItem(
                  icon: Icons.language,
                  color: const Color(0xFFBAE6FD),
                  title: loc.translate('language'),
                  subtitle: currentLanguageName,
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                  showDivider: true,
                  onTap: () => _showLanguageBottomSheet(context, languageProvider.appLocale.languageCode),
                ),
                _buildSettingsItem(
                  icon: Icons.dark_mode_outlined,
                  color: const Color(0xFFFEF3C7),
                  title: loc.translate('dark_mode'),
                  subtitle: loc.translate('night_mode'),
                  trailing: Switch(
                    value: isDark,
                    onChanged: (val) => themeProvider.toggleTheme(),
                    activeColor: const Color(0xFF00B4D8),
                  ),
                  showDivider: true,
                ),
                _buildSettingsItem(
                  icon: Icons.notifications_outlined,
                  color: const Color(0xFFBAE6FD),
                  title: loc.translate('notifications'),
                  subtitle: loc.translate('notifications'),
                  trailing: Switch(
                    value: notifications,
                    onChanged: (val) {
                      setState(() {
                        notifications = val;
                      });
                    },
                    activeColor: const Color(0xFF00B4D8),
                  ),
                  showDivider: false,
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              loc.translate('account'),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.grey[400] : Colors.grey,
              ),
            ),
            const SizedBox(height: 12),
            _buildSettingsCard(
              theme.cardTheme.color!,
              [
                _buildSettingsItem(
                  icon: Icons.lock_outlined,
                  color: const Color(0xFFBAE6FD),
                  title: loc.translate('change_password'),
                  subtitle: loc.translate('change_password'),
                  showDivider: false,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ChangePasswordPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              loc.translate('help_support'),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.grey[400] : Colors.grey,
              ),
            ),
            const SizedBox(height: 12),
            _buildSettingsCard(
              theme.cardTheme.color!,
              [
                _buildSettingsItem(
                  icon: Icons.help_outlined,
                  color: const Color(0xFFBBF7D0),
                  title: loc.translate('help_centre'),
                  subtitle: loc.translate('help_centre'),
                  showDivider: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HelpCentrePage(),
                      ),
                    );
                  },
                ),
                _buildSettingsItem(
                  icon: Icons.contact_support_outlined,
                  color: const Color(0xFFBAE6FD),
                  title: loc.translate('contact_us'),
                  subtitle: loc.translate('contact_us'),
                  showDivider: false,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ContactUsPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              loc.translate('legal_info'),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.grey[400] : Colors.grey,
              ),
            ),
            const SizedBox(height: 12),
            _buildSettingsCard(
              theme.cardTheme.color!,
              [
                _buildSettingsItem(
                  icon: Icons.info_outlined,
                  color: const Color(0xFFE0E7FF),
                  title: loc.translate('about_app'),
                  subtitle: "${loc.translate('about_app')} • v2.4.1",
                  showDivider: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AboutAppPage(),
                      ),
                    );
                  },
                ),
                _buildSettingsItem(
                  icon: Icons.privacy_tip_outlined,
                  color: const Color(0xFFE0E7FF),
                  title: loc.translate('privacy_policy'),
                  subtitle: loc.translate('privacy_policy'),
                  showDivider: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PrivacyPolicyPage(),
                      ),
                    );
                  },
                ),
                _buildSettingsItem(
                  icon: Icons.description_outlined,
                  color: const Color(0xFFE0E7FF),
                  title: loc.translate('terms_conditions'),
                  subtitle: loc.translate('terms_conditions'),
                  showDivider: false,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TermsConditionsPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsCard(Color cardColor, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    Widget? trailing,
    required bool showDivider,
    VoidCallback? onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.black87, size: 24),
          ),
          title: Text(
            title,
            style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w500),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(
              fontSize: 13.5,
              color: isDark ? Colors.grey[400] : Colors.grey,
            ),
          ),
          trailing: trailing,
          onTap: onTap,
        ),
        if (showDivider)
          Divider(
            height: 1,
            thickness: 1,
            indent: 74,
            endIndent: 16,
            color: isDark ? Colors.grey[800] : Colors.grey[200],
          ),
      ],
    );
  }

  void _showLanguageBottomSheet(BuildContext context, String currentLangCode) {
    final loc = AppLocalizations.of(context);
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                loc.translate('choose_lang'),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              ListTile(
                title: Text(loc.translate('arabic')),
                trailing: currentLangCode == "ar" ? const Icon(Icons.check, color: Color(0xFF00B4D8)) : null,
                onTap: () => _changeLanguage(context, "ar"),
              ),
              ListTile(
                title: Text(loc.translate('english')),
                trailing: currentLangCode == "en" ? const Icon(Icons.check, color: Color(0xFF00B4D8)) : null,
                onTap: () => _changeLanguage(context, "en"),
              ),
            ],
          ),
        );
      },
    );
  }
}
