import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/url_utils.dart';
import 'package:app/core/widgets/custom_app_bar.dart';
import 'package:app/core/widgets/jod_currency_widget.dart';
import 'package:app/features/courses/data/datasources/courses_remote_datasource.dart';
import 'package:app/features/courses/data/models/course_model.dart';
import 'package:app/features/courses/presentation/cubit/courses_cubit.dart';
import 'package:app/features/courses/presentation/cubit/courses_state.dart';

class CategoryCoursesScreen extends StatelessWidget {
  final String categoryId;
  final String categoryName;

  const CategoryCoursesScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          CoursesCubit(CoursesRemoteDatasource(ApiService()))
            ..selectCategory(categoryId),
      child: _CategoryCoursesView(categoryName: categoryName),
    );
  }
}

class _CategoryCoursesView extends StatefulWidget {
  final String categoryName;
  const _CategoryCoursesView({required this.categoryName});

  @override
  State<_CategoryCoursesView> createState() => _CategoryCoursesViewState();
}

class _CategoryCoursesViewState extends State<_CategoryCoursesView> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) {
      context.read<CoursesCubit>().loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: widget.categoryName),
      body: BlocBuilder<CoursesCubit, CoursesState>(
        builder: (context, state) {
          if (state is CoursesInitial || state is CoursesLoading) {
            return _buildGrid(
              itemCount: 6,
              isLoading: true,
              courses: const [],
              isLoadingMore: false,
            );
          }
          if (state is CoursesError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline_rounded,
                        size: 56, color: AppColors.descriptionColor),
                    const SizedBox(height: 16),
                    Text(
                      state.message,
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
                      onPressed: () =>
                          context.read<CoursesCubit>().selectCategory(
                              (context.read<CoursesCubit>().state
                                      as CoursesError?)
                                  ?.message ??
                                  ''),
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: Text(l.common_retry,
                          style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          )),
                    ),
                  ],
                ),
              ),
            );
          }
          if (state is CoursesLoaded) {
            if (state.courses.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.school_outlined,
                          size: 64,
                          color: AppColors.strokeColor),
                      const SizedBox(height: 16),
                      Text(
                        l.courses_category_empty,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 14,
                          color: AppColors.descriptionColor,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
            return _buildGrid(
              itemCount: state.courses.length,
              isLoading: false,
              courses: state.courses,
              isLoadingMore: state.isLoadingMore,
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildGrid({
    required int itemCount,
    required bool isLoading,
    required List<CourseModel> courses,
    required bool isLoadingMore,
  }) {
    return RefreshIndicator(
      onRefresh: () =>
          context.read<CoursesCubit>().selectCategory(
              (context.read<CoursesCubit>().state is CoursesLoaded)
                  ? (context.read<CoursesCubit>().state as CoursesLoaded)
                      .selectedCategoryId
                  : null),
      color: AppColors.primary,
      child: CustomScrollView(
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.72,
              ),
              delegate: SliverChildBuilderDelegate(
                (_, i) => isLoading
                    ? const _CourseCardSkeleton()
                    : _CourseCard(course: courses[i]),
                childCount: itemCount,
              ),
            ),
          ),
          if (isLoadingMore)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                    strokeWidth: 2.5,
                  ),
                ),
              ),
            ),
          SliverPadding(
              padding: EdgeInsets.only(
                  bottom: 20 + MediaQuery.of(context).padding.bottom)),
        ],
      ),
    );
  }
}

// ── Course Card ───────────────────────────────────────────────────────────────

class _CourseCard extends StatelessWidget {
  final CourseModel course;
  const _CourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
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
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: course.image != null
                  ? Image.network(
                      encodeUrl(course.image!),
                      height: 110,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => _placeholder(),
                    )
                  : _placeholder(),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.title,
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
                              ? NetworkImage(encodeUrl(course.teacher!.image!))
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
                        course.isFree
                            ? Text(
                                l.common_free,
                                style: const TextStyle(
                                  fontFamily: AppConstants.fontFamily,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.green,
                                ),
                              )
                            : JodCurrencyWidget(
                                amount: course.price.toDouble(),
                                style: const TextStyle(
                                  fontFamily: AppConstants.fontFamily,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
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

  Widget _placeholder() => Container(
        height: 110,
        width: double.infinity,
        color: AppColors.splashBg,
        child: const Icon(Icons.play_circle_outline_rounded,
            color: AppColors.primary, size: 40),
      );
}

// ── Skeleton ──────────────────────────────────────────────────────────────────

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
