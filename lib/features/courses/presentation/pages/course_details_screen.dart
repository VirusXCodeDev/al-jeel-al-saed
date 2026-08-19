import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/helpers/toast_helper.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/url_utils.dart';
import 'package:app/core/utils/images.dart';
import 'package:app/core/widgets/jod_currency_widget.dart';
import 'package:app/features/courses/data/datasources/courses_remote_datasource.dart';
import 'package:app/features/courses/data/models/chapter_model.dart';
import 'package:app/features/courses/data/models/course_details_model.dart';
import 'package:app/features/ratings/data/datasources/ratings_datasource.dart';
import 'package:app/features/ratings/data/models/rating_model.dart';
import 'package:app/features/ratings/presentation/cubit/ratings_cubit.dart';
import 'package:app/features/ratings/presentation/cubit/ratings_state.dart';
import '../cubit/chapters_cubit.dart';
import '../cubit/chapters_state.dart';
import '../cubit/course_details_cubit.dart';
import '../cubit/course_details_state.dart';
import 'package:app/features/quizzes/presentation/pages/quiz_intro_screen.dart';

// ── Dummy course for skeleton ─────────────────────────────────────────────────

const _kDummyCourse = CourseDetailsModel(
  id: 'dummy',
  title: 'عنوان الكورس يظهر هنا وقد يكون طويلاً بعض الشيء',
  price: 50,
  isFree: false,
  ratingAvg: 4.5,
  ratingCount: 120,
  totalDuration: 7200,
  studentCount: 500,
  chapterCount: 8,
  whatYouWillLearn: [
    'نقطة تعلم أولى تظهر هنا في التحميل',
    'نقطة تعلم ثانية تظهر هنا',
    'نقطة تعلم ثالثة',
  ],
  includes: ['محتوى شامل ومتكامل', 'شهادة إتمام معتمدة'],
  hasAccess: false,
  smallDescription: 'وصف مختصر للكورس يظهر هنا أثناء التحميل ويمتد لسطرين أو أكثر',
);

final _kDummyRatingsLoaded = RatingsLoaded(
  distribution: const RatingDistributionModel(
    average: 4.3,
    total: 128,
    distribution: {5: 72, 4: 31, 3: 15, 2: 6, 1: 4},
  ),
  items: const [
    RatingModel(
      id: '1',
      courseId: '',
      userId: '',
      rating: 5,
      review: 'كورس رائع جداً وأنصح به الجميع، المحتوى ممتاز',
      createdAt: '2024-01-15',
      userName: 'محمد أحمد الكريم',
    ),
    RatingModel(
      id: '2',
      courseId: '',
      userId: '',
      rating: 4,
      review: 'محتوى مفيد جداً وأسلوب شرح واضح',
      createdAt: '2024-01-10',
      userName: 'سارة علي محمد',
    ),
    RatingModel(
      id: '3',
      courseId: '',
      userId: '',
      rating: 5,
      review: 'تجربة رائعة في التعلم وشرح مبسط',
      createdAt: '2024-01-05',
      userName: 'عمر حسن إبراهيم',
    ),
  ],
);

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
        BlocProvider(
          create: (_) => RatingsCubit(RatingsDatasource(ApiService())),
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
          return Skeletonizer(
            enabled: true,
            child: _LoadedScreen(
              course: _kDummyCourse,
              activeTab: _tab,
              onTabChanged: (_) {},
              onBack: () => Navigator.of(context).pop(),
            ),
          );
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
      bottomNavigationBar: !course.hasAccess && activeTab == _Tab.overview
          ? DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.background,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                  child: _BottomAction(course: course),
                ),
              ),
            )
          : null,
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
                    encodeUrl(imageUrl!),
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
    return JodCurrencyWidget(
      amount: course.price.toDouble(),
      style: const TextStyle(
        fontFamily: AppConstants.fontFamily,
        fontSize: 24,
        fontWeight: FontWeight.w900,
        color: AppColors.secondary,
      ),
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
        return _CurriculumTab(
          hasAccess: course.hasAccess,
          courseId: course.id,
          courseTitle: course.title,
        );
      case _Tab.reviews:
        return _ReviewsTab(courseId: course.id, canRate: course.hasAccess);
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
        _ChatCard(
          hasAccess: course.hasAccess,
          courseId: course.id,
          courseTitle: course.title,
        ),
        const SizedBox(height: 16),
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
        const SizedBox(height: 16),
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
  final String courseId;
  final String courseTitle;
  const _CurriculumTab({
    required this.hasAccess,
    required this.courseId,
    required this.courseTitle,
  });

  @override
  State<_CurriculumTab> createState() => _CurriculumTabState();
}

