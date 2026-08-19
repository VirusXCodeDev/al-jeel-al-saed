import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/cubits/localization/localization_cubit.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/helpers/cache_helper.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/services/secure_storage_service.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/url_utils.dart';
import 'package:app/features/bus_tracking/presentation/cubit/bus_tracking_cubit.dart';
import 'package:app/features/bus_tracking/presentation/cubit/bus_tracking_state.dart';
class AccountScreen extends StatefulWidget {
  final bool isDriver;
  const AccountScreen({super.key, this.isDriver = false});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  String? _name;
  String _email = '';
  String? _imageUrl;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final secure = await SecureStorageService.getUserData();
    final cache = CacheHelper.getUserData();
    final data = secure ?? cache;
    if (mounted) {
      setState(() {
        _name = data?['name'] as String?;
        _email = data?['email'] as String? ?? '';
        _imageUrl = data?['image'] as String?;
      });
    }
  }

  Future<void> _logout() async {
    final l = S.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 32),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.logout_rounded,
                    size: 30, color: AppColors.secondary),
              ),
              const SizedBox(height: 16),
              Text(
                l.account_logout,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l.logout_confirm_body,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 13,
                  height: 1.6,
                  color: AppColors.descriptionColor,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.strokeColor),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        minimumSize: const Size(0, 46),
                      ),
                      child: Text(
                        l.common_cancel,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        minimumSize: const Size(0, 46),
                      ),
                      child: Text(
                        l.logout_confirm_action,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (confirmed != true || !mounted) return;
    await SecureStorageService.clearSession();
    await CacheHelper.clearUserData();
    if (mounted) context.go(AppRoutes.authEntry);
  }

  // ── Sections ─────────────────────────────────────────────────────────────

  List<_MenuSection> _buildSections(BuildContext context) {
    final l = S.of(context);

    final accountSection = _MenuSection(l.menu_section_account, [
      _MenuItem(
        l.menu_edit_profile,
        l.menu_edit_profile_sub,
        Icons.person_outline_rounded,
        onTap: () => context.push(AppRoutes.editProfile),
      ),
      _MenuItem(
        l.menu_account_settings,
        l.menu_account_settings_sub,
        Icons.settings_outlined,
        onTap: () => context.push(AppRoutes.accountSettings),
      ),
    ]);

    final commonTail = <_MenuSection>[
      _MenuSection(l.menu_section_support, [
        _MenuItem(l.menu_help, l.menu_help_sub, Icons.help_outline_rounded,
            onTap: () => context.push(AppRoutes.support)),
      ]),
      _MenuSection(l.menu_section_general, [
        _MenuItem(
          l.menu_language,
          context.watch<LocalizationCubit>().currentLanguage.nativeName,
          Icons.language_rounded,
          onTap: () => context.push(AppRoutes.language),
        ),
        _MenuItem(l.menu_about, l.menu_about_sub, Icons.info_outline_rounded),
        _MenuItem(
          l.menu_privacy,
          l.menu_privacy_sub,
          Icons.shield_outlined,
          onTap: () => context.push(AppRoutes.privacy),
        ),
        _MenuItem(
          l.menu_terms,
          '',
          Icons.description_outlined,
          onTap: () => context.push(AppRoutes.terms),
        ),
      ]),
    ];

    if (widget.isDriver) {
      return [
        accountSection,
        _MenuSection(l.menu_section_transport, [
          _MenuItem(l.menu_transport, l.menu_transport_sub,
              Icons.directions_bus_outlined),
          _MenuItem(l.menu_trips_history, l.menu_trips_history_sub,
              Icons.history_rounded),
        ]),
        ...commonTail,
      ];
    }

    return [
      accountSection,
      ...commonTail,
    ];
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      body: CustomScrollView(
        slivers: [
          // Floating app bar — hides on scroll down, returns on scroll up
          SliverAppBar(
            backgroundColor: const Color(0xFFF5F5FA),
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            floating: true,
            pinned: false,
            snap: false,
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: Text(
              S.of(context).account_title,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.textColor,
              ),
            ),
            // In RTL, actions appear on the LEFT side
            actions: [
              IconButton(
                icon: const Icon(Icons.ios_share_rounded,
                    color: AppColors.textColor, size: 20),
                onPressed: () {},
              ),
            ],
          ),

          // Content
          SliverToBoxAdapter(
            child: Column(
              children: [
                widget.isDriver
                    ? _ProfileCard(
                        name: _name ?? S.of(context).common_user_default,
                        email: _email,
                        imageUrl: _imageUrl,
                        isDriver: true,
                      )
                    : BlocBuilder<BusTrackingCubit, BusTrackingState>(
                        builder: (context, state) => _ProfileCard(
                          name: _name ?? S.of(context).common_user_default,
                          email: _email,
                          imageUrl: _imageUrl,
                          isDriver: false,
                          busNumber: switch (state) {
                            BusTrackingLive s => s.trip.busNumber,
                            BusTrackingNoActiveTrip s => s.busNumber,
                            _ => null,
                          },
                        ),
                      ),
                const SizedBox(height: 16),
                _StatsCard(isDriver: widget.isDriver),
                const SizedBox(height: 8),
                ..._buildSections(context).map((section) => _SectionGroup(section: section)),
                const SizedBox(height: 8),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _logout,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            AppColors.secondary.withValues(alpha: 0.1),
                        foregroundColor: AppColors.secondary,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(Icons.logout_rounded, size: 20),
                      label: Text(
                        S.of(context).account_logout,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24 + MediaQuery.of(context).padding.bottom),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Profile Card ──────────────────────────────────────────────────────────────

class _ProfileCard extends StatelessWidget {
  final String name;
  final String email;
  final String? imageUrl;
  final bool isDriver;
  final String? busNumber;

  const _ProfileCard({
    required this.name,
    required this.email,
    this.imageUrl,
    required this.isDriver,
    this.busNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2.5),
            ),
            child: ClipOval(
              child: imageUrl != null
                  ? Image.network(encodeUrl(imageUrl!), fit: BoxFit.cover)
                  : Container(
                      color: AppColors.splashBg,
                      child: const Icon(Icons.person_rounded,
                          color: AppColors.primary, size: 44),
                    ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            name,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.textColor,
            ),
          ),
          if (email.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              email,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 13,
                color: AppColors.descriptionColor,
              ),
            ),
          ],
          if (!isDriver && busNumber != null) ...[
            const SizedBox(height: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.splashBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.directions_bus_rounded,
                      color: AppColors.primary, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    S.of(context).driver_bus_number(busNumber!),
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Stats Card ────────────────────────────────────────────────────────────────

class _StatsCard extends StatelessWidget {
  final bool isDriver;
  const _StatsCard({required this.isDriver});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final stats = isDriver
        ? [('48', l.account_stat_trips), ('4.9', l.account_stat_driver_rating)]
        : [('156', l.account_stat_learning_hours), ('12', l.account_stat_courses_completed)];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(child: _StatItem(value: stats[0].$1, label: stats[0].$2)),
          Container(width: 1, height: 40, color: AppColors.strokeColor),
          Expanded(child: _StatItem(value: stats[1].$1, label: stats[1].$2)),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: AppColors.secondary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 12,
            color: AppColors.descriptionColor,
          ),
        ),
      ],
    );
  }
}

// ── Section Group ─────────────────────────────────────────────────────────────

class _SectionGroup extends StatelessWidget {
  final _MenuSection section;
  const _SectionGroup({required this.section});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            section.title,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.descriptionColor,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: List.generate(section.items.length, (i) {
                final item = section.items[i];
                final isLast = i == section.items.length - 1;
                return Column(
                  children: [
                    _MenuTile(item: item),
                    if (!isLast)
                      const Divider(
                        height: 1,
                        thickness: 0.5,
                        indent: 60,
                        endIndent: 16,
                        color: AppColors.strokeColor,
                      ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Menu Tile ─────────────────────────────────────────────────────────────────

class _MenuTile extends StatelessWidget {
  final _MenuItem item;
  const _MenuTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          // RTL: icon → right (first), text → middle, arrow → left (last)
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.splashBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(item.icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textColor,
                    ),
                  ),
                  if (item.subtitle.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 11,
                        color: AppColors.descriptionColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded, // in RTL → displays as <
              color: AppColors.strokeColor,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Data models ───────────────────────────────────────────────────────────────

class _MenuSection {
  final String title;
  final List<_MenuItem> items;
  const _MenuSection(this.title, this.items);
}

class _MenuItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback? onTap;
  const _MenuItem(this.title, this.subtitle, this.icon, {this.onTap});
}
