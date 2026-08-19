import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:app/core/localizations/generated/l10n.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/utils/app_constants.dart';
import '../cubit/bus_tracking_cubit.dart';
import '../cubit/bus_tracking_state.dart';

class BusTrackingFullMapScreen extends StatefulWidget {
  const BusTrackingFullMapScreen({super.key});

  @override
  State<BusTrackingFullMapScreen> createState() =>
      _BusTrackingFullMapScreenState();
}

class _BusTrackingFullMapScreenState extends State<BusTrackingFullMapScreen> {
  GoogleMapController? _controller;
  static const _defaultCenter = LatLng(30.0444, 31.2357);

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          l.home_today_trip,
          style: const TextStyle(
            fontFamily: AppConstants.fontFamily,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: BlocConsumer<BusTrackingCubit, BusTrackingState>(
        listenWhen: (prev, curr) =>
            curr is BusTrackingLive &&
            prev is BusTrackingLive &&
            (curr.busLat != prev.busLat || curr.busLng != prev.busLng),
        listener: (context, state) {
          if (state is! BusTrackingLive) return;
          final lat = state.busLat;
          final lng = state.busLng;
          if (lat != null && lng != null) {
            _controller?.animateCamera(
              CameraUpdate.newLatLng(LatLng(lat, lng)),
            );
          }
        },
        builder: (context, state) {
          if (state is! BusTrackingLive) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          final lat = state.busLat;
          final lng = state.busLng;
          final center = lat != null && lng != null
              ? LatLng(lat, lng)
              : _defaultCenter;

          final Set<Marker> markers = {};
          if (lat != null && lng != null) {
            markers.add(Marker(
              markerId: const MarkerId('bus'),
              position: LatLng(lat, lng),
              icon: BitmapDescriptor.defaultMarkerWithHue(
                  BitmapDescriptor.hueBlue),
              infoWindow: InfoWindow(title: state.trip.busNumber ?? ''),
            ));
          }

          return Stack(
            children: [
              GoogleMap(
                initialCameraPosition:
                    CameraPosition(target: center, zoom: 16),
                markers: markers,
                myLocationButtonEnabled: false,
                zoomControlsEnabled: true,
                mapToolbarEnabled: false,
                compassEnabled: true,
                onMapCreated: (c) => _controller = c,
              ),
              Positioned(
                bottom: 16 + MediaQuery.of(context).padding.bottom,
                left: 16,
                right: 16,
                child: _TripInfoOverlay(state: state),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ── Trip info overlay card (shown over the full-screen map) ───────────────────

class _TripInfoOverlay extends StatelessWidget {
  final BusTrackingLive state;
  const _TripInfoOverlay({required this.state});

  @override
  Widget build(BuildContext context) {
    final l = S.of(context);
    final trip = state.trip;

    final statusColor = state.pickedUp
        ? AppColors.success
        : state.arriving
            ? AppColors.secondary
            : AppColors.primary;

    final statusIcon = state.pickedUp
        ? Icons.check_circle_rounded
        : Icons.directions_bus_rounded;

    final statusText = state.pickedUp
        ? l.home_bus_picked_up
        : state.arriving
            ? l.home_bus_arriving
            : l.home_bus_title;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child: Icon(statusIcon, color: statusColor, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      statusText,
                      style: TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: state.pickedUp
                            ? AppColors.success
                            : AppColors.textColor,
                      ),
                    ),
                    if (state.etaMinutes != null &&
                        !state.arriving &&
                        !state.pickedUp)
                      Text(
                        '${l.home_bus_eta_prefix}${l.home_bus_eta_minutes('${state.etaMinutes}')}',
                        style: const TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          fontSize: 12,
                          color: AppColors.descriptionColor,
                        ),
                      ),
                  ],
                ),
              ),
              if (!state.wsConnected)
                const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: AppColors.descriptionColor),
                ),
            ],
          ),
          if (trip.busNumber != null || trip.driverName != null) ...[
            const Divider(height: 20, color: AppColors.fillColor),
            Row(
              children: [
                if (trip.busNumber != null) ...[
                  const Icon(Icons.directions_bus_rounded,
                      size: 14, color: AppColors.descriptionColor),
                  const SizedBox(width: 4),
                  Text(
                    trip.busNumber!,
                    style: const TextStyle(
                      fontFamily: AppConstants.fontFamily,
                      fontSize: 12,
                      color: AppColors.descriptionColor,
                    ),
                  ),
                ],
                if (trip.busNumber != null && trip.driverName != null)
                  const SizedBox(width: 16),
                if (trip.driverName != null) ...[
                  const Icon(Icons.person_rounded,
                      size: 14, color: AppColors.descriptionColor),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      trip.driverName!,
                      style: const TextStyle(
                        fontFamily: AppConstants.fontFamily,
                        fontSize: 12,
                        color: AppColors.descriptionColor,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}
