import 'package:flutter/material.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/widgets/custom_app_bar.dart';

class SubjectsScreen extends StatelessWidget {
  const SubjectsScreen({super.key});

  List<_Subject> _buildSubjects(S l) => [
    _Subject(l.subjects_math, Icons.calculate_outlined, const Color(0xFF3D5CFF)),
    _Subject(l.subjects_science, Icons.science_outlined, const Color(0xFFFF6905)),
    _Subject(l.subjects_english, Icons.translate_rounded, const Color(0xFF9B59B6)),
    _Subject(l.subjects_arabic, Icons.menu_book_rounded, const Color(0xFF27AE60)),
    _Subject(l.subjects_physics, Icons.track_changes_rounded, const Color(0xFFE91E8C)),
    _Subject(l.subjects_chemistry, Icons.biotech_outlined, const Color(0xFFFF6905)),
  ];

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final subjects = _buildSubjects(l);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: l.subjects_title),
      body: Stack(
        children: [
          const _BackgroundPattern(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: GridView.builder(
              itemCount: subjects.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.1,
              ),
              itemBuilder: (context, i) => _SubjectCard(subject: subjects[i]),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Subject Card ──────────────────────────────────────────────────────────────

class _SubjectCard extends StatelessWidget {
  final _Subject subject;
  const _SubjectCard({required this.subject});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.splashBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: subject.color.withValues(alpha: 0.18),
            blurRadius: 0,
            offset: const Offset(0, 5),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(subject.icon, color: subject.color, size: 56),
          const SizedBox(height: 14),
          Text(
            subject.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.textColor,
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
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.infinite,
      painter: _CirclePatternPainter(),
    );
  }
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

// ── Data model ────────────────────────────────────────────────────────────────

class _Subject {
  final String name;
  final IconData icon;
  final Color color;
  const _Subject(this.name, this.icon, this.color);
}
