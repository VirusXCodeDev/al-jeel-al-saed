import 'package:flutter/material.dart';
import 'package:app/core/database/accounts_database.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/url_utils.dart';

class AccountPickerSheet extends StatelessWidget {
  final List<SavedAccount> accounts;
  const AccountPickerSheet({super.key, required this.accounts});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 36),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.strokeColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l.account_picker_title,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l.account_picker_subtitle,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 13,
              color: AppColors.descriptionColor,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.strokeColor, width: 0.8),
            ),
            child: Column(
              children: List.generate(accounts.length, (i) {
                final acc = accounts[i];
                final isLast = i == accounts.length - 1;
                return Column(
                  children: [
                    _AccountTile(
                      account: acc,
                      onTap: () => Navigator.of(context).pop(acc),
                    ),
                    if (!isLast)
                      const Divider(
                        height: 1,
                        thickness: 0.5,
                        indent: 72,
                        endIndent: 16,
                        color: AppColors.strokeColor,
                      ),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(null),
              child: Text(
                l.common_cancel,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.descriptionColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountTile extends StatelessWidget {
  final SavedAccount account;
  final VoidCallback onTap;
  const _AccountTile({required this.account, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            // Avatar
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.splashBg,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.25),
                  width: 1.5,
                ),
              ),
              child: account.avatarUrl != null
                  ? ClipOval(
                      child: Image.network(encodeUrl(account.avatarUrl!), fit: BoxFit.cover),
                    )
                  : const Icon(Icons.person_rounded,
                      color: AppColors.primary, size: 22),
            ),
            const SizedBox(width: 14),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (account.name != null && account.name!.isNotEmpty)
                    Text(
                      account.name!,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textColor,
                      ),
                    ),
                  Text(
                    account.email,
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
              Icons.arrow_back_ios_new_rounded,
              color: AppColors.strokeColor,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}
