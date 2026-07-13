import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/animated_entrance.dart';
import 'package:app/core/widgets/auth_logo_header.dart';

class AuthEntryScreen extends StatelessWidget {
  const AuthEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const AnimatedEntrance(
                child: AuthLogoHeader(size: 130),
              ),
              const SizedBox(height: 32),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 100),
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        l.auth_entry_welcome,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Center(
                      child: Text(
                        l.auth_entry_choose_method,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 14,
                          color: AppColors.descriptionColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 200),
                child: _EntryCard(
                  title: l.auth_entry_phone_title,
                  subtitle: l.auth_entry_phone_subtitle,
                  icon: Icons.phone_outlined,
                  iconBgColor: AppColors.fillSecondary,
                  iconColor: AppColors.secondary,
                  onTap: () => context.push(AppRoutes.phoneLogin),
                ),
              ),
              const SizedBox(height: 16),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 280),
                child: _EntryCard(
                  title: l.auth_entry_email_title,
                  subtitle: l.auth_entry_email_subtitle,
                  icon: Icons.email_outlined,
                  iconBgColor: const Color(0xFFEEF0FF),
                  iconColor: AppColors.primary,
                  onTap: () => context.push(AppRoutes.login),
                ),
              ),
              const SizedBox(height: 16),
              AnimatedEntrance(
                delay: const Duration(milliseconds: 360),
                child: _EntryCard(
                  title: l.auth_entry_register_title,
                  subtitle: l.auth_entry_register_subtitle,
                  icon: Icons.person_add_outlined,
                  iconBgColor: const Color(0xFFE8F5E9),
                  iconColor: const Color(0xFF43A047),
                  onTap: () => context.push(AppRoutes.accountType),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EntryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final VoidCallback onTap;

  const _EntryCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.strokeColor),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: iconBgColor,
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 12,
                      color: AppColors.descriptionColor,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.descriptionColor,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
