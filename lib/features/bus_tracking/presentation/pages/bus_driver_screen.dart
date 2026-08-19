import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/routes/app_routes.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/url_utils.dart';
import 'package:app/core/widgets/custom_app_bar.dart';
import 'package:app/features/attention/presentation/cubit/attention_cubit.dart';
import 'package:app/features/attention/presentation/cubit/attention_state.dart';
import '../../data/models/bus_driver_model.dart';
import '../cubit/bus_driver_cubit.dart';
import '../cubit/bus_driver_state.dart';
import '../../data/models/radar_model.dart';
import 'trip_students_screen.dart';

// ── Entry point ───────────────────────────────────────────────────────────────

class BusDriverScreen extends StatelessWidget {
  final String? userName;
  final String? userImage;
  const BusDriverScreen({super.key, this.userName, this.userImage});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: context.read<BusDriverCubit>(),
      child: _BusDriverView(userName: userName, userImage: userImage),
    );
  }
}

class _BusDriverView extends StatelessWidget {
  final String? userName;
  final String? userImage;
  const _BusDriverView({this.userName, this.userImage});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final isHomePage = userName != null;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: isHomePage ? null : CustomAppBar(title: l.home_nav_trips),
      body: SafeArea(
        child: Column(
          children: [
            if (isHomePage)
              BlocBuilder<BusDriverCubit, BusDriverState>(
                builder: (_, state) => AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: state is BusDriverTripActive
                      ? const SizedBox.shrink()
                      : _DriverHeader(
                          userName: userName!, userImage: userImage),
                ),
              ),
            Expanded(
              child: BlocBuilder<BusDriverCubit, BusDriverState>(
                builder: (context, state) => switch (state) {
                  BusDriverLoading() || BusDriverInitial() =>
                    const _LoadingSkeleton(),
                  BusDriverNoBus() => const _NoBusState(),
                  BusDriverError s => _ErrorState(
                      message: s.message,
                      onRetry: () => context.read<BusDriverCubit>().load(),
                    ),
                  BusDriverReady s => _ReadyView(state: s),
                  BusDriverTripActive s => _ActiveTripView(state: s),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Driver Home Header ────────────────────────────────────────────────────────

class _DriverHeader extends StatelessWidget {
  final String userName;
  final String? userImage;
  const _DriverHeader({required this.userName, this.userImage});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: ClipOval(
              child: userImage != null
                  ? Image.network(encodeUrl(userImage!), fit: BoxFit.cover)
                  : Container(
                      color: AppColors.splashBg,
                      child: const Icon(Icons.person_rounded,
                          color: AppColors.primary, size: 28),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.home_greeting,
                    style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 14,
                        color: AppColors.descriptionColor)),
                Text(userName,
                    style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textColor)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          BlocBuilder<AttentionCubit, AttentionState>(
            builder: (ctx, state) {
              final badge =
                  state is AttentionLoaded ? state.summary.bellBadge : 0;
              return GestureDetector(
                onTap: () async {
                  await ctx.push(AppRoutes.notifications);
                  if (ctx.mounted) ctx.read<AttentionCubit>().refresh();
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withValues(alpha: 0.06),
                              blurRadius: 8,
                              offset: const Offset(0, 2)),
                        ],
                      ),
                      child: const Icon(Icons.notifications_outlined,
                          color: AppColors.textColor, size: 22),
                    ),
                    if (badge > 0)
                      Positioned(
                        top: -4,
                        right: -4,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: const BoxDecoration(
                              color: AppColors.secondary,
                              shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Text('$badge',
                              style: const TextStyle(
                                  fontFamily: AppConstants.fontFamily,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.white)),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ── Loading skeleton ──────────────────────────────────────────────────────────

class _LoadingSkeleton extends StatefulWidget {
  const _LoadingSkeleton();

  @override
  State<_LoadingSkeleton> createState() => _LoadingSkeletonState();
}

class _LoadingSkeletonState extends State<_LoadingSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  late final Animation<double> _fade = Tween<double>(begin: 0.4, end: 1.0)
      .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bus info card placeholder
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _box(h: 10, w: 60),
                        const SizedBox(height: 8),
                        _box(h: 16, w: 100),
                        const SizedBox(height: 6),
                        _box(h: 10, w: 80),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Section title
            _box(h: 14, w: 130),
            const SizedBox(height: 14),
            // Trip card 1
            _tripCard(color: AppColors.primary),
            const SizedBox(height: 12),
            // Trip card 2
            _tripCard(color: AppColors.secondary),
          ],
        ),
      ),
    );
  }

  Widget _box({required double h, double? w}) => Container(
        height: h,
        width: w ?? double.infinity,
        decoration: BoxDecoration(
          color: AppColors.fillColor,
          borderRadius: BorderRadius.circular(6),
        ),
      );

  Widget _tripCard({required Color color}) => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withValues(alpha: 0.15)),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _box(h: 13, w: 110),
                  const SizedBox(height: 8),
                  _box(h: 10, w: 160),
                  const SizedBox(height: 8),
                  _box(h: 20, w: 70),
                ],
              ),
            ),
          ],
        ),
      );
}

