import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/images.dart';
import 'package:app/core/widgets/custom_app_bar.dart';
import 'package:app/features/courses/data/models/enrolled_course_model.dart';
import 'package:app/features/courses/presentation/cubit/my_courses_cubit.dart';
import 'package:app/features/courses/presentation/cubit/my_courses_state.dart';
import 'package:cached_network_image/cached_network_image.dart';

const _kDummyCourses = [
  EnrolledCourseModel(
    accessId: '1', courseId: '', isActive: true,
    courseTitle: 'عنوان الكورس الأول يظهر هنا',
    teacherName: 'اسم المدرب يظهر هنا',
    totalLessons: 24, completedLessons: 16, progressPercent: 65,
  ),
  EnrolledCourseModel(
    accessId: '2', courseId: '', isActive: true,
    courseTitle: 'عنوان الكورس الثاني ويمتد لسطرين',
    teacherName: 'اسم المدرب الثاني',
    totalLessons: 18, completedLessons: 5, progressPercent: 30,
  ),
  EnrolledCourseModel(
    accessId: '3', courseId: '', isActive: true,
    courseTitle: 'عنوان الكورس الثالث',
    teacherName: 'اسم المدرب',
    totalLessons: 30, completedLessons: 26, progressPercent: 85,
  ),
  EnrolledCourseModel(
    accessId: '4', courseId: '', isActive: true,
    courseTitle: 'عنوان الكورس الرابع',
    teacherName: 'اسم المدرب الرابع',
    totalLessons: 20, completedLessons: 9, progressPercent: 45,
  ),
];

enum _MyCourseTab { inProgress, completed }

class MyCoursesScreen extends StatefulWidget {
  const MyCoursesScreen({super.key});

  @override
  State<MyCoursesScreen> createState() => _MyCoursesScreenState();
}

class _MyCoursesScreenState extends State<MyCoursesScreen> {
  _MyCourseTab _activeTab = _MyCourseTab.inProgress;

  @override
  void initState() {
    super.initState();
    context.read<MyCoursesCubit>().fetchMyCourses();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: l.my_courses_title, showBack: false),
      body: Column(
        children: [
          Text(
            l.my_courses_subtitle,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 13,
              color: AppColors.descriptionColor,
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _TabSelector(
              activeTab: _activeTab,
              onChanged: (tab) => setState(() => _activeTab = tab),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: BlocBuilder<MyCoursesCubit, MyCoursesState>(
              builder: (context, state) {
                if (state is MyCoursesError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.message,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 14,
                            color: AppColors.descriptionColor,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextButton(
                          onPressed: () =>
                              context.read<MyCoursesCubit>().fetchMyCourses(),
                          child: const Text(
                            'إعادة المحاولة',
                            style: TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final isLoading =
                    state is MyCoursesInitial || state is MyCoursesLoading;

                final courses = isLoading
                    ? _kDummyCourses
                    : (state as MyCoursesLoaded)
                        .courses
                        .where(
                          _activeTab == _MyCourseTab.inProgress
                              ? (c) => c.progressPercent < 100
                              : (c) => c.progressPercent >= 100,
                        )
                        .toList();

                if (!isLoading && courses.isEmpty) {
                  return _EmptyState(
                    message: _activeTab == _MyCourseTab.inProgress
                        ? l.my_courses_empty_in_progress
                        : l.my_courses_empty_completed,
                  );
                }

                return Skeletonizer(
                  enabled: isLoading,
                  child: ListView.separated(
                    padding: EdgeInsets.fromLTRB(
                        20, 0, 20, 24 + MediaQuery.of(context).padding.bottom),
                    itemCount: courses.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (_, i) => _CourseCard(course: courses[i]),
                  ),
                );
              },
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
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color:
                  isActive ? AppColors.textColor : AppColors.descriptionColor,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Course Card ───────────────────────────────────────────────────────────────

class _CourseCard extends StatelessWidget {
  final EnrolledCourseModel course;
  const _CourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final percent = course.progressPercent.toInt();
    final progress = (course.progressPercent / 100).clamp(0.0, 1.0);

    return GestureDetector(
      onTap: () => context.push(AppRoutes.courseDetails, extra: course.courseId),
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
              ClipRRect(
                borderRadius: const BorderRadius.horizontal(
                  right: Radius.circular(16),
                ),
                child: SizedBox(
                  width: 120,
                  child: course.courseImage != null
                      ? CachedNetworkImage(
                          imageUrl: course.courseImage!,
                          fit: BoxFit.cover,
                          errorWidget: (_, _, _) => _placeholder(),
                          placeholder: (_, _) => _placeholder(),
                        )
                      : _placeholder(),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        course.courseTitle,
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
                      if (course.teacherName != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          course.teacherName!,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 12,
                            color: AppColors.descriptionColor,
                          ),
                        ),
                      ],
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _StatChip(
                            icon: Icons.play_circle_outline_rounded,
                            label:
                                '${course.totalLessons}${l.my_courses_lessons_suffix}',
                          ),
                          _StatChip(
                            icon: Icons.check_circle_outline_rounded,
                            label: '${course.completedLessons} مكتمل',
                          ),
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
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: progress,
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
