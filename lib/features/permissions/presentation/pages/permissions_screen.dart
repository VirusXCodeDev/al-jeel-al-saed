import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/helpers/cache_helper.dart';
import '../../../../core/localizations/generated/l10n.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../../core/utils/images.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entrance;
  late final AnimationController _float;
  late final AnimationController _ring;

  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _titleOpacity;
  late final Animation<Offset> _card1Slide;
  late final Animation<double> _card1Opacity;
  late final Animation<Offset> _card2Slide;
  late final Animation<double> _card2Opacity;
  late final Animation<Offset> _btnSlide;
  late final Animation<double> _btnOpacity;
  late final Animation<double> _floatY;
  late final Animation<double> _ringRotate;

  bool _locationGranted = false;
  bool _notificationAccepted = false;

  @override
  void initState() {
    super.initState();

    _entrance = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    _float = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat(reverse: true);

    _ring = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    // Logo
    _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.0, 0.45, curve: Curves.elasticOut),
      ),
    );
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
      ),
    );

    // Title
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.25, 0.6, curve: Curves.easeOutCubic),
      ),
    );
    _titleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.25, 0.6, curve: Curves.easeOut),
      ),
    );

    // Card 1
    _card1Slide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.45, 0.75, curve: Curves.easeOutCubic),
      ),
    );
    _card1Opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.45, 0.75, curve: Curves.easeOut),
      ),
    );

    // Card 2
    _card2Slide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.58, 0.85, curve: Curves.easeOutCubic),
      ),
    );
    _card2Opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.58, 0.85, curve: Curves.easeOut),
      ),
    );

    // Button
    _btnSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.72, 1.0, curve: Curves.easeOutCubic),
      ),
    );
    _btnOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.72, 1.0, curve: Curves.easeOut),
      ),
    );

    _floatY = Tween<double>(begin: -5.0, end: 5.0).animate(
      CurvedAnimation(parent: _float, curve: Curves.easeInOut),
    );

    _ringRotate = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _ring, curve: Curves.linear),
    );

    _entrance.forward();
    _checkInitialLocationStatus();
  }

  Future<void> _checkInitialLocationStatus() async {
    final status = await Geolocator.checkPermission();
    if (mounted &&
        (status == LocationPermission.always ||
            status == LocationPermission.whileInUse)) {
      setState(() => _locationGranted = true);
    }
  }

  @override
  void dispose() {
    _entrance.dispose();
    _float.dispose();
    _ring.dispose();
    super.dispose();
  }

  Future<void> _requestLocation() async {
    if (_locationGranted) return;

    var status = await Geolocator.checkPermission();
    if (status == LocationPermission.deniedForever) {
      await Geolocator.openAppSettings();
      return;
    }
    if (status == LocationPermission.denied) {
      status = await Geolocator.requestPermission();
    }
    if (mounted) {
      setState(() {
        _locationGranted = status == LocationPermission.always ||
            status == LocationPermission.whileInUse;
      });
    }
  }

  Future<void> _acceptNotifications() async {
    if (_notificationAccepted) return;
    setState(() => _notificationAccepted = true);
  }

  Future<void> _continue() async {
    await CacheHelper.setHasSeenPermissionsScreen(true);
    if (mounted) context.go(AppRoutes.authEntry);
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: const Color(0xFFEEF0FF),
      body: Stack(
        children: [
          // Gradient background
          Positioned.fill(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFEEF0FF), Color(0xFFF8F9FF), Color(0xFFEAF4FF)],
                  stops: [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),

          // Rotating ring decoration (top-right)
          Positioned(
            top: -size.width * 0.28,
            right: -size.width * 0.28,
            child: AnimatedBuilder(
              animation: _ringRotate,
              builder: (_, child) => Transform.rotate(
                angle: _ringRotate.value,
                child: child,
              ),
              child: SizedBox(
                width: size.width * 0.75,
                height: size.width * 0.75,
                child: CustomPaint(painter: _RingDecorPainter()),
              ),
            ),
          ),

          // Rotating ring (bottom-left, opposite direction)
          Positioned(
            bottom: -size.width * 0.22,
            left: -size.width * 0.22,
            child: AnimatedBuilder(
              animation: _ringRotate,
              builder: (_, child) => Transform.rotate(
                angle: -_ringRotate.value * 0.6,
                child: child,
              ),
              child: SizedBox(
                width: size.width * 0.6,
                height: size.width * 0.6,
                child: CustomPaint(painter: _RingDecorPainter(opacity: 0.08)),
              ),
            ),
          ),

          // Main content — fills full height, no scroll
          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(flex: 2),

                  // Logo with floating animation
                  Center(
                    child: AnimatedBuilder(
                      animation: Listenable.merge([_entrance, _float]),
                      builder: (_, child) => Transform.translate(
                        offset: Offset(0, _floatY.value * _logoOpacity.value),
                        child: FadeTransition(
                          opacity: _logoOpacity,
                          child: ScaleTransition(
                            scale: _logoScale,
                            child: child,
                          ),
                        ),
                      ),
                      child: _LogoBadge(),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Title + subtitle
                  FadeTransition(
                    opacity: _titleOpacity,
                    child: SlideTransition(
                      position: _titleSlide,
                      child: Column(
                        children: [
                          Text(
                            l.perm_title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textColor,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            l.perm_subtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 14,
                              color: AppColors.descriptionColor,
                              height: 1.65,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(flex: 3),

                  // Location card
                  FadeTransition(
                    opacity: _card1Opacity,
                    child: SlideTransition(
                      position: _card1Slide,
                      child: _PermissionCard(
                        icon: Icons.location_on_rounded,
                        iconColor: AppColors.primary,
                        iconBg: AppColors.primary.withValues(alpha: 0.10),
                        title: l.perm_location_title,
                        description: l.perm_location_desc,
                        isGranted: _locationGranted,
                        enableLabel: l.perm_enable,
                        enabledLabel: l.perm_enabled,
                        onEnable: _requestLocation,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Notifications card
                  FadeTransition(
                    opacity: _card2Opacity,
                    child: SlideTransition(
                      position: _card2Slide,
                      child: _PermissionCard(
                        icon: Icons.notifications_rounded,
                        iconColor: const Color(0xFFFF6905),
                        iconBg: const Color(0xFFFF6905).withValues(alpha: 0.10),
                        title: l.perm_notification_title,
                        description: l.perm_notification_desc,
                        isGranted: _notificationAccepted,
                        enableLabel: l.perm_enable,
                        enabledLabel: l.perm_enabled,
                        onEnable: _acceptNotifications,
                      ),
                    ),
                  ),

                  const Spacer(flex: 2),

                  // Continue button
                  FadeTransition(
                    opacity: _btnOpacity,
                    child: SlideTransition(
                      position: _btnSlide,
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _continue,
                          child: Text(
                            l.perm_continue,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ),
        ],
      ),
    );
  }
}

// ── Logo badge with ring ──────────────────────────────────────────────────────

class _LogoBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer glow ring
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                AppColors.primary.withValues(alpha: 0.14),
                AppColors.primary.withValues(alpha: 0.0),
              ],
            ),
          ),
        ),
        // White circle background
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.white,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.18),
                blurRadius: 28,
                spreadRadius: 2,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Image.asset(AppImages.logo, fit: BoxFit.contain),
        ),
        // Small star dots around logo
        SizedBox(
          width: 130,
          height: 130,
          child: CustomPaint(painter: _StarDotsPainter()),
        ),
      ],
    );
  }
}