// ── No-bus empty state ────────────────────────────────────────────────────────

class _NoBusState extends StatelessWidget {
  const _NoBusState();

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.splashBg,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.no_transfer_rounded,
                  size: 48, color: AppColors.primary),
            ),
            const SizedBox(height: 20),
            Text(l.driver_no_bus_title,
                style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textColor)),
            const SizedBox(height: 8),
            Text(
              l.driver_no_bus_subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 13,
                  height: 1.6,
                  color: AppColors.descriptionColor),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Error state ───────────────────────────────────────────────────────────────

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.error_outline_rounded,
                  size: 40, color: AppColors.error),
            ),
            const SizedBox(height: 16),
            Text(message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 14,
                    height: 1.6,
                    color: AppColors.descriptionColor)),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(S.of(context).common_retry,
                  style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontWeight: FontWeight.w600)),
              style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(180, 46)),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Ready — no active trip ────────────────────────────────────────────────────

class _ReadyView extends StatelessWidget {
  final BusDriverReady state;
  const _ReadyView({required this.state});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final bus = state.bus;
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: () => context.read<BusDriverCubit>().load(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _BusInfoCard(bus: bus),
            const SizedBox(height: 28),
            Text(l.driver_choose_trip_type,
                style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textColor)),
            const SizedBox(height: 14),
            _TripStartCard(
              title: l.driver_trip_morning,
              subtitle: l.driver_trip_pickup_subtitle,
              detail: l.driver_trip_pickup_route,
              icon: Icons.directions_bus_rounded,
              color: AppColors.primary,
              loading: state.startingTripType == 'PICKUP',
              disabled: state.startingTripType != null,
              onTap: () =>
                  context.read<BusDriverCubit>().startTrip('PICKUP'),
            ),
            const SizedBox(height: 12),
            _TripStartCard(
              title: l.driver_trip_evening,
              subtitle: l.driver_trip_dropoff_subtitle,
              detail: l.driver_trip_dropoff_route,
              icon: Icons.home_rounded,
              color: AppColors.secondary,
              loading: state.startingTripType == 'DROPOFF',
              disabled: state.startingTripType != null,
              onTap: () =>
                  context.read<BusDriverCubit>().startTrip('DROPOFF'),
            ),
          ],
        ),
      ),
    );
  }
}

