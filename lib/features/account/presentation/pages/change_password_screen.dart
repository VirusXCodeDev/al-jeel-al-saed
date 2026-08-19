import 'package:flutter/material.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/custom_app_bar.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentCtrl = TextEditingController();
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  double _strength = 0;

  @override
  void initState() {
    super.initState();
    _newCtrl.addListener(_updateStrength);
  }

  void _updateStrength() {
    final p = _newCtrl.text;
    double s = 0;
    if (p.length >= 8) s += 0.25;
    if (p.contains(RegExp(r'[A-Z]'))) s += 0.25;
    if (p.contains(RegExp(r'[0-9]'))) s += 0.25;
    if (p.contains(RegExp(r'[^A-Za-z0-9]'))) s += 0.25;
    setState(() => _strength = s);
  }

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Color get _strengthColor {
    if (_strength <= 0.25) return AppColors.error;
    if (_strength <= 0.5) return AppColors.secondary;
    if (_strength <= 0.75) return const Color(0xFF4CAF50);
    return AppColors.success;
  }

  String _getStrengthLabel(S l) {
    if (_strength <= 0.25) return l.change_password_weak;
    if (_strength <= 0.5) return l.change_password_medium;
    if (_strength <= 0.75) return l.change_password_good;
    return l.change_password_strong;
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: l.change_password_title),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
              24, 24, 24, 24 + MediaQuery.of(context).padding.bottom),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PasswordField(
                label: l.change_password_current_label,
                controller: _currentCtrl,
                validator: (v) =>
                    (v == null || v.isEmpty) ? l.common_required : null,
              ),
              const SizedBox(height: 20),
              _PasswordField(
                label: l.change_password_new_label,
                controller: _newCtrl,
                validator: (v) =>
                    (v == null || v.length < 8) ? l.change_password_min_length : null,
              ),

              // Strength indicator
              if (_newCtrl.text.isNotEmpty) ...[
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: _strength,
                    minHeight: 6,
                    backgroundColor: AppColors.fillColor,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(_strengthColor),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l.change_password_strength,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 11,
                        color: AppColors.descriptionColor,
                      ),
                    ),
                    Text(
                      _getStrengthLabel(l),
                      style: TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _strengthColor,
                      ),
                    ),
                  ],
                ),
              ],

              const SizedBox(height: 20),
              _PasswordField(
                label: l.change_password_confirm_label,
                controller: _confirmCtrl,
                validator: (v) => v != _newCtrl.text
                    ? l.change_password_mismatch
                    : null,
              ),
              const SizedBox(height: 36),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // TODO: call change password API
                    }
                  },
                  child: Text(
                    l.common_save,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PasswordField extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const _PasswordField({
    required this.label,
    required this.controller,
    this.validator,
  });

  @override
  State<_PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<_PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textColor,
            )),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          obscureText: _obscure,
          validator: widget.validator,
          style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 14,
              color: AppColors.textColor),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            filled: true,
            fillColor: AppColors.fillColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                _obscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.descriptionColor,
                size: 20,
              ),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),
        ),
      ],
    );
  }
}