// ── Permission card ───────────────────────────────────────────────────────────

class _PermissionCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String description;
  final bool isGranted;
  final String enableLabel;
  final String enabledLabel;
  final VoidCallback onEnable;

  const _PermissionCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.description,
    required this.isGranted,
    required this.enableLabel,
    required this.enabledLabel,
    required this.onEnable,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isGranted
              ? AppColors.success.withValues(alpha: 0.35)
              : AppColors.strokeColor.withValues(alpha: 0.5),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: (isGranted ? AppColors.success : AppColors.primary)
                .withValues(alpha: isGranted ? 0.08 : 0.05),
            blurRadius: 20,
            spreadRadius: 1,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          // Icon
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: isGranted
                  ? AppColors.success.withValues(alpha: 0.10)
                  : iconBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              isGranted ? Icons.check_circle_rounded : icon,
              color: isGranted ? AppColors.success : iconColor,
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
                  title,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 12,
                    color: AppColors.descriptionColor,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Enable button
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: isGranted
                ? Container(
                    key: const ValueKey('granted'),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      enabledLabel,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.success,
                      ),
                    ),
                  )
                : GestureDetector(
                    key: const ValueKey('enable'),
                    onTap: onEnable,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF4D6BFF), AppColors.primary],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.30),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        enableLabel,
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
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

// ── Decorative painters ───────────────────────────────────────────────────────

class _RingDecorPainter extends CustomPainter {
  final double opacity;
  const _RingDecorPainter({this.opacity = 0.12});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    const radii = [0.38, 0.46, 0.5];
    const alphas = [0.9, 0.5, 0.3];

    for (var i = 0; i < radii.length; i++) {
      paint.color = AppColors.primary
          .withValues(alpha: opacity * alphas[i]);
      canvas.drawCircle(center, size.width * radii[i], paint);
    }

    // Dashed outer arc
    paint
      ..strokeWidth = 1.0
      ..color = AppColors.primary.withValues(alpha: opacity * 0.2);
    final path = Path()
      ..addOval(Rect.fromCircle(
          center: center, radius: size.width * 0.49));
    final dashPath = _dashPath(path, dashLength: 6, gapLength: 10);
    canvas.drawPath(dashPath, paint);
  }

  Path _dashPath(Path source, {required double dashLength, required double gapLength}) {
    final result = Path();
    for (final metric in source.computeMetrics()) {
      double dist = 0;
      while (dist < metric.length) {
        result.addPath(
          metric.extractPath(dist, dist + dashLength),
          Offset.zero,
        );
        dist += dashLength + gapLength;
      }
    }
    return result;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StarDotsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final paint = Paint()..style = PaintingStyle.fill;

    final dots = [
      (angle: 30.0, r: 58.0, size: 4.5, alpha: 0.55),
      (angle: 130.0, r: 56.0, size: 3.5, alpha: 0.40),
      (angle: 220.0, r: 57.0, size: 4.0, alpha: 0.50),
      (angle: 310.0, r: 55.0, size: 3.0, alpha: 0.35),
    ];

    for (final d in dots) {
      final rad = d.angle * math.pi / 180;
      paint.color = AppColors.primary.withValues(alpha: d.alpha);
      canvas.drawCircle(
        Offset(cx + d.r * math.cos(rad), cy + d.r * math.sin(rad)),
        d.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
