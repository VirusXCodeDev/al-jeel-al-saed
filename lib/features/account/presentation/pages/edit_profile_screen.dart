import 'package:flutter/material.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/helpers/cache_helper.dart';
import 'package:app/core/services/secure_storage_service.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/url_utils.dart';
import 'package:app/core/widgets/custom_app_bar.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _schoolCtrl = TextEditingController();
  String? _imageUrl;
  int _gradeIndex = 1; // default: Grade 11

  List<String> _buildGrades(S l) => [
    l.edit_profile_grade_10,
    l.edit_profile_grade_11,
    l.edit_profile_grade_12,
    l.edit_profile_grade_7,
    l.edit_profile_grade_8,
    l.edit_profile_grade_9,
  ];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final secure = await SecureStorageService.getUserData();
    final data = secure ?? CacheHelper.getUserData();
    if (mounted && data != null) {
      setState(() {
        _nameCtrl.text = data['name'] as String? ?? '';
        _emailCtrl.text = data['email'] as String? ?? '';
        _phoneCtrl.text = data['phoneNumber'] as String? ?? '';
        _imageUrl = data['image'] as String?;
      });
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _schoolCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final grades = _buildGrades(l);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: l.edit_profile_title),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
              24, 24, 24, 24 + MediaQuery.of(context).padding.bottom),
          child: Column(
            children: [
              // Avatar
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: AppColors.primary, width: 2.5),
                    ),
                    child: ClipOval(
                      child: _imageUrl != null
                          ? Image.network(encodeUrl(_imageUrl!), fit: BoxFit.cover)
                          : Container(
                              color: AppColors.splashBg,
                              child: const Icon(Icons.person_rounded,
                                  color: AppColors.primary, size: 44),
                            ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    child: Container(
                      width: 26,
                      height: 26,
                      decoration: const BoxDecoration(
                          color: AppColors.primary, shape: BoxShape.circle),
                      child: const Icon(Icons.camera_alt_rounded,
                          color: AppColors.white, size: 14),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              _FormField(
                label: l.edit_profile_full_name_label,
                controller: _nameCtrl,
                hint: l.edit_profile_full_name_hint,
              ),
              const SizedBox(height: 16),
              _FormField(
                label: l.edit_profile_email_label,
                controller: _emailCtrl,
                hint: l.edit_profile_email_hint,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              _FormField(
                label: l.edit_profile_phone_label,
                controller: _phoneCtrl,
                hint: '+966 12 345 6789',
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),

              // Grade dropdown
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.edit_profile_grade_label,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textColor,
                      )),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<int>(
                    value: _gradeIndex,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      filled: true,
                      fillColor: AppColors.fillColor,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 14,
                      color: AppColors.textColor,
                    ),
                    items: List.generate(
                      grades.length,
                      (i) => DropdownMenuItem(
                        value: i,
                        child: Text(grades[i],
                            style: const TextStyle(
                                fontFamily: AppConstants.fontFamily)),
                      ),
                    ),
                    onChanged: (v) =>
                        setState(() => _gradeIndex = v ?? _gradeIndex),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _FormField(
                label: l.edit_profile_school_label,
                controller: _schoolCtrl,
                hint: l.edit_profile_school_hint,
                suffixIcon: const Icon(Icons.search_rounded,
                    color: AppColors.descriptionColor, size: 20),
              ),
              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // TODO: call update API
                    }
                  },
                  child: Text(l.edit_profile_save,
                      style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 16,
                          fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final Widget? suffixIcon;

  const _FormField({
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textColor,
            )),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          textAlign: TextAlign.start,
          style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 14,
              color: AppColors.textColor),
          decoration: InputDecoration(
            hintText: hint,
            suffixIcon: suffixIcon,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            filled: true,
            fillColor: AppColors.fillColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
