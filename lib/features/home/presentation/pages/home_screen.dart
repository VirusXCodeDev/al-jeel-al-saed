import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/database/accounts_database.dart';
import 'package:app/core/helpers/cache_helper.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/services/biometric_service.dart';
import 'package:app/core/services/secure_storage_service.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/images.dart';
import 'package:app/features/account/presentation/pages/account_screen.dart';
import 'package:app/features/courses/data/datasources/courses_remote_datasource.dart';
import 'package:app/features/courses/presentation/pages/my_courses_screen.dart';
import 'package:app/features/courses/data/models/course_model.dart';
import 'package:app/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:app/features/courses/presentation/cubit/courses_state.dart';
import 'package:app/features/notifications/data/datasources/notifications_remote_datasource.dart';
import 'package:app/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:app/features/notifications/presentation/cubit/notifications_state.dart';

// ── Home Screen (Shell with bottom nav) ──────────────────────────────────────

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String? _userName;
  String? _userImage;
  bool _isDriver = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _checkPendingBiometricSetup(),
    );
  }

  Future<void> _checkPendingBiometricSetup() async {
    final password = await SecureStorageService.getPendingBiometricPassword();
    if (password == null || !mounted) return;
    await SecureStorageService.clearPendingBiometricPassword();
    final email =
        CacheHelper.getUserData()?['email'] as String? ?? '';
    if (email.isEmpty || !mounted) return;
    await _showBiometricSetupDialog(email, password);
  }

  Future<void> _showBiometricSetupDialog(
      String email, String password) async {
    final enable = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const _BiometricSetupDialog(),
    );
    if (!mounted || enable != true) return;

    final messenger = ScaffoldMessenger.of(context);
    final authReason = S.of(context).home_biometric_auth_reason;
    final ok = await BiometricService.authenticate(
      reason: authReason,
      onError: (msg) => messenger.showSnackBar(
        SnackBar(content: Text(msg), backgroundColor: AppColors.error),
      ),
    );
    if (!mounted || !ok) return;

    await BiometricService.setEnabled(true);
    await SecureStorageService.saveBiometricPassword(email, password);
    final userData = CacheHelper.getUserData();
    await AccountsDatabase.saveAccount(SavedAccount(
      email: email,
      name: userData?['name'] as String?,
      avatarUrl: userData?['image'] as String?,
      role: userData?['role'] as String?,
      lastUsedAt: DateTime.now().millisecondsSinceEpoch,
    ));
  }

  Future<void> _loadUserData() async {
    final userData = CacheHelper.getUserData();
    final role =
        await SecureStorageService.getRole() ?? userData?['role'] as String?;
    if (mounted) {
      setState(() {
        _userName = userData?['name'] as String?;
        _userImage = userData?['image'] as String?;
        _isDriver = (role ?? '').toUpperCase() == 'DRIVER';
      });
    }
  }

  List<_NavItem> _buildNavItems(BuildContext context) {
    final l = S.of(context);
    return _isDriver
        ? [
            _NavItem(l.home_nav_home, svgPath: AppImages.navHome),
            _NavItem(l.home_nav_trips, fallbackIcon: Icons.route_rounded),
            _NavItem(l.home_nav_account, svgPath: AppImages.navProfile),
          ]
        : [
            _NavItem(l.home_nav_home, svgPath: AppImages.navHome),
            _NavItem(l.home_nav_my_courses, svgPath: AppImages.navCourses),
            _NavItem(l.home_nav_explore, svgPath: AppImages.navExplore),
            _NavItem(l.home_nav_account, svgPath: AppImages.navProfile),
          ];
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          NotificationsCubit(NotificationsRemoteDatasource(ApiService()))
            ..fetchNotifications(),
      child: _HomeScaffold(
        currentIndex: _currentIndex,
        userName: _userName ?? S.of(context).common_user_default,
        userImage: _userImage,
        isDriver: _isDriver,
        navItems: _buildNavItems(context),
        onNavTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

class _HomeScaffold extends StatelessWidget {
  final int currentIndex;
  final String userName;
  final String? userImage;
  final bool isDriver;
  final List<_NavItem> navItems;
  final ValueChanged<int> onNavTap;

  const _HomeScaffold({
    required this.currentIndex,
    required this.userName,
    this.userImage,
    required this.isDriver,
    required this.navItems,
    required this.onNavTap,
  });

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: currentIndex,
        children: isDriver
            ? [
                BlocProvider(
                  create: (_) => CoursesCubit(
                    CoursesRemoteDatasource(ApiService()),
                  )..fetchCourses(),
                  child: _HomeBody(userName: userName, userImage: userImage),
                ),
                _PlaceholderPage(title: l.home_nav_trips, icon: Icons.route_rounded),
                AccountScreen(isDriver: true),
              ]
            : [
                BlocProvider(
                  create: (_) => CoursesCubit(
                    CoursesRemoteDatasource(ApiService()),
                  )..fetchCourses(),
                  child: _HomeBody(userName: userName, userImage: userImage),
                ),
                const MyCoursesScreen(),
                _PlaceholderPage(title: l.home_nav_explore, icon: Icons.explore_rounded),
                const AccountScreen(isDriver: false),
              ],
      ),
      bottomNavigationBar: _BottomNavBar(
        items: navItems,
        currentIndex: currentIndex,
        onTap: onNavTap,
      ),
    );
  }
}

