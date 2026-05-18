import 'package:flutter/material.dart';
import 'app_localizations.dart';

class ContactUsPage extends StatefulWidget {
  const ContactUsPage({super.key});

  @override
  State<ContactUsPage> createState() => _ContactUsPageState();
}

class _ContactUsPageState extends State<ContactUsPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  String? _selectedSubject;
  bool _submitted = false;

  List<String> _getSubjects(AppLocalizations loc) {
    return [
      loc.translate('topic_account'),
      loc.translate('topic_billing'),
      loc.translate('topic_tech'),
      loc.translate('topic_feature'),
      loc.translate('topic_other'),
    ];
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      setState(() => _submitted = true);
    }
  }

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
          loc.translate('contact_us'),
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(color: isDark ? Colors.grey[800] : const Color(0xFFE0E0E0), height: 0.5),
        ),
      ),
      body: _submitted ? _buildSuccess(context, loc) : _buildForm(context, loc),
    );
  }

  Widget _buildForm(BuildContext context, AppLocalizations loc) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final subjects = _getSubjects(loc);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.blue.withOpacity(0.1) : const Color(0xFFE6F1FB),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.chat_bubble_outline_rounded, color: Color(0xFF185FA5), size: 26),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    loc.translate('how_can_help'),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    loc.translate('contact_desc'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 13, color: Color(0xFF888888), height: 1.5),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            _buildLabel(loc.translate('full_name')),
            const SizedBox(height: 6),
            TextFormField(
              controller: _nameController,
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
              decoration: _inputDecoration(context, loc.translate('enter_name')),
              validator: (v) => v == null || v.trim().isEmpty ? loc.translate('err_name') : null,
            ),
            const SizedBox(height: 14),
            _buildLabel(loc.translate('email_address')),
            const SizedBox(height: 6),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
              decoration: _inputDecoration(context, loc.translate('enter_email')),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return loc.translate('err_email');
                if (!v.contains('@')) return loc.translate('err_valid_email');
                return null;
              },
            ),
            const SizedBox(height: 14),
            _buildLabel(loc.translate('subject')),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: _selectedSubject,
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
              dropdownColor: theme.cardTheme.color,
              decoration: _inputDecoration(context, loc.translate('select_topic')),
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFF888888)),
              items: subjects
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedSubject = v),
              validator: (v) => v == null ? loc.translate('err_subject') : null,
            ),
            const SizedBox(height: 14),
            _buildLabel(loc.translate('message')),
            const SizedBox(height: 6),
            TextFormField(
              controller: _messageController,
              maxLines: 5,
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
              decoration: _inputDecoration(context, loc.translate('message_hint')),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? loc.translate('err_message') : null,
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.send_rounded, size: 18),
                label: Text(
                  loc.translate('send_message'),
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF185FA5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, AppLocalizations loc) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: isDark ? Colors.green.withOpacity(0.1) : const Color(0xFFEAF3DE),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_outline_rounded,
                color: Color(0xFF3B6D11),
                size: 36,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              loc.translate('message_sent'),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              loc.translate('message_success_desc'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Color(0xFF888888), height: 1.6),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    _submitted = false;
                    _nameController.clear();
                    _emailController.clear();
                    _messageController.clear();
                    _selectedSubject = null;
                  });
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  side: BorderSide(color: isDark ? Colors.grey[700]! : const Color(0xFFE0E0E0), width: 0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  loc.translate('send_another'),
                  style: TextStyle(fontSize: 15, color: isDark ? Colors.white : Colors.black87),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Color(0xFF666666),
        letterSpacing: 0.2,
      ),
    );
  }

  InputDecoration _inputDecoration(BuildContext context, String hint) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      filled: true,
      fillColor: theme.cardTheme.color,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: isDark ? Colors.grey[800]! : const Color(0xFFE0E0E0), width: 0.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: isDark ? Colors.grey[800]! : const Color(0xFFE0E0E0), width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF185FA5), width: 1),
      ),
    );
  }
}
