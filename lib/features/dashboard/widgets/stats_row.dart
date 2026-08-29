import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';

/// Three side-by-side stat mini-cards: Device Battery, This Trip, Device Status.
class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: _BatteryStatCard()),
          SizedBox(width: AppConstants.spacingSm),
          Expanded(child: _TripStatCard()),
          SizedBox(width: AppConstants.spacingSm),
          Expanded(child: _DeviceStatusCard()),
        ],
      ),
    );
  }
}

// ── Shared card shell ─────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  const _StatCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: child,
    );
  }
}

// ── Battery stat ──────────────────────────────────────────────────────────────

class _BatteryStatCard extends StatelessWidget {
  const _BatteryStatCard();

  @override
  Widget build(BuildContext context) {
    const percent = AppConstants.batteryPercent;
    return _StatCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('DEVICE BATTERY', style: AppTextStyles.labelSmall),
              const Spacer(),
              const Icon(Icons.battery_charging_full_rounded,
                  size: 14, color: AppColors.textMuted),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '$percent%',
            style: AppTextStyles.displayMedium.copyWith(fontSize: 28),
          ),
          const SizedBox(height: 4),
          Text(AppConstants.batteryRemaining, style: AppTextStyles.labelSmall),
          const SizedBox(height: 8),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.radiusCircle),
            child: LinearProgressIndicator(
              value: percent / 100,
              backgroundColor: AppColors.border,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 5,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Trip stat ─────────────────────────────────────────────────────────────────

class _TripStatCard extends StatelessWidget {
  const _TripStatCard();

  @override
  Widget build(BuildContext context) {
    return _StatCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('THIS TRIP', style: AppTextStyles.labelSmall),
              const Spacer(),
              const Icon(Icons.show_chart_rounded, size: 14, color: AppColors.textMuted),
            ],
          ),
          const SizedBox(height: 8),
          Text(AppConstants.tripDistance,
              style: AppTextStyles.displayMedium.copyWith(fontSize: 22)),
          const SizedBox(height: 6),
          const _TripRow(icon: Icons.timer_outlined, value: AppConstants.tripTime),
          const SizedBox(height: 3),
          const _TripRow(icon: Icons.speed_rounded, value: AppConstants.tripSpeed),
        ],
      ),
    );
  }
}

class _TripRow extends StatelessWidget {
  const _TripRow({required this.icon, required this.value});
  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 12, color: AppColors.textMuted),
        const SizedBox(width: 4),
        Text(value, style: AppTextStyles.labelSmall),
      ],
    );
  }
}

// ── Device status ─────────────────────────────────────────────────────────────

class _DeviceStatusCard extends StatelessWidget {
  const _DeviceStatusCard();

  @override
  Widget build(BuildContext context) {
    return _StatCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('DEVICE STATUS', style: AppTextStyles.labelSmall),
              const Spacer(),
              const Icon(Icons.bluetooth_rounded, size: 14, color: AppColors.textMuted),
            ],
          ),
          const SizedBox(height: 8),
          // Connected badge
          Row(
            children: [
              const Icon(Icons.check_circle_rounded,
                  size: 14, color: AppColors.connected),
              const SizedBox(width: 4),
              Text(
                'Connected',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.connected,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const _StatusRow(label: 'Signal', child: _SignalBars(strength: 3)),
          const SizedBox(height: 3),
          _StatusRow(
            label: 'Firmware',
            child: Text(AppConstants.firmwareVersion,
                style: AppTextStyles.labelSmall),
          ),
        ],
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({required this.label, required this.child});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.labelSmall),
        child,
      ],
    );
  }
}

/// Minimal signal bars icon (3 bars filled green).
class _SignalBars extends StatelessWidget {
  const _SignalBars({required this.strength});
  final int strength; // 0–4

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(4, (i) {
        final active = i < strength;
        return Container(
          width: 3,
          height: 4.0 + i * 3,
          margin: const EdgeInsets.only(left: 2),
          decoration: BoxDecoration(
            color: active ? AppColors.primary : AppColors.border,
            borderRadius: BorderRadius.circular(1),
          ),
        );
      }),
    );
  }
}
