import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/custom_app_bar.dart';
import 'package:app/features/courses/data/datasources/courses_remote_datasource.dart';
import 'package:app/features/courses/data/models/category_model.dart';
import 'package:app/features/courses/presentation/cubit/categories_cubit.dart';
import 'package:app/features/courses/presentation/cubit/categories_state.dart';

class SubjectsScreen extends StatelessWidget {
  const SubjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          CategoriesCubit(CoursesRemoteDatasource(ApiService()))..load(),
      child: const _CategoriesView(),
    );
  }
}

class _CategoriesView extends StatelessWidget {
  const _CategoriesView();

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: l.subjects_title),
      body: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, state) {
          return switch (state) {
            CategoriesLoading() || CategoriesInitial() => _buildGrid(
                context: context,
                isLoading: true,
                categories: List.generate(6, (_) => _placeholder),
              ),
            CategoriesLoaded s when s.categories.isEmpty => Center(
                child: Text(
                  'لا توجد تصنيفات متاحة',
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 14,
                    color: AppColors.descriptionColor,
                  ),
                ),
              ),
            CategoriesLoaded s => _buildGrid(
                context: context,
                isLoading: false,
                categories: s.categories,
              ),
            CategoriesError s => Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline_rounded,
                          size: 56, color: AppColors.descriptionColor),
                      const SizedBox(height: 16),
                      Text(
                        s.message,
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
                            context.read<CategoriesCubit>().load(),
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: Text(
                          l.common_retry,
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
          };
        },
      ),
    );
  }

  Widget _buildGrid({
    required BuildContext context,
    required bool isLoading,
    required List<CategoryModel> categories,
  }) {
    return Stack(
      children: [
        const _BackgroundPattern(),
        Padding(
          padding: EdgeInsets.fromLTRB(
              20, 20, 20, MediaQuery.of(context).padding.bottom),
          child: GridView.builder(
            itemCount: categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (context, i) => isLoading
                ? _CategoryCardSkeleton(index: i)
                : _CategoryCard(category: categories[i], index: i),
          ),
        ),
      ],
    );
  }

  // Dummy placeholder used only during skeleton loading
  static final _placeholder = CategoryModel(id: '', name: '');
}

// ── Category Card ─────────────────────────────────────────────────────────────

const _kCardColors = [
  Color(0xFF3D5CFF),
  Color(0xFFFF6905),
  Color(0xFF9B59B6),
  Color(0xFF27AE60),
  Color(0xFFE91E8C),
  Color(0xFF00BCD4),
  Color(0xFFF39C12),
  Color(0xFF1ABC9C),
];

const _kCardIcons = [
  Icons.calculate_outlined,
  Icons.science_outlined,
  Icons.translate_rounded,
  Icons.menu_book_rounded,
  Icons.track_changes_rounded,
  Icons.biotech_outlined,
  Icons.school_rounded,
  Icons.psychology_outlined,
];

class _CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final int index;
  const _CategoryCard({required this.category, required this.index});

  @override
  Widget build(BuildContext context) {
    final color = _kCardColors[index % _kCardColors.length];
    final icon  = _kCardIcons[index % _kCardIcons.length];

    return GestureDetector(
      onTap: () => context.push(
        AppRoutes.categoryCourses,
        extra: {'categoryId': category.id, 'categoryName': category.name},
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.18),
              blurRadius: 0,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                category.name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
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

// ── Skeleton ──────────────────────────────────────────────────────────────────

class _CategoryCardSkeleton extends StatelessWidget {
  final int index;
  const _CategoryCardSkeleton({required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: AppColors.fillColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: 80,
            height: 13,
            decoration: BoxDecoration(
              color: AppColors.fillColor,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Background Pattern ────────────────────────────────────────────────────────

class _BackgroundPattern extends StatelessWidget {
  const _BackgroundPattern();

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: Size.infinite,
        painter: _CirclePatternPainter(),
      );
}

class _CirclePatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB8B8D2).withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    void drawRings(Offset center, double maxR) {
      for (double r = 30; r <= maxR; r += 30) {
        canvas.drawCircle(center, r, paint);
      }
    }

    drawRings(Offset(size.width * 0.15, size.height * 0.08), 180);
    drawRings(Offset(size.width * 0.85, size.height * 0.3), 160);
    drawRings(Offset(size.width * 0.1, size.height * 0.6), 140);
    drawRings(Offset(size.width * 0.9, size.height * 0.8), 180);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