class _BusInfoCard extends StatelessWidget {
  final DriverBusModel bus;
  const _BusInfoCard({required this.bus});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3D5CFF), Color(0xFF6B84FF)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.30),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Bus icon container
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.directions_bus_rounded,
                color: Colors.white, size: 34),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.driver_my_bus,
                    style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 12,
                        color: Colors.white70)),
                const SizedBox(height: 2),
                Text(
                  l.driver_bus_number(bus.number),
                  style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.white),
                ),
                if (bus.schoolName != null) ...[
                  const SizedBox(height: 2),
                  Text(bus.schoolName!,
                      style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 13,
                          color: Colors.white70)),
                ],
              ],
            ),
          ),
          // Status badge
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.success,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                        color: Colors.white, shape: BoxShape.circle)),
                const SizedBox(width: 5),
                Text(l.driver_status_ready,
                    style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TripStartCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String detail;
  final IconData icon;
  final Color color;
  final bool loading;
  final bool disabled;
  final VoidCallback onTap;

  const _TripStartCard({
    required this.title,
    required this.subtitle,
    required this.detail,
    required this.icon,
    required this.color,
    required this.loading,
    required this.disabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: disabled ? null : onTap,
      child: AnimatedOpacity(
        opacity: (disabled && !loading) ? 0.5 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color.withValues(alpha: 0.20)),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.10),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: loading
                    ? Padding(
                        padding: const EdgeInsets.all(14),
                        child: CircularProgressIndicator(
                            strokeWidth: 2.5, color: color),
                      )
                    : Icon(icon, color: color, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textColor)),
                    const SizedBox(height: 3),
                    Text(subtitle,
                        style: TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 12,
                            color: AppColors.descriptionColor)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(detail,
                          style: TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: color)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_back_ios_new_rounded, color: color, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Active trip ───────────────────────────────────────────────────────────────

class _ActiveTripView extends StatelessWidget {
  final BusDriverTripActive state;
  const _ActiveTripView({required this.state});

  @override
  Widget build(BuildContext context) {
    final isPickup = state.tripType == 'PICKUP';
    final color = isPickup ? AppColors.primary : AppColors.secondary;
    final total = state.students.length;
    final done = state.pickedUpCount;

    return Column(
      children: [
        // ── Status banner ─────────────────────────────────────────────────
        if (state.approachingRadar != null)
          _RadarAlertBanner(radar: state.approachingRadar!),
        Container(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color, color.withValues(alpha: 0.80)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
          child: Row(
            children: [
              Icon(
                isPickup
                    ? Icons.directions_bus_rounded
                    : Icons.home_rounded,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  isPickup ? S.of(context).driver_trip_active_pickup : S.of(context).driver_trip_active_dropoff,
                  style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white),
                ),
              ),
              if (!state.wsConnected)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Row(
                    children: [
                      const SizedBox(
                        width: 10,
                        height: 10,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white60),
                      ),
                      const SizedBox(width: 5),
                      Text(S.of(context).driver_ws_connecting,
                          style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 10,
                              color: Colors.white70)),
                    ],
                  ),
                ),
            ],
          ),
        ),

        // ── Progress card ─────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: _ProgressCard(
              done: done, total: total, color: color, allDone: state.allPickedUp),
        ),

        // ── Live map (fills remaining space) ──────────────────────────────
        Expanded(child: _DriverMapCard(state: state)),

        // ── Finish button ─────────────────────────────────────────────────
        _FinishBar(state: state),
      ],
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final int done;
  final int total;
  final Color color;
  final bool allDone;
  const _ProgressCard(
      {required this.done,
      required this.total,
      required this.color,
      required this.allDone});

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : done / total;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Circular progress
          SizedBox(
            width: 64,
            height: 64,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(64, 64),
                  painter: _RingPainter(
                      progress: progress,
                      color: allDone ? AppColors.success : color),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('$done',
                        style: TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: allDone ? AppColors.success : color)),
                    Text('/ $total',
                        style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 10,
                            color: AppColors.descriptionColor)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  allDone ? S.of(context).driver_all_picked_up : S.of(context).driver_trip_progress,
                  style: TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: allDone ? AppColors.success : AppColors.textColor),
                ),
                const SizedBox(height: 8),
                // Progress bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: AppColors.fillColor,
                    valueColor: AlwaysStoppedAnimation(
                        allDone ? AppColors.success : color),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  allDone
                      ? S.of(context).driver_can_finish
                      : S.of(context).driver_progress_summary('$done', '${total - done}'),
                  style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 11,
                      color: AppColors.descriptionColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final Color color;
  const _RingPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 8) / 2;
    const strokeWidth = 6.0;

    // Track
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.fillColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );
    // Progress arc
    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.color != color;
}

