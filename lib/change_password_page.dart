import 'package:flutter/material.dart';
import 'app_localizations.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _showCurrent = false;
  bool _showNew = false;
  bool _showConfirm = false;
  bool _submitted = false;

  bool get _hasLen => _newController.text.length >= 8;
  bool get _hasUpper => _newController.text.contains(RegExp(r'[A-Z]'));
  bool get _hasNum => _newController.text.contains(RegExp(r'[0-9]'));
  bool get _hasSym => _newController.text.contains(RegExp(r'[^A-Za-z0-9]'));

  int get _strengthScore => [_hasLen, _hasUpper, _hasNum, _hasSym].where((e) => e).length;

  Color get _strengthColor {
    switch (_strengthScore) {
      case 1: return const Color(0xFFE24B4A);
      case 2: return const Color(0xFFEF9F27);
      case 3: return const Color(0xFFBA7517);
      case 4: return const Color(0xFF3B6D11);
      default: return const Color(0xFFE0E0E0);
    }
  }

  String _strengthLabel(AppLocalizations loc) {
    switch (_strengthScore) {
      case 1: return loc.translate('weak');
      case 2: return loc.translate('fair');
      case 3: return loc.translate('good');
      case 4: return loc.translate('strong');
      default: return '';
    }
  }

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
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
          loc.translate('change_password'),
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
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.blue.withOpacity(0.1) : const Color(0xFFE6F1FB),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(Icons.lock_outlined, color: Color(0xFF185FA5), size: 28),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    loc.translate('create_new_password'),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    loc.translate('password_diff_desc'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 13, color: Color(0xFF888888), height: 1.5),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            _buildLabel(loc.translate('current_password')),
            const SizedBox(height: 6),
            TextFormField(
              controller: _currentController,
              obscureText: !_showCurrent,
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
              decoration: _inputDecoration(
                context,
                loc.translate('enter_current_password'),
                suffixIcon: IconButton(
                  icon: Icon(
                    _showCurrent ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 20,
                    color: const Color(0xFF888888),
                  ),
                  onPressed: () => setState(() => _showCurrent = !_showCurrent),
                ),
              ),
              validator: (v) => v == null || v.trim().isEmpty ? loc.translate('err_enter_current') : null,
            ),
            const SizedBox(height: 16),
            _buildLabel(loc.translate('new_password')),
            const SizedBox(height: 6),
            TextFormField(
              controller: _newController,
              obscureText: !_showNew,
              onChanged: (_) => setState(() {}),
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
              decoration: _inputDecoration(
                context,
                loc.translate('enter_new_password'),
                suffixIcon: IconButton(
                  icon: Icon(
                    _showNew ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 20,
                    color: const Color(0xFF888888),
                  ),
                  onPressed: () => setState(() => _showNew = !_showNew),
                ),
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return loc.translate('err_enter_new');
                if (v.length < 8) return loc.translate('err_min_len');
                return null;
              },
            ),
            if (_newController.text.isNotEmpty) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: _strengthScore / 4,
                  minHeight: 4,
                  backgroundColor: isDark ? Colors.grey[800] : const Color(0xFFE0E0E0),
                  valueColor: AlwaysStoppedAnimation<Color>(_strengthColor),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                _strengthLabel(loc),
                style: TextStyle(fontSize: 11, color: _strengthColor, fontWeight: FontWeight.w500),
              ),
            ],
            const SizedBox(height: 10),
            _buildRule(context, loc.translate('rule_chars'), _hasLen),
            const SizedBox(height: 5),
            _buildRule(context, loc.translate('rule_upper'), _hasUpper),
            const SizedBox(height: 5),
            _buildRule(context, loc.translate('rule_num'), _hasNum),
            const SizedBox(height: 5),
            _buildRule(context, loc.translate('rule_sym'), _hasSym),
            const SizedBox(height: 16),
            _buildLabel(loc.translate('confirm_new_password')),
            const SizedBox(height: 6),
            TextFormField(
              controller: _confirmController,
              obscureText: !_showConfirm,
              onChanged: (_) => setState(() {}),
              style: TextStyle(color: isDark ? Colors.white : Colors.black87),
              decoration: _inputDecoration(
                context,
                loc.translate('reenter_new_password'),
                suffixIcon: IconButton(
                  icon: Icon(
                    _showConfirm ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 20,
                    color: const Color(0xFF888888),
                  ),
                  onPressed: () => setState(() => _showConfirm = !_showConfirm),
                ),
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return loc.translate('err_confirm');
                if (v != _newController.text) return loc.translate('err_match');
                return null;
              },
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.lock_rounded, size: 18),
                label: Text(
                  loc.translate('update_password'),
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF185FA5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
              child: const Icon(Icons.check_circle_outline_rounded, color: Color(0xFF3B6D11), size: 36),
            ),
            const SizedBox(height: 20),
            Text(
              loc.translate('password_updated'),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              loc.translate('password_success_desc'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Color(0xFF888888), height: 1.6),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  side: BorderSide(color: isDark ? Colors.grey[700]! : const Color(0xFFE0E0E0), width: 0.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  loc.translate('save'),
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
      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF666666), letterSpacing: 0.2),
    );
  }

  Widget _buildRule(BuildContext context, String text, bool active) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Icon(active ? Icons.check_circle_rounded : Icons.circle_outlined, size: 14, color: active ? const Color(0xFF3B6D11) : const Color(0xFFBBBBBB)),
        const SizedBox(width: 8),
        Text(text, style: TextStyle(fontSize: 12, color: active ? (isDark ? Colors.white70 : Colors.black87) : const Color(0xFF888888))),
      ],
    );
  }

  InputDecoration _inputDecoration(BuildContext context, String hint, {Widget? suffixIcon}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      filled: true,
      fillColor: theme.cardTheme.color,
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: isDark ? Colors.grey[800]! : const Color(0xFFE0E0E0), width: 0.5)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: isDark ? Colors.grey[800]! : const Color(0xFFE0E0E0), width: 0.5)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFF185FA5), width: 1)),
    );
  }
}