// ── Bottom Nav Bar ────────────────────────────────────────────────────────────

class _NavItem {
  final String label;
  final String? svgPath;
  final IconData fallbackIcon;

  const _NavItem(this.label, {this.svgPath, this.fallbackIcon = Icons.circle});
}

class _BottomNavBar extends StatelessWidget {
  final List<_NavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _BottomNavBar({
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 28,
            spreadRadius: 0,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: List.generate(items.length, (i) {
              final item = items[i];
              final isActive = i == currentIndex;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onTap(i),
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Active indicator line
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 280),
                        curve: Curves.easeInOut,
                        height: 3,
                        width: isActive ? 32 : 0,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildIcon(item, isActive),
                      const SizedBox(height: 5),
                      // Animated label
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        style: TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 11,
                          fontWeight:
                              isActive ? FontWeight.w700 : FontWeight.w400,
                          color: isActive
                              ? AppColors.primary
                              : AppColors.descriptionColor,
                        ),
                        child: Text(item.label),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(_NavItem item, bool isActive) {
    final color =
        isActive ? AppColors.primary : AppColors.descriptionColor;
    if (item.svgPath != null) {
      return SvgPicture.asset(
        item.svgPath!,
        width: 22,
        height: 22,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );
    }
    return Icon(item.fallbackIcon, size: 22, color: color);
  }
}

// ── Placeholder for tabs not yet built ───────────────────────────────────────

class _PlaceholderPage extends StatelessWidget {
  final String title;
  final IconData icon;
  const _PlaceholderPage({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: AppColors.strokeColor),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.descriptionColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Home Body (student home content) ─────────────────────────────────────────

class _HomeBody extends StatelessWidget {
  final String userName;
  final String? userImage;
  const _HomeBody({required this.userName, this.userImage});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeaderSection(userName: userName, userImage: userImage),
            const SizedBox(height: 20),
            const _SearchBar(),
            const SizedBox(height: 24),
            _SectionHeader(
              title: l.home_subjects_section,
              showViewAll: true,
              onViewAll: () => context.push(AppRoutes.subjects),
            ),
            const SizedBox(height: 12),
            const _SubjectChips(),
            const SizedBox(height: 24),
            _SectionHeader(title: l.home_today_trip),
            const SizedBox(height: 12),
            const _BusCard(),
            const SizedBox(height: 24),
            _SectionHeader(
              title: l.home_suggested_courses,
              showViewAll: true,
              onViewAll: () => context.push(AppRoutes.courses),
            ),
            const SizedBox(height: 12),
            const _SuggestedCoursesGrid(),
          ],
        ),
      ),
    );
  }
}