// ── Driver live map ───────────────────────────────────────────────────────────

class _DriverMapCard extends StatefulWidget {
  final BusDriverTripActive state;
  const _DriverMapCard({required this.state});

  @override
  State<_DriverMapCard> createState() => _DriverMapCardState();
}

class _DriverMapCardState extends State<_DriverMapCard> {
  GoogleMapController? _controller;
  static const _defaultCenter = LatLng(30.0444, 31.2357);

  @override
  void didUpdateWidget(_DriverMapCard old) {
    super.didUpdateWidget(old);
    final lat = widget.state.currentLat;
    final lng = widget.state.currentLng;
    if (lat != null &&
        lng != null &&
        (lat != old.state.currentLat || lng != old.state.currentLng)) {
      _controller?.animateCamera(CameraUpdate.newLatLng(LatLng(lat, lng)));
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Set<Marker> _buildMarkers(S l) {
    final markers = <Marker>{};
    final lat = widget.state.currentLat;
    final lng = widget.state.currentLng;
    if (lat != null && lng != null) {
      markers.add(Marker(
        markerId: const MarkerId('driver'),
        position: LatLng(lat, lng),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        infoWindow: InfoWindow(title: l.driver_my_bus),
      ));
    }
    for (final radar in widget.state.nearbyRadars) {
      markers.add(Marker(
        markerId: MarkerId('radar_${radar.id}'),
        position: LatLng(radar.lat, radar.lng),
        icon:
            BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
        infoWindow:
            InfoWindow(title: radar.name ?? l.driver_radar_speed_camera),
      ));
    }
    return markers;
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final lat = widget.state.currentLat;
    final lng = widget.state.currentLng;
    final center =
        lat != null && lng != null ? LatLng(lat, lng) : _defaultCenter;

    return SizedBox(
      height: 240,
      child: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(target: center, zoom: 15),
            markers: _buildMarkers(l),
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            compassEnabled: true,
            onMapCreated: (c) => _controller = c,
          ),
          Positioned(
            bottom: 12,
            right: 12,
            child: Column(
              children: [
                _MapZoomButton(
                  icon: Icons.add_rounded,
                  onTap: () =>
                      _controller?.animateCamera(CameraUpdate.zoomIn()),
                ),
                const SizedBox(height: 6),
                _MapZoomButton(
                  icon: Icons.remove_rounded,
                  onTap: () =>
                      _controller?.animateCamera(CameraUpdate.zoomOut()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Map zoom button ───────────────────────────────────────────────────────────

class _MapZoomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _MapZoomButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, size: 20, color: AppColors.primary),
      ),
    );
  }
}

// ── Radar alert banner ────────────────────────────────────────────────────────

class _RadarAlertBanner extends StatelessWidget {
  final RadarModel radar;
  const _RadarAlertBanner({required this.radar});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final name = radar.name ?? l.driver_radar_speed_camera;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: const Color(0xFFFF6000),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l.driver_radar_approaching_body(name, '${radar.distanceMetres}'),
              style: const TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Finish bar ────────────────────────────────────────────────────────────────

class _FinishBar extends StatelessWidget {
  final BusDriverTripActive state;
  const _FinishBar({required this.state});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, -4)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Track students button
          OutlinedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<BusDriverCubit>(),
                  child: const TripStudentsScreen(),
                ),
              ),
            ),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 44),
              side: const BorderSide(color: AppColors.primary),
              foregroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.people_alt_rounded, size: 18),
            label: Text(
              state.tripType == 'PICKUP'
                  ? l.driver_tracking_follow_pickup
                  : l.driver_tracking_follow_dropoff,
              style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 14,
                  fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 8),

          // Report radar button
          OutlinedButton.icon(
            onPressed: state.isSubmittingRadar
                ? null
                : () => _reportRadar(context, l),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 44),
              side: const BorderSide(color: Color(0xFFFF6000)),
              foregroundColor: const Color(0xFFFF6000),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            icon: state.isSubmittingRadar
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Color(0xFFFF6000)),
                  )
                : const Icon(Icons.radar_rounded, size: 18),
            label: Text(
              l.driver_radar_report,
              style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 14,
                  fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed:
                state.isFinishing ? null : () => _confirmFinish(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.error,
          disabledBackgroundColor:
              AppColors.error.withValues(alpha: 0.50),
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        icon: state.isFinishing
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: Colors.white),
              )
            : const Icon(Icons.stop_circle_rounded,
                color: Colors.white, size: 20),
        label: Text(
          state.isFinishing ? S.of(context).driver_finishing_trip : S.of(context).driver_finish_trip,
          style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.white),
        ),
          ),
        ],
      ),
    );
  }

  Future<void> _reportRadar(BuildContext context, S l) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 32),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(24)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                    color: const Color(0xFFFF6000).withValues(alpha: 0.10),
                    shape: BoxShape.circle),
                child: const Icon(Icons.radar_rounded,
                    size: 28, color: Color(0xFFFF6000)),
              ),
              const SizedBox(height: 14),
              Text(l.driver_radar_confirm_title,
                  style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textColor)),
              const SizedBox(height: 8),
              Text(l.driver_radar_confirm_body,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 13,
                      height: 1.6,
                      color: AppColors.descriptionColor)),
              const SizedBox(height: 22),
              Row(children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context, false),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.strokeColor),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      minimumSize: const Size(0, 44),
                    ),
                    child: Text(l.common_cancel,
                        style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textColor)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context, true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF6000),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      minimumSize: const Size(0, 44),
                    ),
                    child: Text(l.driver_radar_report,
                        style: const TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                  ),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final cubit = context.read<BusDriverCubit>();
    final result = await cubit.submitRadar();
    if (!context.mounted) return;
    final msg = switch (result) {
      RadarSubmitResult.success => l.driver_radar_submitted,
      RadarSubmitResult.alreadyExists => l.driver_radar_already_exists,
      RadarSubmitResult.rateLimited => l.driver_radar_rate_limited,
      RadarSubmitResult.noLocation => l.driver_radar_no_location,
      _ => l.driver_radar_submitted,
    };
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg,
          style: const TextStyle(
              fontFamily: AppConstants.fontFamily, fontWeight: FontWeight.w600)),
      backgroundColor: result == RadarSubmitResult.success
          ? AppColors.success
          : AppColors.error,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
  }

  Future<void> _confirmFinish(BuildContext context) async {
    final cubit = context.read<BusDriverCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 32),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(24)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: 0.08),
                    shape: BoxShape.circle),
                child: const Icon(Icons.stop_circle_rounded,
                    size: 32, color: AppColors.error),
              ),
              const SizedBox(height: 16),
              Text(S.of(context).driver_finish_dialog_title,
                  style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textColor)),
              const SizedBox(height: 8),
              Text(
                S.of(context).driver_finish_dialog_body,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 13,
                    height: 1.6,
                    color: AppColors.descriptionColor),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context, false),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                            color: AppColors.strokeColor),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        minimumSize: const Size(0, 46),
                      ),
                      child: Text(S.of(context).common_cancel,
                          style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textColor)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        minimumSize: const Size(0, 46),
                      ),
                      child: Text(S.of(context).driver_confirm_finish,
                          style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontWeight: FontWeight.w700,
                              color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (confirmed == true && context.mounted) {
      cubit.finishTrip();
    }
  }
}
