import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/features/courses/data/datasources/courses_remote_datasource.dart';
import 'package:app/features/courses/data/models/chapter_model.dart';
import 'package:app/features/courses/data/models/course_details_model.dart';
import '../cubit/chapters_cubit.dart';
import '../cubit/chapters_state.dart';
import '../cubit/course_details_cubit.dart';
import '../cubit/course_details_state.dart';

// ── Entry point ───────────────────────────────────────────────────────────────

class CourseDetailsScreen extends StatelessWidget {
  final String courseId;

  const CourseDetailsScreen({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => CourseDetailsCubit(CoursesRemoteDatasource(ApiService()))
            ..fetchDetails(courseId),
        ),
        BlocProvider(
          create: (_) => ChaptersCubit(CoursesRemoteDatasource(ApiService()))
            ..fetchChapters(courseId),
        ),
      ],
      child: _CourseDetailsView(courseId: courseId),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

enum _Tab { overview, curriculum, reviews }

class _CourseDetailsView extends StatefulWidget {
  final String courseId;
  const _CourseDetailsView({required this.courseId});

  @override
  State<_CourseDetailsView> createState() => _CourseDetailsViewState();
}

class _CourseDetailsViewState extends State<_CourseDetailsView> {
  _Tab _tab = _Tab.overview;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CourseDetailsCubit, CourseDetailsState>(
      builder: (context, state) {
        if (state is CourseDetailsLoading || state is CourseDetailsInitial) {
          return _LoadingScreen(onBack: () => Navigator.of(context).pop());
        }
        if (state is CourseDetailsError) {
          return _ErrorScreen(
            message: state.message,
            onBack: () => Navigator.of(context).pop(),
            onRetry: () => context
                .read<CourseDetailsCubit>()
                .fetchDetails(widget.courseId),
          );
        }
        if (state is CourseDetailsLoaded) {
          return _LoadedScreen(
            course: state.course,
            activeTab: _tab,
            onTabChanged: (t) => setState(() => _tab = t),
            onBack: () => Navigator.of(context).pop(),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

// ── Loaded screen ─────────────────────────────────────────────────────────────

class _LoadedScreen extends StatelessWidget {
  final CourseDetailsModel course;
  final _Tab activeTab;
  final ValueChanged<_Tab> onTabChanged;
  final VoidCallback onBack;

  const _LoadedScreen({
    required this.course,
    required this.activeTab,
    required this.onTabChanged,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
            // ── Blue header — scrolls away naturally ──
            SliverToBoxAdapter(
              child: ColoredBox(
                color: AppColors.primary,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: MediaQuery.of(context).padding.top),
                    _TopActions(onBack: onBack),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _VideoThumbnail(
                        imageUrl: course.image,
                        videoUrl: course.introVideo,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              course.title,
                              style: const TextStyle(
                                fontFamily: AppConstants.fontFamily,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                height: 1.3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          _PriceTag(course: course),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (course.teacher?.name != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          course.teacher!.name!,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: _StatsRow(course: course),
                    ),
                    const SizedBox(height: 28),
                  ],
                ),
              ),
            ),
            // ── Tab bar — sticks at top once header scrolls away ──
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabBarDelegate(
                activeTab: activeTab,
                onTabChanged: onTabChanged,
              ),
            ),
            // ── White content area — fills remaining viewport ──
            SliverFillRemaining(
              hasScrollBody: false,
              child: ColoredBox(
                color: AppColors.background,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                  child: _TabContent(course: course, activeTab: activeTab),
                ),
              ),
            ),
          ],
        ),
    );
  }
}

// ── Tab bar sliver delegate ───────────────────────────────────────────────────

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final _Tab activeTab;
  final ValueChanged<_Tab> onTabChanged;

  const _TabBarDelegate({
    required this.activeTab,
    required this.onTabChanged,
  });

  static const double _height = 68.0;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: overlapsContent
            ? BorderRadius.zero
            : const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: overlapsContent
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.07),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: _TabSelector(activeTab: activeTab, onChanged: onTabChanged),
    );
  }

  @override
  bool shouldRebuild(_TabBarDelegate old) => old.activeTab != activeTab;
}

// ── Loading screen ────────────────────────────────────────────────────────────