class _CurriculumTabState extends State<_CurriculumTab> {
  final Map<String, bool> _expanded = {};

  Widget _fakeCurriculumSkeleton(String courseId) {
    final dummies = List.generate(
      4,
      (i) => ChapterModel(
        id: 'dummy_$i',
        title: 'عنوان الفصل الدراسي يظهر هنا',
        courseId: courseId,
        duration: 3600,
        lessons: const [],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: dummies
          .map((ch) => _ChapterCard(
                chapter: ch,
                isExpanded: false,
                hasAccess: widget.hasAccess,
                courseTitle: widget.courseTitle,
                lessonsState: null,
                onToggle: () {},
              ))
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChaptersCubit, ChaptersState>(
      builder: (context, state) {
        if (state is ChaptersInitial || state is ChaptersLoading) {
          return Skeletonizer(
            enabled: true,
            child: _fakeCurriculumSkeleton(widget.courseId),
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
            return _CurriculumEmptyState(
              message: S.of(context).course_details_no_content,
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ...chapters.map((ch) => _ChapterCard(
                    chapter: ch,
                    isExpanded: _expanded[ch.id] ?? false,
                    hasAccess: widget.hasAccess,
                    courseTitle: widget.courseTitle,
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

// ── Chat card ─────────────────────────────────────────────────────────────────

class _ChatCard extends StatelessWidget {
  final bool hasAccess;
  final String courseId;
  final String courseTitle;

  const _ChatCard({
    required this.hasAccess,
    required this.courseId,
    required this.courseTitle,
  });

  @override
  Widget build(BuildContext context) {
    return hasAccess ? _accessible(context) : _locked(context);
  }

  Widget _accessible(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(
        AppRoutes.chatRooms,
        extra: {'courseId': courseId, 'courseTitle': courseTitle},
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.primary.withValues(alpha: 0.75),
            ],
            begin: AlignmentDirectional.centerEnd,
            end: AlignmentDirectional.centerStart,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.30),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        child: Stack(
          children: [
            // Decorative background circle
            Positioned(
              left: -16,
              top: -20,
              child: Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.07),
                ),
              ),
            ),
            Row(
              children: [
                // Icon bubble
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.chat_bubble_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 14),
                // Text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).chat_rooms_title,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'تواصل مع زملائك ومدرسيك',
                        style: TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.80),
                        ),
                      ),
                    ],
                  ),
                ),
                // Arrow
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _locked(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.primary.withValues(alpha: 0.75),
            ],
            begin: AlignmentDirectional.centerEnd,
            end: AlignmentDirectional.centerStart,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.30),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              child: Stack(
                children: [
                  Positioned(
                    left: -16,
                    top: -20,
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.07),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.chat_bubble_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).chat_rooms_title,
                              style: const TextStyle(
                                fontFamily: AppConstants.fontFamily,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'تواصل مع زملائك ومدرسيك',
                              style: TextStyle(
                                fontFamily: AppConstants.fontFamily,
                                fontSize: 12,
                                color: Colors.white.withValues(alpha: 0.80),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.lock_rounded,
                          color: Colors.white,
                          size: 15,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Locked strip
            Container(
              width: double.infinity,
              color: Colors.black.withValues(alpha: 0.20),
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.lock_outline_rounded,
                      color: Colors.white70, size: 13),
                  const SizedBox(width: 6),
                  Text(
                    'اشترك في الكورس للوصول للمحادثات',
                    style: TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.85),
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

// ── Chapter card ──────────────────────────────────────────────────────────────

class _ChapterCard extends StatelessWidget {
  final ChapterModel chapter;
  final bool isExpanded;
  final bool hasAccess;
  final String courseTitle;
  final ChapterLessonsState? lessonsState;
  final VoidCallback onToggle;

  const _ChapterCard({
    required this.chapter,
    required this.isExpanded,
    required this.hasAccess,
    required this.courseTitle,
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
      final ids = lessons.map((l) => l.id).toList();
      return _lessonsColumn(
      context,
      lessons
          .asMap()
          .entries
          .map((e) => _LessonRow(
                title: e.value.title,
                formattedDuration: e.value.formattedDuration,
                accessible: e.value.isFree || hasAccess,
                isFree: e.value.isFree,
                onTap: (e.value.isFree || hasAccess)
                    ? () => context.push(AppRoutes.lessonPlayer, extra: {
                          'lessonIds': ids,
                          'lessonIndex': e.key,
                          'chapterTitle': chapter.title,
                          'courseTitle': courseTitle,
                        })
                    : null,
              ))
          .toList(),
      quizIds: lessons.map((l) => l.quiz?.id).toList(),
      lessonTitles: lessons.map((l) => l.title).toList(),
      accessible: hasAccess,
    );
    }

    // Idle / null — fall back to basic lessons from chapters API
    if (chapter.lessons.isEmpty) return _emptyLessons(context);
    final ids = chapter.lessons.map((l) => l.id).toList();
    return _lessonsColumn(
      context,
      chapter.lessons
          .asMap()
          .entries
          .map((e) => _LessonRow(
                title: e.value.title,
                formattedDuration: e.value.formattedDuration,
                accessible: e.value.isFree || hasAccess,
                isFree: e.value.isFree,
                onTap: (e.value.isFree || hasAccess)
                    ? () => context.push(AppRoutes.lessonPlayer, extra: {
                          'lessonIds': ids,
                          'lessonIndex': e.key,
                          'chapterTitle': chapter.title,
                          'courseTitle': courseTitle,
                        })
                    : null,
              ))
          .toList(),
      quizIds: chapter.lessons.map((l) => l.quizId).toList(),
      lessonTitles: chapter.lessons.map((l) => l.title).toList(),
      accessible: hasAccess,
    );
  }

  Widget _emptyLessons(BuildContext context) => _CurriculumEmptyState(
        message: S.of(context).course_details_no_lessons,
      );

  Widget _lessonsColumn(
    BuildContext context,
    List<_LessonRow> rows, {
    List<String?> quizIds = const [],
    List<String> lessonTitles = const [],
    bool accessible = true,
  }) {
    return Column(
      children: [
        ...rows.asMap().entries.map((e) => Column(
              children: [
                if (e.key > 0)
                  const Divider(
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                    color: AppColors.fillColor,
                  ),
                e.value,
                if (e.key < quizIds.length && quizIds[e.key] != null)
                  _QuizRow(
                    quizId: quizIds[e.key]!,
                    title: e.key < lessonTitles.length
                        ? lessonTitles[e.key]
                        : '',
                    isChapter: false,
                    accessible: accessible,
                  ),
              ],
            )),
        if (chapter.quizId != null) ...[
          if (rows.isNotEmpty)
            const Divider(
              height: 1,
              indent: 16,
              endIndent: 16,
              color: AppColors.fillColor,
            ),
          _QuizRow(
            quizId: chapter.quizId!,
            title: chapter.title,
            isChapter: true,
            accessible: accessible,
          ),
        ],
      ],
    );
  }
}

// ── Lesson row ────────────────────────────────────────────────────────────────

class _LessonRow extends StatelessWidget {
  final String title;
  final String formattedDuration;
  final bool accessible;
  final bool isFree;
  final VoidCallback? onTap;

  const _LessonRow({
    required this.title,
    required this.formattedDuration,
    required this.accessible,
    this.isFree = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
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
    ));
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

// ── Locked reviews ────────────────────────────────────────────────────────────

// ── Reviews tab ───────────────────────────────────────────────────────────────

class _ReviewsTab extends StatefulWidget {
  final String courseId;
  final bool canRate;
  const _ReviewsTab({required this.courseId, required this.canRate});

  @override
  State<_ReviewsTab> createState() => _ReviewsTabState();
}

class _ReviewsTabState extends State<_ReviewsTab> {
  int _stars = 0;
  final _ctrl = TextEditingController();
  bool _prefilled = false;

  @override
  void initState() {
    super.initState();
    context.read<RatingsCubit>().load(widget.courseId, canRate: widget.canRate);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _maybePrefill(RatingModel? myRating) {
    if (_prefilled) return;
    _prefilled = true;
    if (myRating == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        _stars = myRating.rating;
        _ctrl.text = myRating.review ?? '';
      });
    });
  }

  Future<void> _submit(BuildContext ctx, RatingsLoaded state) async {
    final l = S.of(ctx);
    if (_stars == 0) {
      ToastHelper.warning(context: ctx, title: l.course_details_rating_required);
      return;
    }
    try {
      await ctx.read<RatingsCubit>().submit(
            widget.courseId,
            _stars,
            _ctrl.text.trim().isEmpty ? null : _ctrl.text.trim(),
          );
      if (!ctx.mounted) return;
      ToastHelper.success(
        context: ctx,
        title: state.myRating != null
            ? l.course_details_review_updated
            : l.course_details_review_sent,
      );
    } catch (e) {
      if (!ctx.mounted) return;
      ToastHelper.error(context: ctx, title: e.toString());
    }
  }

  Future<void> _delete(BuildContext ctx) async {
    final l = S.of(ctx);
    final confirmed = await showDialog<bool>(
      context: ctx,
      builder: (_) => AlertDialog(
        title: Text(l.course_details_delete_review,
            style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontWeight: FontWeight.w700)),
        content: Text(l.course_details_delete_confirm,
            style: const TextStyle(fontFamily: AppConstants.fontFamily)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.common_cancel,
                style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    color: AppColors.descriptionColor)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.common_confirm,
                style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    color: AppColors.error,
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
    if (confirmed != true || !ctx.mounted) return;
    try {
      await ctx.read<RatingsCubit>().deleteRating(widget.courseId);
      if (!ctx.mounted) return;
      setState(() {
        _stars = 0;
        _ctrl.clear();
        _prefilled = false;
      });
      ToastHelper.success(
          context: ctx, title: l.course_details_review_deleted);
    } catch (e) {
      if (!ctx.mounted) return;
      ToastHelper.error(context: ctx, title: e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RatingsCubit, RatingsState>(
      listener: (ctx, state) {
        if (state is RatingsLoaded) _maybePrefill(state.myRating);
      },
      builder: (ctx, state) {
        if (state is RatingsError) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline_rounded,
                      size: 40, color: AppColors.descriptionColor),
                  const SizedBox(height: 12),
                  Text(state.message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 13,
                          color: AppColors.descriptionColor)),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () =>
                        ctx.read<RatingsCubit>().load(widget.courseId),
                    child: Text(S.of(ctx).common_retry,
                        style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
          );
        }

        final isLoading = state is RatingsInitial || state is RatingsLoading;
        final loaded =
            isLoading ? _kDummyRatingsLoaded : (state as RatingsLoaded);
        final inProgress =
            !isLoading && (loaded.submitting || loaded.deleting);

        return Skeletonizer(
          enabled: isLoading,
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Distribution ──────────────────────────────────────────────
            if (loaded.distribution.total > 0) ...[
              _DistributionCard(distribution: loaded.distribution),
              const SizedBox(height: 20),
              const Divider(color: AppColors.fillColor),
              const SizedBox(height: 20),
            ] else ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.rate_review_outlined,
                          size: 48,
                          color:
                              AppColors.descriptionColor.withValues(alpha: 0.5)),
                      const SizedBox(height: 12),
                      Text(S.of(ctx).course_details_no_reviews,
                          style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 14,
                              color: AppColors.descriptionColor)),
                    ],
                  ),
                ),
              ),
              const Divider(color: AppColors.fillColor),
              const SizedBox(height: 20),
            ],

            // ── My Rating form (enrolled only) ────────────────────────────
            if (widget.canRate) ...[
              _SectionTitle(S.of(ctx).course_details_your_rating),
              const SizedBox(height: 14),
              _StarRating(
                value: _stars,
                onChanged:
                    inProgress ? null : (v) => setState(() => _stars = v),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _ctrl,
                maxLines: 4,
                maxLength: 1000,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                enabled: !inProgress,
                decoration: InputDecoration(
                  hintText: S.of(ctx).course_details_review_hint,
                  counterText: '',
                  hintStyle: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 13,
                      color: AppColors.descriptionColor),
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide:
                          const BorderSide(color: AppColors.strokeColor)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide:
                          const BorderSide(color: AppColors.strokeColor)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(
                          color: AppColors.primary, width: 1.5)),
                  disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide:
                          const BorderSide(color: AppColors.fillColor)),
                  contentPadding: const EdgeInsets.all(14),
                ),
              ),
              const SizedBox(height: 14),
              if (inProgress)
                const LinearProgressIndicator(
                    color: AppColors.primary,
                    backgroundColor: AppColors.fillColor)
              else
                Row(
                  children: [
                    if (loaded.myRating != null) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _delete(ctx),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 50),
                            side: const BorderSide(color: AppColors.error),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                          child: Text(
                            S.of(ctx).course_details_delete_review,
                            style: const TextStyle(
                                fontFamily: AppConstants.fontFamily,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.error),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                    Expanded(
                      flex: loaded.myRating != null ? 2 : 1,
                      child: ElevatedButton(
                        onPressed: () => _submit(ctx, loaded),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          elevation: 0,
                          minimumSize: const Size(0, 50),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text(
                          loaded.myRating != null
                              ? S.of(ctx).course_details_update_review
                              : S.of(ctx).course_details_add_review,
                          style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 15,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
            ] else ...[
              // ── Not enrolled: show lock notice instead of form ────────────
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.splashBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lock_outline_rounded,
                        color: AppColors.primary, size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'اشترك في الكورس لإضافة تقييمك',
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 13,
                          height: 1.5,
                          color: AppColors.textColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // ── All reviews list ──────────────────────────────────────────
            if (loaded.items.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Divider(color: AppColors.fillColor),
              const SizedBox(height: 16),
              _SectionTitle(S.of(ctx).course_details_all_reviews),
              const SizedBox(height: 12),
              ...loaded.items.map((r) => _ReviewCard(rating: r)),
              if (loaded.nextCursor != null)
                Center(
                  child: TextButton(
                    onPressed: () =>
                        ctx.read<RatingsCubit>().loadMore(widget.courseId),
                    child: Text(S.of(ctx).common_view_all,
                        style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600)),
                  ),
                ),
            ],
            const SizedBox(height: 16),
          ],
        ),
        );
      },
    );
  }
}

