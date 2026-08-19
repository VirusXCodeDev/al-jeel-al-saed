import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/url_utils.dart';
import '../../data/models/bus_driver_model.dart';
import '../cubit/bus_driver_cubit.dart';
import '../cubit/bus_driver_state.dart';

class TripStudentsScreen extends StatefulWidget {
  const TripStudentsScreen({super.key});

  @override
  State<TripStudentsScreen> createState() => _TripStudentsScreenState();
}

class _TripStudentsScreenState extends State<TripStudentsScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BusDriverCubit, BusDriverState>(
      builder: (context, state) {
        if (state is! BusDriverTripActive) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator(color: AppColors.primary)),
          );
        }

        final l = S.of(context);
        final isPickup = state.tripType == 'PICKUP';
        final color = isPickup ? AppColors.primary : AppColors.secondary;
        final total = state.students.length;
        final done = state.pickedUpCount;

        final filtered = _query.isEmpty
            ? state.students
            : state.students
                .where((s) => (s.name ?? '').contains(_query))
                .toList();

        final pending = filtered.where((s) => !s.pickedUp).toList();
        final picked = filtered.where((s) => s.pickedUp).toList();

        return Scaffold(
          backgroundColor: AppColors.background,
          extendBodyBehindAppBar: true,
          appBar: _TrackingAppBar(
            title: isPickup ? l.driver_tracking_pickup_title : l.driver_tracking_dropoff_title,
            color: color,
          ),
          body: Column(
            children: [
              _ProgressHeader(
                done: done,
                total: total,
                color: color,
                allDone: state.allPickedUp,
                isPickup: isPickup,
              ),
              _SearchBar(
                controller: _searchCtrl,
                hint: l.driver_tracking_search_hint,
                onChanged: (v) => setState(() => _query = v),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? _EmptySearch(query: _query)
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                        children: [
                          if (pending.isNotEmpty) ...[
                            _SectionDivider(
                              label: l.driver_tracking_section_pending,
                              count: pending.length,
                              color: AppColors.secondary,
                            ),
                            ...pending.map(
                              (s) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: _StudentCard(
                                  student: s,
                                  isPickup: isPickup,
                                  onPickup: () => context
                                      .read<BusDriverCubit>()
                                      .markPickup(s.studentId),
                                ),
                              ),
                            ),
                          ],
                          if (picked.isNotEmpty) ...[
                            _SectionDivider(
                              label: l.driver_tracking_section_done,
                              count: picked.length,
                              color: AppColors.success,
                            ),
                            ...picked.map(
                              (s) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: _StudentCard(
                                  student: s,
                                  isPickup: isPickup,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ── Transparent AppBar with glass back button ─────────────────────────────────

class _TrackingAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Color color;

  const _TrackingAppBar({required this.title, required this.color});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leading: _GlassBackButton(color: color),
      title: Text(
        title,
        style: const TextStyle(
          fontFamily: AppConstants.fontFamily,
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _GlassBackButton extends StatelessWidget {
  final Color color;
  const _GlassBackButton({required this.color});

  @override
  Widget build(BuildContext context) {
    final buttonSize = 40.0;
    return Container(
      margin: const EdgeInsets.all(8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Navigator.pop(context),
          borderRadius: BorderRadius.circular(buttonSize / 2),
          splashColor: Colors.white.withValues(alpha: 0.20),
          highlightColor: Colors.white.withValues(alpha: 0.12),
          child: ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12, tileMode: TileMode.mirror),
              child: Container(
                width: buttonSize,
                height: buttonSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.18),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.35),
                    width: 1.5,
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Progress Header (gradient banner) ────────────────────────────────────────

class _ProgressHeader extends StatelessWidget {
  final int done;
  final int total;
  final Color color;
  final bool allDone;
  final bool isPickup;

  const _ProgressHeader({
    required this.done,
    required this.total,
    required this.color,
    required this.allDone,
    required this.isPickup,
  });

  @override
  Widget build(BuildContext context) {
    final pct = total == 0 ? 0.0 : done / total;
    final remaining = total - done;
    final effectiveColor = allDone ? AppColors.success : color;
    final statusBarH = MediaQuery.of(context).padding.top;
    final appBarH = kToolbarHeight;
    final l = S.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        20,
        statusBarH + appBarH + 12,
        20,
        24,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [effectiveColor, effectiveColor.withValues(alpha: 0.78)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Progress stats row
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Circular ring
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: pct),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                builder: (_, v, c) => CustomPaint(
                  painter: _WhiteRingPainter(progress: v),
                  child: SizedBox(
                    width: 92,
                    height: 92,
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$done',
                            style: const TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              height: 1.0,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '/ $total',
                            style: TextStyle(
                              fontFamily: AppConstants.fontFamily,
                              fontSize: 12,
                              color: Colors.white.withValues(alpha: 0.70),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 20),

              // Text stats
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      allDone
                          ? l.driver_tracking_all_done
                          : '${(pct * 100).round()}% مكتمل',
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _StatRow(
                      icon: Icons.check_circle_rounded,
                      label: isPickup
                          ? '$done ${l.driver_tracking_badge_picked}'
                          : '$done ${l.driver_tracking_badge_dropped}',
                    ),
                    const SizedBox(height: 6),
                    _StatRow(
                      icon: Icons.hourglass_top_rounded,
                      label: isPickup
                          ? '$remaining ${l.driver_tracking_section_pending}'
                          : '$remaining ${l.driver_tracking_section_pending}',
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // Linear progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: pct),
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutCubic,
              builder: (_, v, c) => LinearProgressIndicator(
                value: v,
                minHeight: 7,
                backgroundColor: Colors.white.withValues(alpha: 0.22),
                valueColor: const AlwaysStoppedAnimation(Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const _StatRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 14),
        const SizedBox(width: 6),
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

// ── White ring painter ────────────────────────────────────────────────────────

class _WhiteRingPainter extends CustomPainter {
  final double progress;
  const _WhiteRingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 14) / 2;
    const strokeWidth = 7.0;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.20)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_WhiteRingPainter old) => old.progress != progress;
}

// ── Search bar ────────────────────────────────────────────────────────────────

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;

  const _SearchBar({
    required this.controller,
    required this.hint,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textDirection: TextDirection.rtl,
        style: const TextStyle(
          fontFamily: AppConstants.fontFamily,
          fontSize: 14,
          color: AppColors.textColor,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            color: AppColors.descriptionColor,
            fontSize: 14,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: AppColors.descriptionColor,
            size: 20,
          ),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear_rounded,
                      color: AppColors.descriptionColor, size: 18),
                  onPressed: () {
                    controller.clear();
                    onChanged('');
                  },
                )
              : null,
          filled: true,
          fillColor: AppColors.fillColor.withValues(alpha: 0.55),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }
}

// ── Section divider ───────────────────────────────────────────────────────────

class _SectionDivider extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _SectionDivider({
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 10),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 18,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textColor,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                fontFamily: AppConstants.fontFamily,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Divider(
              color: AppColors.strokeColor.withValues(alpha: 0.4),
              thickness: 1,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Student card ──────────────────────────────────────────────────────────────

class _StudentCard extends StatelessWidget {
  final TripStudentModel student;
  final bool isPickup;
  final VoidCallback? onPickup;

  const _StudentCard({
    required this.student,
    required this.isPickup,
    this.onPickup,
  });

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final picked = student.pickedUp;
    final statusColor = picked ? AppColors.success : AppColors.secondary;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: picked
            ? AppColors.success.withValues(alpha: 0.05)
            : AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: picked
              ? AppColors.success.withValues(alpha: 0.25)
              : AppColors.strokeColor.withValues(alpha: 0.30),
        ),
        boxShadow: picked
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
      ),
      child: Row(
        children: [
          // Avatar + status dot
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: AppColors.splashBg,
                backgroundImage: student.image != null
                    ? NetworkImage(encodeUrl(student.image!))
                    : null,
                child: student.image == null
                    ? Text(
                        _initial(student.name),
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      )
                    : null,
              ),
              Positioned(
                bottom: -3,
                right: -3,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(
                    picked ? Icons.check_rounded : Icons.schedule_rounded,
                    color: Colors.white,
                    size: 11,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 14),

          // Info column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name ?? 'غير محدد',
                  style: TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: picked ? AppColors.success : AppColors.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                if (picked && student.pickedAt != null)
                  Row(
                    children: [
                      Icon(Icons.access_time_rounded,
                          size: 12,
                          color: AppColors.success.withValues(alpha: 0.8)),
                      const SizedBox(width: 4),
                      Text(
                        '${l.driver_tracking_picked_at_prefix} ${_formatTime(student.pickedAt!)}',
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 11,
                          color: AppColors.success,
                        ),
                      ),
                    ],
                  )
                else if (!picked && student.parentPhone != null)
                  GestureDetector(
                    onTap: () => _callPhone(student.parentPhone!),
                    behavior: HitTestBehavior.opaque,
                    child: Row(
                      children: [
                        Icon(Icons.phone_rounded,
                            size: 12,
                            color: AppColors.primary.withValues(alpha: 0.75)),
                        const SizedBox(width: 4),
                        Text(
                          student.parentPhone!,
                          style: TextStyle(
                            fontFamily: AppConstants.fontFamily,
                            fontSize: 11,
                            color: AppColors.primary.withValues(alpha: 0.85),
                            decoration: TextDecoration.underline,
                            decorationColor:
                                AppColors.primary.withValues(alpha: 0.4),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  const SizedBox.shrink(),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // Action badge / pickup button
          if (picked)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                isPickup ? l.driver_tracking_badge_picked : l.driver_tracking_badge_dropped,
                style: const TextStyle(
                  fontFamily: AppConstants.fontFamily,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.success,
                ),
              ),
            )
          else
            GestureDetector(
              onTap: onPickup,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.30),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  l.driver_tracking_pickup_btn,
                  style: const TextStyle(
                    fontFamily: AppConstants.fontFamily,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _initial(String? name) {
    if (name == null || name.isEmpty) return '؟';
    return name[0];
  }

  String _formatTime(String iso) {
    final dt = DateTime.tryParse(iso)?.toLocal();
    if (dt == null) return '';
    return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _callPhone(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }
}

// ── Empty search state ────────────────────────────────────────────────────────

class _EmptySearch extends StatelessWidget {
  final String query;
  const _EmptySearch({required this.query});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: AppColors.splashBg,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.search_off_rounded,
                size: 38, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          Text(
            'لا توجد نتائج لـ "$query"',
            style: const TextStyle(
              fontFamily: AppConstants.fontFamily,
              fontSize: 14,
              color: AppColors.descriptionColor,
            ),
          ),
        ],
      ),
    );
  }
}