class _LoadingScreen extends StatelessWidget {
  final VoidCallback onBack;
  const _LoadingScreen({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                _TopActions(onBack: onBack),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: const AspectRatio(
                      aspectRatio: 16 / 9,
                      child: ColoredBox(color: Colors.black26),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Shimmer(height: 22, width: 200),
                      SizedBox(height: 10),
                      _Shimmer(height: 14, width: 140),
                      SizedBox(height: 14),
                      Row(
                        children: [
                          _Shimmer(height: 12, width: 60),
                          SizedBox(width: 16),
                          _Shimmer(height: 12, width: 80),
                          SizedBox(width: 16),
                          _Shimmer(height: 12, width: 60),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Error screen ──────────────────────────────────────────────────────────────

class _ErrorScreen extends StatelessWidget {
  final String message;
  final VoidCallback onBack;
  final VoidCallback onRetry;
  const _ErrorScreen(
      {required this.message, required this.onBack, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        children: [
          SafeArea(bottom: false, child: _TopActions(onBack: onBack)),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline_rounded,
                          size: 56, color: AppColors.descriptionColor),
                      const SizedBox(height: 16),
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 14,
                          height: 1.6,
                          color: AppColors.descriptionColor,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: onRetry,
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: Text(
                          S.of(context).common_retry,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Shared header ─────────────────────────────────────────────────────────────

class _TopActions extends StatelessWidget {
  final VoidCallback onBack;
  const _TopActions({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Align(
        alignment: Alignment.centerRight,
        child: _CircleAction(
          icon: Icons.arrow_back_ios_new_rounded,
          onTap: onBack,
        ),
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleAction({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.18),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 19),
      ),
    );
  }
}

class _VideoThumbnail extends StatelessWidget {
  final String? imageUrl;
  final String? videoUrl;
  const _VideoThumbnail({this.imageUrl, this.videoUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Stack(
          fit: StackFit.expand,
          children: [
            imageUrl != null
                ? Image.network(
                    imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, err, st) => _placeholder(),
                  )
                : _placeholder(),
            Center(
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.92),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.18),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: AppColors.primary,
                  size: 32,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder() => const ColoredBox(
        color: Colors.black26,
        child: Center(
          child: Icon(Icons.ondemand_video_rounded,
              color: Colors.white38, size: 48),
        ),
      );
}

class _PriceTag extends StatelessWidget {
  final CourseDetailsModel course;
  const _PriceTag({required this.course});

  @override
  Widget build(BuildContext context) {
    if (course.isFree) {
      return Text(
        S.of(context).common_free,
        style: const TextStyle(
          fontFamily: AppConstants.fontFamily,
          fontSize: 20,
          fontWeight: FontWeight.w900,
          color: Colors.green,
        ),
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          '${course.price}',
          style: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: AppColors.secondary,
          ),
        ),
        const Text(
          ' رس',
          style: TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
          ),
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  final CourseDetailsModel course;
  const _StatsRow({required this.course});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Wrap(
      spacing: 14,
      runSpacing: 6,
      children: [
        if (course.ratingAvg > 0)
          _StatBadge(
            icon: Icons.star_rounded,
            iconColor: AppColors.secondary,
            label:
                '${course.ratingAvg.toStringAsFixed(1)} (${course.ratingCount})',
          ),
        if (course.studentCount > 0)
          _StatBadge(
            icon: Icons.people_outline_rounded,
            label: l.course_details_students_stat(course.formattedStudentCount),
          ),
        if (course.chapterCount > 0)
          _StatBadge(
            icon: Icons.menu_book_rounded,
            label: l.course_details_lessons_stat('${course.chapterCount}'),
          ),
        if (course.formattedDuration.isNotEmpty)
          _StatBadge(
            icon: Icons.access_time_rounded,
            label: course.formattedDuration,
          ),
      ],
    );
  }
}

class _StatBadge extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  const _StatBadge({
    required this.icon,
    this.iconColor = Colors.white70,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: iconColor, size: 15),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 13,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}

// ── Tab selector ──────────────────────────────────────────────────────────────

class _TabSelector extends StatelessWidget {
  final _Tab activeTab;
  final ValueChanged<_Tab> onChanged;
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
            label: l.course_details_tab_overview,
            isActive: activeTab == _Tab.overview,
            onTap: () => onChanged(_Tab.overview),
          ),
          _TabItem(
            label: l.course_details_tab_curriculum,
            isActive: activeTab == _Tab.curriculum,
            onTap: () => onChanged(_Tab.curriculum),
          ),
          _TabItem(
            label: l.course_details_tab_reviews,
            isActive: activeTab == _Tab.reviews,
            onTap: () => onChanged(_Tab.reviews),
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
  const _TabItem(
      {required this.label, required this.isActive, required this.onTap});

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
              fontSize: 12,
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

// ── Tab content ───────────────────────────────────────────────────────────────

class _TabContent extends StatelessWidget {
  final CourseDetailsModel course;
  final _Tab activeTab;
  const _TabContent({required this.course, required this.activeTab});

  @override
  Widget build(BuildContext context) {
    switch (activeTab) {
      case _Tab.overview:
        return _OverviewTab(course: course);
      case _Tab.curriculum:
        return _CurriculumTab(hasAccess: course.hasAccess);
      case _Tab.reviews:
        return _ReviewsTab(course: course);
    }
  }
}

// ── Overview tab ──────────────────────────────────────────────────────────────

class _OverviewTab extends StatelessWidget {
  final CourseDetailsModel course;
  const _OverviewTab({required this.course});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if ((course.description ?? course.smallDescription) != null) ...[
          _SectionTitle(S.of(context).course_details_about),
          const SizedBox(height: 10),
          Text(
            (course.description ?? course.smallDescription)!,
            textAlign: TextAlign.start,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 13,
              height: 1.8,
              color: AppColors.descriptionColor,
            ),
          ),
          const SizedBox(height: 24),
        ],
        if (course.whatYouWillLearn.isNotEmpty) ...[
          _SectionTitle(S.of(context).course_details_what_learn),
          const SizedBox(height: 12),
          ...course.whatYouWillLearn.map((p) => _BulletPoint(text: p)),
          const SizedBox(height: 24),
        ],
        if (course.includes.isNotEmpty) ...[
          _SectionTitle(S.of(context).course_details_includes),
          const SizedBox(height: 12),
          ...course.includes.map(
            (item) => _BulletPoint(
              text: item,
              icon: Icons.check_circle_outline_rounded,
              iconColor: AppColors.success,
            ),
          ),
        ],
        const SizedBox(height: 28),
        SafeArea(
          top: false,
          child: _BottomAction(course: course),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: AppConstants.fontFamily,
        fontSize: 17,
        fontWeight: FontWeight.w800,
        color: AppColors.textColor,
      ),
    );
  }
}

class _BulletPoint extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color iconColor;
  const _BulletPoint({
    required this.text,
    this.icon = Icons.auto_awesome_rounded,
    this.iconColor = AppColors.secondary,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 13,
                height: 1.5,
                color: AppColors.textColor,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Icon(icon, color: iconColor, size: 18),
        ],
      ),
    );
  }
}

// ── Curriculum tab ────────────────────────────────────────────────────────────

class _CurriculumTab extends StatefulWidget {
  final bool hasAccess;
  const _CurriculumTab({required this.hasAccess});

  @override
  State<_CurriculumTab> createState() => _CurriculumTabState();
}

class _CurriculumTabState extends State<_CurriculumTab> {
  final Map<String, bool> _expanded = {};

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChaptersCubit, ChaptersState>(
      builder: (context, state) {
        if (state is ChaptersInitial || state is ChaptersLoading) {
          return const Padding(
            padding: EdgeInsets.only(top: 48),
            child:
                Center(child: CircularProgressIndicator(color: AppColors.primary)),
          );
        }
        if (state is ChaptersError) {
          return Padding(
            padding: const EdgeInsets.only(top: 48),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline_rounded,
                      size: 40, color: AppColors.descriptionColor),
                  const SizedBox(height: 12),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 13,
                      color: AppColors.descriptionColor,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        if (state is ChaptersLoaded) {
          final loaded = state;
          final chapters = loaded.chapters;
          if (chapters.isEmpty) {
            return Padding(
              padding: const EdgeInsets.only(top: 60),
              child: Center(
                child: Text(
                  S.of(context).course_details_no_content,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 14,
                    color: AppColors.descriptionColor,
                  ),
                ),
              ),
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ...chapters.map((ch) => _ChapterCard(
                    chapter: ch,
                    isExpanded: _expanded[ch.id] ?? false,
                    hasAccess: widget.hasAccess,
                    lessonsState: loaded.lessonsState[ch.id],
                    onToggle: () {
                      final willExpand = !(_expanded[ch.id] ?? false);
                      setState(() => _expanded[ch.id] = willExpand);
                      if (willExpand) {
                        context
                            .read<ChaptersCubit>()
                            .fetchLessonsForChapter(ch.id);
                      }
                    },
                  )),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  side: const BorderSide(color: AppColors.primary, width: 1.5),
                ),
                child: Text(
                  S.of(context).course_details_view_all_curriculum,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

// ── Chapter card ──────────────────────────────────────────────────────────────

class _ChapterCard extends StatelessWidget {
  final ChapterModel chapter;
  final bool isExpanded;
  final bool hasAccess;
  final ChapterLessonsState? lessonsState;
  final VoidCallback onToggle;

  const _ChapterCard({
    required this.chapter,
    required this.isExpanded,
    required this.hasAccess,
    required this.onToggle,
    this.lessonsState,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          GestureDetector(
            onTap: onToggle,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.splashBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Icon — rightmost in RTL (first child)
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.description_outlined,
                      color: AppColors.secondary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Title + count — fills remaining space, start-aligned (right in RTL)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          chapter.title,
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          S.of(context).course_details_lessons_stat('${chapter.lessonCount}'),
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 12,
                            color: AppColors.descriptionColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Chevron — leftmost in RTL (last child)
                  AnimatedRotation(
                    turns: isExpanded ? 0 : 0.5,
                    duration: const Duration(milliseconds: 250),
                    child: const Icon(
                      Icons.keyboard_arrow_up_rounded,
                      color: AppColors.textColor,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            child: isExpanded
                ? Container(
                    margin: const EdgeInsets.only(top: 6),
                    decoration: BoxDecoration(
                      color: AppColors.splashBg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: _buildLessonsContent(context),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonsContent(BuildContext context) {
    // Loading state
    if (lessonsState is ChapterLessonsLoading) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              color: AppColors.primary,
              strokeWidth: 2,
            ),
          ),
        ),
      );
    }

    // Error state
    if (lessonsState is ChapterLessonsError) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Text(
            (lessonsState as ChapterLessonsError).message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 12,
              color: AppColors.error,
            ),
          ),
        ),
      );
    }

    // Loaded state — use detailed lessons from API
    if (lessonsState is ChapterLessonsLoaded) {
      final lessons = (lessonsState as ChapterLessonsLoaded).lessons;
      if (lessons.isEmpty) return _emptyLessons(context);
      return _lessonsList(lessons
          .map((l) => _LessonRow(
                title: l.title,
                formattedDuration: l.formattedDuration,
                accessible: l.isFree || hasAccess,
                isFree: l.isFree,
              ))
          .toList());
    }

    // Idle / null — fall back to basic lessons from chapters API
    if (chapter.lessons.isEmpty) return _emptyLessons(context);
    return _lessonsList(chapter.lessons
        .map((l) => _LessonRow(
              title: l.title,
              formattedDuration: l.formattedDuration,
              accessible: l.isFree || hasAccess,
              isFree: l.isFree,
            ))
        .toList());
  }

  Widget _emptyLessons(BuildContext context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Text(
            S.of(context).course_details_no_lessons,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 13,
              color: AppColors.descriptionColor,
            ),
          ),
        ),
      );

  Widget _lessonsList(List<_LessonRow> rows) {
    return Column(
      children: rows.asMap().entries.map((e) {
        return Column(
          children: [
            if (e.key > 0)
              const Divider(
                height: 1,
                indent: 16,
                endIndent: 16,
                color: AppColors.fillColor,
              ),
            e.value,
          ],
        );
      }).toList(),
    );
  }
}

// ── Lesson row ────────────────────────────────────────────────────────────────

class _LessonRow extends StatelessWidget {
  final String title;
  final String formattedDuration;
  final bool accessible;
  final bool isFree;

  const _LessonRow({
    required this.title,
    required this.formattedDuration,
    required this.accessible,
    this.isFree = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Icon — rightmost in RTL
          _LessonIcon(accessible: accessible, isFree: isFree),
          const SizedBox(width: 12),
          // Title — center
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.start,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.textColor,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Duration — leftmost in RTL
          Text(
            formattedDuration,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 12,
              color: AppColors.descriptionColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonIcon extends StatelessWidget {
  final bool accessible;
  final bool isFree;
  const _LessonIcon({required this.accessible, required this.isFree});

  @override
  Widget build(BuildContext context) {
    if (!accessible) {
      // Locked — plain gray padlock, no circle
      return const Icon(
        Icons.lock_outline_rounded,
        color: AppColors.strokeColor,
        size: 26,
      );
    }
    if (isFree) {
      // Free lesson — outlined blue circle + blue checkmark
      return Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary, width: 2),
        ),
        child: const Icon(
          Icons.check_rounded,
          color: AppColors.primary,
          size: 16,
        ),
      );
    }
    // Enrolled/accessible paid — outlined orange circle + orange play
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.secondary, width: 2),
      ),
      child: const Icon(
        Icons.play_arrow_rounded,
        color: AppColors.secondary,
        size: 16,
      ),
    );
  }
}

// ── Reviews tab ───────────────────────────────────────────────────────────────

class _ReviewsTab extends StatefulWidget {
  final CourseDetailsModel course;
  const _ReviewsTab({required this.course});

  @override
  State<_ReviewsTab> createState() => _ReviewsTabState();
}

class _ReviewsTabState extends State<_ReviewsTab> {
  int _selectedStars = 0;
  final TextEditingController _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.course.ratingCount > 0) ...[
          _RatingSummary(course: widget.course),
          const SizedBox(height: 20),
          const Divider(color: AppColors.fillColor),
          const SizedBox(height: 20),
        ] else ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: Column(
                children: [
                  Icon(
                    Icons.rate_review_outlined,
                    size: 48,
                    color: AppColors.descriptionColor.withValues(alpha: 0.5),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l.course_details_no_reviews,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 14,
                      color: AppColors.descriptionColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider(color: AppColors.fillColor),
          const SizedBox(height: 20),
        ],
        _SectionTitle(l.course_details_add_review),
        const SizedBox(height: 16),
        _StarRating(
          value: _selectedStars,
          onChanged: (v) => setState(() => _selectedStars = v),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _ctrl,
          maxLines: 4,
          textAlign: TextAlign.right,
          textDirection: TextDirection.rtl,
          decoration: InputDecoration(
            hintText: l.course_details_review_hint,
            hintStyle: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 13,
              color: AppColors.descriptionColor,
            ),
            filled: true,
            fillColor: AppColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.strokeColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.strokeColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide:
                  const BorderSide(color: AppColors.primary, width: 1.5),
            ),
            contentPadding: const EdgeInsets.all(14),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              if (_selectedStars == 0) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l.course_details_review_sent)),
              );
              setState(() {
                _selectedStars = 0;
                _ctrl.clear();
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              l.common_add,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _RatingSummary extends StatelessWidget {
  final CourseDetailsModel course;
  const _RatingSummary({required this.course});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                l.course_details_reviews_stat('${course.ratingCount}'),
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 13,
                  color: AppColors.descriptionColor,
                ),
              ),
              const SizedBox(height: 4),
              _StarDisplay(stars: course.ratingAvg.round()),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Text(
          course.ratingAvg.toStringAsFixed(1),
          style: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 40,
            fontWeight: FontWeight.w900,
            color: AppColors.textColor,
          ),
        ),
      ],
    );
  }
}

class _StarDisplay extends StatelessWidget {
  final int stars;
  const _StarDisplay({required this.stars});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        return Icon(
          i < stars ? Icons.star_rounded : Icons.star_border_rounded,
          color: i < stars ? AppColors.secondary : AppColors.strokeColor,
          size: 20,
        );
      }).reversed.toList(),
    );
  }
}

class _StarRating extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  const _StarRating({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: List.generate(5, (i) {
        final starIndex = 5 - i;
        return GestureDetector(
          onTap: () => onChanged(starIndex),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Icon(
              starIndex <= value
                  ? Icons.star_rounded
                  : Icons.star_border_rounded,
              color: starIndex <= value
                  ? AppColors.secondary
                  : AppColors.strokeColor,
              size: 34,
            ),
          ),
        );
      }),
    );
  }
}

// ── Bottom action ─────────────────────────────────────────────────────────────

class _BottomAction extends StatelessWidget {
  final CourseDetailsModel course;
  const _BottomAction({required this.course});

  String _getLabel(S l) {
    if (course.isFree) return l.course_details_free_enroll;
    if (course.hasAccess) return l.course_details_continue_learning;
    return l.course_details_buy;
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          _getLabel(l),
          style: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

// ── Shimmer ───────────────────────────────────────────────────────────────────

class _Shimmer extends StatelessWidget {
  final double height;
  final double width;
  const _Shimmer({required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}