// ── Header ────────────────────────────────────────────────────────────────────

class _HeaderSection extends StatelessWidget {
  final String userName;
  final String? userImage;

  const _HeaderSection({required this.userName, this.userImage});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          _UserAvatar(imageUrl: userImage),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.home_greeting,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 14,
                    color: AppColors.descriptionColor,
                  ),
                ),
                Text(
                  userName,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textColor,
                  ),
                ),
                Text(
                  l.home_learning_prompt,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 11,
                    color: AppColors.descriptionColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (ctx, state) {
              final count =
                  state is NotificationsLoaded ? state.unreadCount : 0;
              return GestureDetector(
                onTap: () => ctx.push(AppRoutes.notifications),
                child: _IconBadge(
                  icon: Icons.notifications_outlined,
                  badge: count,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  final IconData icon;
  final int badge;
  const _IconBadge({required this.icon, required this.badge});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: AppColors.textColor, size: 22),
        ),
        if (badge > 0)
          Positioned(
            top: -4,
            right: -4,
            child: Container(
              width: 18,
              height: 18,
              decoration: const BoxDecoration(
                color: AppColors.secondary,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                '$badge',
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _UserAvatar extends StatelessWidget {
  final String? imageUrl;
  const _UserAvatar({this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      child: ClipOval(
        child: imageUrl != null
            ? Image.network(imageUrl!, fit: BoxFit.cover)
            : Container(
                color: AppColors.splashBg,
                child: const Icon(
                  Icons.person_rounded,
                  color: AppColors.primary,
                  size: 28,
                ),
              ),
      ),
    );
  }
}

// ── Search ────────────────────────────────────────────────────────────────────

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            const Icon(Icons.search_rounded,
                color: AppColors.descriptionColor, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l.home_search_placeholder,
                textAlign: TextAlign.start,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 14,
                  color: AppColors.descriptionColor,
                ),
              ),
            ),
            const VerticalDivider(
                width: 1, thickness: 1, color: AppColors.strokeColor),
            const SizedBox(width: 12),
            const Icon(Icons.tune_rounded, color: AppColors.primary, size: 22),
            const SizedBox(width: 14),
          ],
        ),
      ),
    );
  }
}

// ── Section Header ────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  final bool showViewAll;
  final VoidCallback? onViewAll;

  const _SectionHeader({
    required this.title,
    this.showViewAll = false,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textColor,
            ),
          ),
          if (showViewAll)
            GestureDetector(
              onTap: onViewAll,
              child: Text(
                S.of(context).common_view_all,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
            )
          else
            const SizedBox.shrink(),
        ],
      ),
    );
  }
}

// ── Subject Chips ─────────────────────────────────────────────────────────────

class _SubjectChips extends StatelessWidget {
  const _SubjectChips();

  List<(IconData, String)> _buildSubjects(S l) => [
    (Icons.calculate_outlined, l.subjects_math),
    (Icons.science_outlined, l.subjects_science),
    (Icons.translate_rounded, l.subjects_english),
  ];

