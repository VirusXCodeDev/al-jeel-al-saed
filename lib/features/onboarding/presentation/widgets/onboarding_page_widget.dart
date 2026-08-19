import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../data/models/onboarding_model.dart';

class OnboardingPageWidget extends StatefulWidget {
  final OnboardingModel page;

  const OnboardingPageWidget({super.key, required this.page});

  @override
  State<OnboardingPageWidget> createState() => _OnboardingPageWidgetState();
}

class _OnboardingPageWidgetState extends State<OnboardingPageWidget>
    with TickerProviderStateMixin {
  late final AnimationController _entrance;
  late final AnimationController _float;

  late final Animation<double> _imageOpacity;
  late final Animation<double> _imageScale;
  late final Animation<Offset> _imageSlide;
  late final Animation<double> _textOpacity;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _floatY;
  late final Animation<double> _glowOpacity;

  @override
  void initState() {
    super.initState();

    _entrance = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _float = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);

    _imageOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );
    _imageScale = Tween<double>(begin: 0.78, end: 1.0).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.0, 0.65, curve: Curves.elasticOut),
      ),
    );
    _imageSlide = Tween<Offset>(
      begin: const Offset(0, -0.06),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutCubic),
      ),
    );

    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.14),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _floatY = Tween<double>(begin: -7.0, end: 7.0).animate(
      CurvedAnimation(parent: _float, curve: Curves.easeInOut),
    );

    _glowOpacity = Tween<double>(begin: 0.06, end: 0.14).animate(
      CurvedAnimation(parent: _float, curve: Curves.easeInOut),
    );

    _entrance.forward();
  }

  @override
  void dispose() {
    _entrance.dispose();
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 300,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Animated glow circle
                AnimatedBuilder(
                  animation: Listenable.merge([_entrance, _float]),
                  builder: (_, _) => Opacity(
                    opacity: _imageOpacity.value * _glowOpacity.value,
                    child: Container(
                      width: 240,
                      height: 240,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            AppColors.primary.withValues(alpha: 0.35),
                            AppColors.primary.withValues(alpha: 0.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Decorative orbit dots
                AnimatedBuilder(
                  animation: _entrance,
                  builder: (_, _) => Opacity(
                    opacity: (_imageOpacity.value - 0.4).clamp(0.0, 1.0),
                    child: const _OrbitDots(),
                  ),
                ),

                // Main image — entrance + idle float
                AnimatedBuilder(
                  animation: Listenable.merge([_entrance, _float]),
                  builder: (_, child) => Transform.translate(
                    offset: Offset(0, _floatY.value * _imageOpacity.value),
                    child: FadeTransition(
                      opacity: _imageOpacity,
                      child: SlideTransition(
                        position: _imageSlide,
                        child: ScaleTransition(
                          scale: _imageScale,
                          child: child,
                        ),
                      ),
                    ),
                  ),
                  child: Image.asset(
                    widget.page.imagePath,
                    height: 260,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 36),
          FadeTransition(
            opacity: _textOpacity,
            child: SlideTransition(
              position: _textSlide,
              child: Column(
                children: [
                  Text(
                    widget.page.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 23,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textColor,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    widget.page.subtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.descriptionColor,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrbitDots extends StatelessWidget {
  const _OrbitDots();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 300,
      child: CustomPaint(painter: _OrbitDotsPainter()),
    );
  }
}

class _OrbitDotsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    const r = 138.0;

    final paint = Paint()..style = PaintingStyle.fill;

    final dots = [
      (angle: 20.0, radius: 5.0, alpha: 0.18),
      (angle: 105.0, radius: 4.0, alpha: 0.13),
      (angle: 190.0, radius: 6.0, alpha: 0.20),
      (angle: 275.0, radius: 3.5, alpha: 0.12),
      (angle: 340.0, radius: 4.5, alpha: 0.15),
    ];

    for (final d in dots) {
      final rad = d.angle * math.pi / 180;
      paint.color = AppColors.primary.withValues(alpha: d.alpha);
      canvas.drawCircle(
        Offset(cx + r * math.cos(rad), cy + r * math.sin(rad)),
        d.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
