import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/images.dart';
import 'package:app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:app/features/auth/data/repositories/auth_repository_impl.dart';
import '../cubit/role_loader_cubit.dart';
import '../cubit/role_loader_state.dart';

class RoleLoaderScreen extends StatelessWidget {
  const RoleLoaderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          RoleLoaderCubit(AuthRepositoryImpl(AuthRemoteDatasource(ApiService())))
            ..load(),
      child: const _RoleLoaderView(),
    );
  }
}

class _RoleLoaderView extends StatelessWidget {
  const _RoleLoaderView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<RoleLoaderCubit, RoleLoaderState>(
      listener: (context, state) {
        if (state is RoleLoaderSuccess) {
          context.go(AppRoutes.home);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: BlocBuilder<RoleLoaderCubit, RoleLoaderState>(
          builder: (context, state) => switch (state) {
            RoleLoaderLoading() || RoleLoaderSuccess() => const _LoadingView(),
            RoleLoaderError(:final message) => _ErrorView(
                message: message,
                onRetry: () => context.read<RoleLoaderCubit>().load(),
              ),
          },
        ),
      ),
    );
  }
}

// ── Loading view ──────────────────────────────────────────────────────────────

class _LoadingView extends StatefulWidget {
  const _LoadingView();

  @override
  State<_LoadingView> createState() => _LoadingViewState();
}

class _LoadingViewState extends State<_LoadingView>
    with TickerProviderStateMixin {
  late final AnimationController _enterCtrl;
  late final AnimationController _floatCtrl;
  late final List<AnimationController> _ringCtrls;
  late final List<AnimationController> _dotCtrls;

  late final Animation<double> _enterFade;
  late final Animation<double> _enterScale;
  late final Animation<double> _float;

  @override
  void initState() {
    super.initState();

    _enterCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();

    _enterFade = CurvedAnimation(
      parent: _enterCtrl,
      curve: const Interval(0.0, 0.65, curve: Curves.easeOut),
    );
    _enterScale = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(parent: _enterCtrl, curve: Curves.easeOutBack),
    );

    _floatCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);

    _float = Tween<double>(begin: -6.0, end: 6.0).animate(
      CurvedAnimation(parent: _floatCtrl, curve: Curves.easeInOut),
    );

    _ringCtrls = List.generate(3, (i) {
      final ctrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 2200),
      );
      Future.delayed(Duration(milliseconds: i * 730), () {
        if (mounted) ctrl.repeat();
      });
      return ctrl;
    });

    _dotCtrls = List.generate(3, (i) {
      final ctrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 520),
      );
      Future.delayed(Duration(milliseconds: 600 + i * 170), () {
        if (mounted) ctrl.repeat(reverse: true);
      });
      return ctrl;
    });
  }

  @override
  void dispose() {
    _enterCtrl.dispose();
    _floatCtrl.dispose();
    for (final c in _ringCtrls) { c.dispose(); }
    for (final c in _dotCtrls) { c.dispose(); }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ── Decorative background blobs ────────────────────────────────────
        Positioned(
          top: -110,
          right: -110,
          child: Container(
            width: 340,
            height: 340,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.11),
                  AppColors.primary.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -90,
          left: -90,
          child: Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.secondary.withValues(alpha: 0.09),
                  AppColors.secondary.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).size.height * 0.35,
          left: -50,
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.05),
                  AppColors.primary.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ),

        // ── Accent dots ───────────────────────────────────────────────────
        _accentDot(top: 90, right: 44, size: 6, alpha: 0.18, color: AppColors.primary),
        _accentDot(top: 160, left: 28, size: 4, alpha: 0.12, color: AppColors.secondary),
        _accentDot(top: 260, right: 70, size: 3, alpha: 0.14, color: AppColors.primary),
        _accentDot(bottom: 220, right: 50, size: 5, alpha: 0.13, color: AppColors.secondary),
        _accentDot(bottom: 140, left: 36, size: 7, alpha: 0.09, color: AppColors.primary),
        _accentDot(bottom: 80, right: 100, size: 3, alpha: 0.11, color: AppColors.primary),

        // ── Main centered content ──────────────────────────────────────────
        Center(
          child: FadeTransition(
            opacity: _enterFade,
            child: ScaleTransition(
              scale: _enterScale,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo + pulse rings
                  AnimatedBuilder(
                    animation: _float,
                    builder: (_, child) => Transform.translate(
                      offset: Offset(0, _float.value),
                      child: child,
                    ),
                    child: SizedBox(
                      width: 170,
                      height: 170,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ..._ringCtrls.map((ctrl) => _PulseRing(
                                controller: ctrl,
                                color: AppColors.primary,
                                maxDiameter: 170,
                              )),
                          // White card behind logo
                          Container(
                            width: 106,
                            height: 106,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withValues(alpha: 0.22),
                                  blurRadius: 36,
                                  spreadRadius: 4,
                                ),
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.07),
                                  blurRadius: 20,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.all(16),
                            child: Image.asset(AppImages.logo),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 38),

                  // App name
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Color(0xFF3D5CFF), Color(0xFF6B84FF)],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ).createShader(bounds),
                    child: const Text(
                      AppConstants.appName,
                      style: TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    S.of(context).role_loader_loading,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 14,
                      color: AppColors.descriptionColor,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 44),

                  // Animated loading dots
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(3, (i) {
                      return AnimatedBuilder(
                        animation: _dotCtrls[i],
                        builder: (_, c) {
                          final v = CurvedAnimation(
                            parent: _dotCtrls[i],
                            curve: Curves.easeInOut,
                          ).value;
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                            width: 7 + 4 * v,
                            height: 7 + 4 * v,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primary.withValues(
                                alpha: 0.28 + 0.72 * v,
                              ),
                              boxShadow: v > 0.5
                                  ? [
                                      BoxShadow(
                                        color: AppColors.primary
                                            .withValues(alpha: 0.3 * v),
                                        blurRadius: 8,
                                        spreadRadius: 1,
                                      ),
                                    ]
                                  : null,
                            ),
                          );
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _accentDot({
    double? top,
    double? bottom,
    double? left,
    double? right,
    required double size,
    required double alpha,
    required Color color,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: alpha),
        ),
      ),
    );
  }
}

