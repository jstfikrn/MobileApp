import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/battery_indicator.dart';

/// Card showing the connected Bluetooth device name, status dot and battery.
class DeviceCard extends StatelessWidget {
  const DeviceCard({
    super.key,
    this.deviceName = AppConstants.deviceName,
    this.batteryPercent = AppConstants.batteryPercent,
    this.isConnected = true,
  });

  final String deviceName;
  final int batteryPercent;
  final bool isConnected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingLg,
        vertical: AppConstants.spacingMd,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Row(
        children: [
          // Bluetooth icon circle
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryContainer,
              border: Border.all(color: AppColors.primary, width: 1.5),
            ),
            child: const Icon(Icons.bluetooth_rounded, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: AppConstants.spacingMd),

          // Device info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(deviceName, style: AppTextStyles.headingSmall),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isConnected ? AppColors.connected : AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      isConnected ? 'Connected' : 'Disconnected',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: isConnected ? AppColors.connected : AppColors.textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Battery section
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Battery', style: AppTextStyles.labelSmall),
              const SizedBox(height: 4),
              Text(
                '$batteryPercent%',
                style: AppTextStyles.headingSmall.copyWith(
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 6),
              BatteryIndicator(percent: batteryPercent, showLabel: false),
            ],
          ),
          const SizedBox(width: AppConstants.spacingMd),

          // Chevron
          const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 20),
        ],
      ),
    );
  }
}