  @override
  Widget build(BuildContext context) {
    final subjects = _buildSubjects(S.of(context));
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: subjects.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final s = subjects[i];
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.strokeColor),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(s.$1, color: AppColors.primary, size: 18),
                const SizedBox(width: 8),
                Text(
                  s.$2,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ── Bus Card ──────────────────────────────────────────────────────────────────

class _BusCard extends StatelessWidget {
  const _BusCard();

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: const BorderDirectional(
            start: BorderSide(color: AppColors.primary, width: 4),
          ),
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
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.splashBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.directions_bus_rounded,
                  color: AppColors.secondary, size: 26),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.home_bus_title,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  RichText(
                    text: TextSpan(
                      text: l.home_bus_eta_prefix,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 12,
                        color: AppColors.descriptionColor,
                      ),
                      children: const [
                        TextSpan(
                          text: '15 دقيقة',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.strokeColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                l.home_track_trip,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Suggested Courses Grid ────────────────────────────────────────────────────

class _SuggestedCoursesGrid extends StatelessWidget {
  const _SuggestedCoursesGrid();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoursesCubit, CoursesState>(
      builder: (context, state) {
        if (state is CoursesError) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 13,
                    color: AppColors.descriptionColor,
                  ),
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: () =>
                      context.read<CoursesCubit>().fetchCourses(),
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: Text(
                    S.of(context).common_retry,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        final courses = state is CoursesLoaded ? state.courses : <CourseModel>[];
        final isLoading = state is CoursesLoading || state is CoursesInitial;
        final count = isLoading ? 4 : courses.length.clamp(0, 4);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: count,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, i) {
              if (isLoading) return const _CourseCardSkeleton();
              return _CourseCard(course: courses[i]);
            },
          ),
        );
      },
    );
  }
}

class _CourseCard extends StatelessWidget {
  final CourseModel course;
  const _CourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(AppRoutes.courseDetails, extra: course.id),
      child: Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: course.image != null
                ? Image.network(
                    course.image!,
                    height: 110,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => _coursePlaceholder(),
                  )
                : _coursePlaceholder(),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.title,
                    textAlign: TextAlign.start,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textColor,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 11,
                        backgroundColor: AppColors.splashBg,
                        backgroundImage: course.teacher?.image != null
                            ? NetworkImage(course.teacher!.image!)
                            : null,
                        child: course.teacher?.image == null
                            ? const Icon(Icons.person_rounded,
                                color: AppColors.primary, size: 13)
                            : null,
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          course.teacher?.name ?? '—',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 10,
                            color: AppColors.descriptionColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  if (course.ratingAvg > 0)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star_rounded,
                            color: AppColors.secondary, size: 14),
                        const SizedBox(width: 3),
                        Text(
                          course.ratingAvg.toStringAsFixed(1),
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        course.isFree ? S.of(context).common_free : '${course.price} ر.س',
                        style: TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: course.isFree
                              ? Colors.green
                              : AppColors.primary,
                        ),
                      ),
                      const Icon(Icons.bookmark_border_rounded,
                          color: AppColors.descriptionColor, size: 18),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _coursePlaceholder() => Container(
        height: 110,
        width: double.infinity,
        color: AppColors.splashBg,
        child: const Icon(Icons.play_circle_outline_rounded,
            color: AppColors.primary, size: 40),
      );
}

class _CourseCardSkeleton extends StatelessWidget {
  const _CourseCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: Container(height: 110, color: AppColors.fillColor),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _shimmer(height: 12, width: double.infinity),
                const SizedBox(height: 6),
                _shimmer(height: 12, width: 100),
                const SizedBox(height: 12),
                _shimmer(height: 10, width: 60),
                const SizedBox(height: 8),
                _shimmer(height: 12, width: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _shimmer({required double height, required double width}) =>
      Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: AppColors.fillColor,
          borderRadius: BorderRadius.circular(6),
        ),
      );
}

// ── Biometric Setup Dialog ────────────────────────────────────────────────────

class _BiometricSetupDialog extends StatelessWidget {
  const _BiometricSetupDialog();

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Logo banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28),
              decoration: BoxDecoration(
                color: AppColors.splashBg,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                children: [
                  Image.asset(AppImages.logo, height: 80),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _BiometricChip(
                        icon: Icons.fingerprint_rounded,
                        label: l.home_biometric_fingerprint,
                      ),
                      const SizedBox(width: 10),
                      _BiometricChip(
                        icon: Icons.face_rounded,
                        label: l.home_biometric_faceid,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
              child: Column(
                children: [
                  Text(
                    l.home_biometric_title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l.home_biometric_description,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 13,
                      height: 1.7,
                      color: AppColors.descriptionColor,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.of(context).pop(true),
                      icon: const Icon(Icons.fingerprint_rounded, size: 20),
                      label: Text(
                        l.home_biometric_enable,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: Text(
                        l.home_biometric_later,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.descriptionColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BiometricChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _BiometricChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.12),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.primary, size: 16),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