// ── Pulse ring widget ─────────────────────────────────────────────────────────

class _PulseRing extends StatelessWidget {
  final AnimationController controller;
  final Color color;
  final double maxDiameter;

  const _PulseRing({
    required this.controller,
    required this.color,
    required this.maxDiameter,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, c) {
        final t = CurvedAnimation(
          parent: controller,
          curve: Curves.easeOut,
        ).value;
        final size = maxDiameter * t;
        final opacity = (1.0 - t).clamp(0.0, 1.0) * 0.45;
        return Opacity(
          opacity: opacity,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 1.5),
            ),
          ),
        );
      },
    );
  }
}

// ── Error view ────────────────────────────────────────────────────────────────

class _ErrorView extends StatefulWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  State<_ErrorView> createState() => _ErrorViewState();
}

class _ErrorViewState extends State<_ErrorView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  )..forward();

  late final Animation<double> _fade =
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);

  late final Animation<double> _slide = Tween<double>(begin: 40, end: 0)
      .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Stack(
      children: [
        // Same background blobs as loading view
        Positioned(
          top: -110,
          right: -110,
          child: Container(
            width: 340,
            height: 340,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.08),
                  AppColors.primary.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -90,
          left: -90,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.error.withValues(alpha: 0.06),
                  AppColors.error.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ),

        Center(
          child: AnimatedBuilder(
            animation: _ctrl,
            builder: (_, child) => Opacity(
              opacity: _fade.value,
              child: Transform.translate(
                offset: Offset(0, _slide.value),
                child: child,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo small
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.07),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Image.asset(AppImages.logo),
                  ),

                  const SizedBox(height: 28),

                  // Error icon container
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.09),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.wifi_off_rounded,
                      size: 34,
                      color: AppColors.error,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    'تعذّر الاتصال',
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textColor,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    widget.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 13,
                      height: 1.6,
                      color: AppColors.descriptionColor,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Retry button
                  GestureDetector(
                    onTap: widget.onRetry,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF3D5CFF), Color(0xFF6B84FF)],
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.35),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.refresh_rounded,
                              color: Colors.white, size: 20),
                          const SizedBox(width: 10),
                          Text(
                            l.common_retry,
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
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
        ),
      ],
    );
  }
}