// ── Distribution card ─────────────────────────────────────────────────────────

class _DistributionCard extends StatelessWidget {
  final RatingDistributionModel distribution;
  const _DistributionCard({required this.distribution});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Right side: big number + stars + count
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              distribution.average.toStringAsFixed(1),
              style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 44,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textColor,
                  height: 1),
            ),
            const SizedBox(height: 4),
            _StarDisplay(stars: distribution.average.round()),
            const SizedBox(height: 4),
            Text(
              l.course_details_reviews_stat('${distribution.total}'),
              style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 12,
                  color: AppColors.descriptionColor),
            ),
          ],
        ),
        const SizedBox(width: 20),
        // Left side: bars 5 → 1
        Expanded(
          child: Column(
            children: [5, 4, 3, 2, 1]
                .map((star) => _RatingBar(
                      star: star,
                      count: distribution.distribution[star] ?? 0,
                      total: distribution.total,
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _RatingBar extends StatelessWidget {
  final int star;
  final int count;
  final int total;
  const _RatingBar(
      {required this.star, required this.count, required this.total});

  @override
  Widget build(BuildContext context) {
    final fraction = total > 0 ? count / total : 0.0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        children: [
          Text('$star',
              style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 12,
                  color: AppColors.descriptionColor)),
          const SizedBox(width: 3),
          const Icon(Icons.star_rounded, color: AppColors.secondary, size: 13),
          const SizedBox(width: 6),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: fraction,
                minHeight: 7,
                backgroundColor: AppColors.fillColor,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(AppColors.secondary),
              ),
            ),
          ),
          const SizedBox(width: 6),
          SizedBox(
            width: 28,
            child: Text(
              '${(fraction * 100).round()}%',
              textAlign: TextAlign.end,
              style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 11,
                  color: AppColors.descriptionColor),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Review card ───────────────────────────────────────────────────────────────

class _ReviewCard extends StatelessWidget {
  final RatingModel rating;
  const _ReviewCard({required this.rating});

  String _formatDate(String iso) {
    try {
      final dt = DateTime.parse(iso).toLocal();
      return '${dt.day}/${dt.month}/${dt.year}';
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = rating.userName ?? S.of(context).common_user_default;
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                backgroundImage: rating.userImage != null
                    ? NetworkImage(encodeUrl(rating.userImage!))
                    : null,
                child: rating.userImage == null
                    ? Text(initial,
                        style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary))
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textColor)),
                    Text(_formatDate(rating.createdAt),
                        style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 11,
                            color: AppColors.descriptionColor)),
                  ],
                ),
              ),
              _StarDisplay(stars: rating.rating),
            ],
          ),
          if (rating.review != null && rating.review!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(rating.review!,
                style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 13,
                    height: 1.6,
                    color: AppColors.descriptionColor)),
          ],
          const SizedBox(height: 12),
          const Divider(color: AppColors.fillColor, height: 1),
        ],
      ),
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

