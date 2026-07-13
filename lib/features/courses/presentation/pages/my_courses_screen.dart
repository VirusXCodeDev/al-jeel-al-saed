import 'package:flutter/material.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/images.dart';
import 'package:app/core/widgets/custom_app_bar.dart';

// ── Simple local model (replace with real API model later) ────────────────────

class MyCourseItem {
  final String id;
  final String title;
  final String? imageUrl;
  final String teacherName;
  final int hoursCount;
  final int lessonsCount;
  final double progress; // 0.0 – 1.0

  const MyCourseItem({
    required this.id,
    required this.title,
    this.imageUrl,
    required this.teacherName,
    required this.hoursCount,
    required this.lessonsCount,
    required this.progress,
  });
}

// ── Tab enum ──────────────────────────────────────────────────────────────────

enum _MyCourseTab { inProgress, completed }

// ── Screen ────────────────────────────────────────────────────────────────────

class MyCoursesScreen extends StatefulWidget {
  const MyCoursesScreen({super.key});

  @override
  State<MyCoursesScreen> createState() => _MyCoursesScreenState();
}

class _MyCoursesScreenState extends State<MyCoursesScreen> {
  _MyCourseTab _activeTab = _MyCourseTab.inProgress;

  // Placeholder data — wire to real API later
  static const _inProgress = [
    MyCourseItem(
      id: '1',
      title: 'مقدمة في الفيزياء الكمية وتطبيقاتها',
      teacherName: 'د. محمود عبدالله',
      hoursCount: 12,
      lessonsCount: 23,
      progress: 0.4,
    ),
    MyCourseItem(
      id: '2',
      title: 'مقدمة في الفيزياء الكمية وتطبيقاتها',
      teacherName: 'د. محمود عبدالله',
      hoursCount: 12,
      lessonsCount: 23,
      progress: 0.4,
    ),
  ];

  static const _completed = <MyCourseItem>[];

  List<MyCourseItem> get _activeCourses =>
      _activeTab == _MyCourseTab.inProgress ? _inProgress : _completed;

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: l.my_courses_title, showBack: false),
      body: Column(
        children: [
          // Subtitle
          Text(
            l.my_courses_subtitle,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 13,
              color: AppColors.descriptionColor,
            ),
          ),
          const SizedBox(height: 20),
          // Tab selector
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _TabSelector(
              activeTab: _activeTab,
              onChanged: (tab) => setState(() => _activeTab = tab),
            ),
          ),
          const SizedBox(height: 20),
          // Content
          Expanded(
            child: _activeCourses.isEmpty
                ? _EmptyState(
                    message: _activeTab == _MyCourseTab.inProgress
                        ? l.my_courses_empty_in_progress
                        : l.my_courses_empty_completed,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    itemCount: _activeCourses.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (_, i) =>
                        _CourseCard(course: _activeCourses[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Tab Selector ──────────────────────────────────────────────────────────────

class _TabSelector extends StatelessWidget {
  final _MyCourseTab activeTab;
  final ValueChanged<_MyCourseTab> onChanged;

  const _TabSelector({required this.activeTab, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.fillColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _TabItem(
            label: l.my_courses_in_progress,
            isActive: activeTab == _MyCourseTab.inProgress,
            onTap: () => onChanged(_MyCourseTab.inProgress),
          ),
          _TabItem(
            label: l.my_courses_completed,
            isActive: activeTab == _MyCourseTab.completed,
            onTap: () => onChanged(_MyCourseTab.completed),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: isActive ? AppColors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 13,
              fontWeight:
                  isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive
                  ? AppColors.textColor
                  : AppColors.descriptionColor,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Course Card ───────────────────────────────────────────────────────────────

class _CourseCard extends StatelessWidget {
  final MyCourseItem course;
  const _CourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final percent = (course.progress * 100).toInt();

    return GestureDetector(
      onTap: () => context.push(AppRoutes.courseDetails, extra: course.id),
      child: Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image — first child = RIGHT side in RTL
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(16),
              ),
              child: SizedBox(
                width: 120,
                child: course.imageUrl != null
                    ? Image.network(
                        course.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (ctx, err, st) => _placeholder(),
                      )
                    : _placeholder(),
              ),
            ),
            // Text — second child = LEFT side in RTL
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Title
                    Text(
                      course.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textColor,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Teacher name
                    Text(
                      course.teacherName,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 12,
                        color: AppColors.descriptionColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Stats + percentage in one row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // RIGHT in RTL → lessons
                        _StatChip(
                          icon: Icons.play_circle_outline_rounded,
                          label: '${course.lessonsCount}${l.my_courses_lessons_suffix}',
                        ),
                        // MIDDLE → hours
                        _StatChip(
                          icon: Icons.access_time_rounded,
                          label: '${course.hoursCount}${l.my_courses_hours_suffix}',
                        ),
                        // LEFT in RTL → percentage
                        Text(
                          '$percent %',
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Full-width progress bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: course.progress,
                        minHeight: 7,
                        backgroundColor: AppColors.fillColor,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.secondary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _placeholder() => Container(
        color: AppColors.splashBg,
        child: const Center(
          child: Icon(Icons.play_circle_outline_rounded,
              color: AppColors.primary, size: 36),
        ),
      );
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _StatChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.descriptionColor),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 11,
            color: AppColors.descriptionColor,
          ),
        ),
      ],
    );
  }
}

// ── Empty State ───────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  final String message;
  const _EmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            AppImages.emptyCourse,
            width: 220,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 20),
          Text(
            message,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.descriptionColor,
            ),
          ),
        ],
      ),
    );
  }
}
