import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:app/core/api/api_service.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import 'package:app/core/utils/dimensions.dart';
import 'package:app/core/utils/text_styles.dart';
import 'package:app/core/widgets/custom_app_bar.dart';
import '../../data/datasources/bus_tracking_datasource.dart';
import '../cubit/bus_tracking_cubit.dart';
import '../cubit/bus_tracking_state.dart';
import 'bus_tracking_full_map_screen.dart';

class BusTripScreen extends StatelessWidget {
  const BusTripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          BusTrackingCubit(BusTrackingDatasource(ApiService()))..load(),
      child: const _BusTripView(),
    );
  }
}

class _BusTripView extends StatelessWidget {
  const _BusTripView();

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: l.home_today_trip),
      body: BlocBuilder<BusTrackingCubit, BusTrackingState>(
        builder: (context, state) {
          return switch (state) {
            BusTrackingLive s => _LiveView(state: s),
            BusTrackingNoActiveTrip s => _InfoCard(
                icon: Icons.directions_bus_outlined,
                color: AppColors.descriptionColor,
                title: l.home_bus_no_trip,
                subtitle: s.busNumber != null ? '${l.home_bus_number} ${s.busNumber}' : null,
              ),
            BusTrackingNoBus() => _InfoCard(
                icon: Icons.no_transfer_rounded,
                color: AppColors.descriptionColor,
                title: l.home_bus_no_bus,
              ),
            _ => const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
          };
        },
      ),
    );
  }
}

// ── Live view ─────────────────────────────────────────────────────────────────

class _LiveView extends StatelessWidget {
  final BusTrackingLive state;
  const _LiveView({required this.state});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final trip = state.trip;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, 20 + MediaQuery.of(context).padding.bottom),
      child: Column(
        children: [
          // Live map
          _BusMapCard(state: state),
          const SizedBox(height: 16),
          // Status banner
          _StatusBanner(state: state),
          const SizedBox(height: 20),

          // Trip info card
          _DetailCard(children: [
            _DetailRow(
              icon: Icons.directions_bus_rounded,
              label: l.home_bus_number,
              value: trip.busNumber ?? '—',
            ),
            if (trip.driverName != null) ...[
              const _DividerLine(),
              _DetailRow(
                icon: Icons.person_rounded,
                label: l.home_bus_driver,
                value: trip.driverName!,
              ),
            ],
            if (trip.schoolName != null) ...[
              const _DividerLine(),
              _DetailRow(
                icon: Icons.school_rounded,
                label: trip.isPickup ? l.trip_destination : l.edit_profile_school_label,
                value: trip.schoolName!,
              ),
            ],
            if (state.nextStopName != null) ...[
              const _DividerLine(),
              _DetailRow(
                icon: Icons.location_on_rounded,
                label: l.trip_next_stop,
                value: state.nextStopName!,
                valueColor: AppColors.primary,
              ),
            ],
            if (state.etaMinutes != null && !state.arriving && !state.pickedUp) ...[
              const _DividerLine(),
              _DetailRow(
                icon: Icons.access_time_rounded,
                label: l.home_bus_eta_prefix.trimRight(),
                value: l.home_bus_eta_minutes('${state.etaMinutes}'),
                valueColor: AppColors.secondary,
              ),
            ],
          ]),

          if (!state.wsConnected) ...[
            const SizedBox(height: 12),
            _ReconnectingBadge(),
          ],
        ],
      ),
    );
  }
}

class _StatusBanner extends StatelessWidget {
  final BusTrackingLive state;
  const _StatusBanner({required this.state});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);

    final (icon, color, text) = state.pickedUp
        ? (Icons.check_circle_rounded, AppColors.success, l.home_bus_picked_up)
        : state.arriving
            ? (Icons.directions_bus_rounded, AppColors.secondary, l.home_bus_arriving)
            : (Icons.directions_bus_rounded, AppColors.primary, l.home_bus_title);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withValues(alpha: 0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: monsterBold(context).copyWith(
                    fontSize: Dimensions.fontSize16,
                    color: Colors.white,
                  ),
                ),
                if (state.etaMinutes != null && !state.arriving && !state.pickedUp)
                  Text(
                    '${l.home_bus_eta_prefix}${l.home_bus_eta_minutes('${state.etaMinutes}')}',
                    style: monsterRegular(context).copyWith(
                      fontSize: Dimensions.fontSize13,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Bus live map ──────────────────────────────────────────────────────────────

class _BusMapCard extends StatefulWidget {
  final BusTrackingLive state;
  const _BusMapCard({required this.state});

  @override
  State<_BusMapCard> createState() => _BusMapCardState();
}

class _BusMapCardState extends State<_BusMapCard> {
  GoogleMapController? _controller;
  static const _defaultCenter = LatLng(30.0444, 31.2357);

  @override
  void didUpdateWidget(_BusMapCard old) {
    super.didUpdateWidget(old);
    final lat = widget.state.busLat;
    final lng = widget.state.busLng;
    if (lat != null &&
        lng != null &&
        (lat != old.state.busLat || lng != old.state.busLng)) {
      _controller?.animateCamera(CameraUpdate.newLatLng(LatLng(lat, lng)));
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Set<Marker> _buildMarkers() {
    final lat = widget.state.busLat;
    final lng = widget.state.busLng;
    if (lat == null || lng == null) return {};
    return {
      Marker(
        markerId: const MarkerId('bus'),
        position: LatLng(lat, lng),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        infoWindow: InfoWindow(title: widget.state.trip.busNumber ?? ''),
      ),
    };
  }

  void _openFullMap(BuildContext context) {
    final cubit = context.read<BusTrackingCubit>();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: const BusTrackingFullMapScreen(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lat = widget.state.busLat;
    final lng = widget.state.busLng;
    final center =
        lat != null && lng != null ? LatLng(lat, lng) : _defaultCenter;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 250,
        child: Stack(
          children: [
            GoogleMap(
              initialCameraPosition:
                  CameraPosition(target: center, zoom: 15),
              markers: _buildMarkers(),
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              mapToolbarEnabled: false,
              compassEnabled: true,
              onMapCreated: (c) => _controller = c,
            ),
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: () => _openFullMap(context),
                child: Container(
                  padding: const EdgeInsets.all(8),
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
                  child: const Icon(
                    Icons.fullscreen_rounded,
                    size: 22,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shared widgets ────────────────────────────────────────────────────────────

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String? subtitle;
  const _InfoCard({required this.icon, required this.color, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: color.withValues(alpha: 0.4)),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: monsterSemiBold(context).copyWith(
                fontSize: Dimensions.fontSize16,
                color: AppColors.descriptionColor,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(
                subtitle!,
                style: monsterRegular(context).copyWith(
                  fontSize: Dimensions.fontSize13,
                  color: AppColors.descriptionColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  final List<Widget> children;
  const _DetailCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;
  const _DetailRow({required this.icon, required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 10),
          Text(
            label,
            style: monsterRegular(context).copyWith(
              fontSize: Dimensions.fontSize13,
              color: AppColors.descriptionColor,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: monsterSemiBold(context).copyWith(
              fontSize: Dimensions.fontSize14,
              color: valueColor ?? AppColors.textColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _DividerLine extends StatelessWidget {
  const _DividerLine();
  @override
  Widget build(BuildContext context) =>
      const Divider(color: AppColors.fillColor, height: 1);
}

class _ReconnectingBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.fillColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 12,
            height: 12,
            child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.descriptionColor),
          ),
          const SizedBox(width: 8),
          Text(
            l.home_bus_reconnecting,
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
