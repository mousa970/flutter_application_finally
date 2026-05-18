import 'package:flutter/material.dart';
import 'dart:ui';
import 'main_screen.dart';
import 'app_localizations.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isEditing = false;

  String? fullName;
  String? phone;
  String? email;
  String? dob;
  String? gender;
  String? city;

  final fullNameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final dobCtrl = TextEditingController();
  final genderCtrl = TextEditingController();
  final cityCtrl = TextEditingController();

  void toggleEdit() {
    final loc = AppLocalizations.of(context);
    if (isEditing) {
      setState(() {
        fullName = fullNameCtrl.text.isEmpty ? null : fullNameCtrl.text;
        phone = phoneCtrl.text.isEmpty ? null : phoneCtrl.text;
        email = emailCtrl.text.isEmpty ? null : emailCtrl.text;
        dob = dobCtrl.text.isEmpty ? null : dobCtrl.text;
        gender = genderCtrl.text.isEmpty ? null : genderCtrl.text;
        city = cityCtrl.text.isEmpty ? null : cityCtrl.text;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.translate('data_saved')),
          backgroundColor: const Color(0xFF00B4D8),
        ),
      );
    } else {
      fullNameCtrl.text = fullName ?? "";
      phoneCtrl.text = phone ?? "";
      emailCtrl.text = email ?? "";
      dobCtrl.text = dob ?? "";
      genderCtrl.text = gender ?? "";
      cityCtrl.text = city ?? "";
    }

    setState(() => isEditing = !isEditing);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? Colors.white : Colors.black,
            size: 26,
          ),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const MainScreen(),
              ),
            );
          },
        ),
        title: Text(
          loc.translate('my_profile'),
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 22,
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: toggleEdit,
            icon: Icon(
              isEditing ? Icons.save : Icons.edit,
              color: isDark ? Colors.white : Colors.black,
            ),
            label: Text(
              isEditing ? loc.translate('save') : loc.translate('edit'),
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/13.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Center(
                  child: Stack(
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDark ? Colors.grey[800] : Colors.grey[200],
                          border: Border.all(
                            color: isDark ? Colors.grey[700]! : Colors.white,
                            width: 6,
                          ),
                        ),
                        child: Icon(
                          Icons.person,
                          size: 65,
                          color: isDark ? Colors.grey[400] : Colors.grey,
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isDark ? Colors.grey[700] : Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.camera_alt,
                            size: 22,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  fullName ?? loc.translate('no_name'),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                Text(
                  loc.translate('member_since'),
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 40),
                _buildGlassSection(
                  context: context,
                  title: loc.translate('personal_info'),
                  children: [
                    _buildField(
                      context,
                      loc.translate('full_name'),
                      Icons.person_outlined,
                      fullName,
                      fullNameCtrl,
                      loc.translate('full_name'),
                    ),
                    _buildField(
                      context,
                      loc.translate('phone_number'),
                      Icons.phone_outlined,
                      phone,
                      phoneCtrl,
                      loc.translate('phone_number'),
                    ),
                    _buildField(
                      context,
                      loc.translate('email'),
                      Icons.email_outlined,
                      email,
                      emailCtrl,
                      loc.translate('email'),
                    ),
                    _buildField(
                      context,
                      loc.translate('dob'),
                      Icons.calendar_today_outlined,
                      dob,
                      dobCtrl,
                      loc.translate('dob'),
                    ),
                    _buildField(
                      context,
                      loc.translate('gender'),
                      Icons.male,
                      gender,
                      genderCtrl,
                      loc.translate('gender'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildGlassSection(
                  context: context,
                  title: loc.translate('address'),
                  children: [
                    _buildField(
                      context,
                      loc.translate('city'),
                      Icons.location_on_outlined,
                      city,
                      cityCtrl,
                      loc.translate('enter_city'),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey[800]!.withOpacity(0.5) : Colors.grey[100],
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isDark ? Colors.grey[700]! : Colors.grey.shade300,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        loc.translate('logout'),
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                          color: Colors.redAccent,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassSection({
    required BuildContext context,
    required String title,
    required List<Widget> children,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? Colors.black.withOpacity(0.5) : Colors.white.withOpacity(0.75),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: isDark ? Colors.white.withOpacity(0.1) : Colors.grey.withOpacity(0.3),
            ),
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[700],
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 12),
              ...children,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    BuildContext context,
    String label,
    IconData icon,
    String? value,
    TextEditingController controller,
    String hint,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final loc = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isDark ? Colors.grey[800] : Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: isDark ? Colors.grey[400] : Colors.grey[700],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: isDark ? Colors.grey[500] : Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                isEditing
                    ? TextField(
                        controller: controller,
                        style: TextStyle(
                          fontSize: 17,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: hint,
                          hintStyle: TextStyle(
                            color: isDark ? Colors.grey[600] : Colors.grey[400],
                          ),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      )
                    : Text(
                        value ?? loc.translate('not_set'),
                        style: TextStyle(
                          fontSize: 17,
                          color: value == null
                              ? Colors.grey
                              : (isDark ? Colors.white70 : Colors.black87),
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