// ── Quiz row (under lesson or chapter) ───────────────────────────────────────

class _QuizRow extends StatelessWidget {
  final String quizId;
  final String title;
  final bool isChapter;
  final bool accessible;

  const _QuizRow({
    required this.quizId,
    required this.title,
    required this.isChapter,
    this.accessible = true,
  });

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return InkWell(
      onTap: accessible
          ? () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) =>
                      QuizIntroScreen(quizId: quizId, contextTitle: title),
                ),
              )
          : null,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            // Icon — right in RTL
            if (accessible)
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.quiz_rounded,
                  color: AppColors.secondary,
                  size: 16,
                ),
              )
            else
              const Icon(
                Icons.lock_outline_rounded,
                color: AppColors.strokeColor,
                size: 26,
              ),
            const SizedBox(width: 12),
            // Label
            Expanded(
              child: Text(
                isChapter ? l.quiz_type_chapter : l.quiz_type_lesson,
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: accessible
                      ? AppColors.secondary
                      : AppColors.descriptionColor,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Right side: start button or lock badge
            if (accessible)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  l.quiz_start,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              )
            else
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.fillColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.lock_rounded,
                  color: AppColors.strokeColor,
                  size: 14,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Curriculum empty state ────────────────────────────────────────────────────

class _CurriculumEmptyState extends StatelessWidget {
  final String message;
  const _CurriculumEmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppImages.emptyCourse,
              width: 200,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.descriptionColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StarRating extends StatelessWidget {
  final int value;
  final ValueChanged<int>? onChanged;
  const _StarRating({required this.value, this.onChanged});

  @override
  Widget build(BuildContext context) {
    final enabled = onChanged != null;
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: List.generate(5, (i) {
        final starIndex = 5 - i;
        return GestureDetector(
          onTap: enabled ? () => onChanged!(starIndex) : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Icon(
              starIndex <= value
                  ? Icons.star_rounded
                  : Icons.star_border_rounded,
              color: starIndex <= value
                  ? (enabled ? AppColors.secondary : AppColors.strokeColor)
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

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);

    if (course.hasAccess) return const SizedBox.shrink();

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: () => context.push(
          AppRoutes.payment,
          extra: {
            'courseId': course.id,
            'courseTitle': course.title,
            'amount': course.price,
          },
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          course.isFree ? l.course_details_free_enroll : l.course_details_buy,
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

