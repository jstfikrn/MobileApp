import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';

/// The main device info card showing the device image on the left
/// and status details on the right.
class DeviceInfoCard extends StatelessWidget {
  const DeviceInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left: Device mockup
          const _DeviceMockup(),
          const SizedBox(width: AppConstants.spacingLg),
          
          // Right: Device details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and connection status
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('JustRide Pro', style: AppTextStyles.headingMedium),
                    const Spacer(),
                    const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary, size: 20),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.bluetooth_connected_rounded, color: AppColors.primary, size: 14),
                    const SizedBox(width: 4),
                    Text('Connected', style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary)),
                    const SizedBox(width: 2),
                    const Icon(Icons.chevron_right_rounded, color: AppColors.primary, size: 14),
                  ],
                ),
                const SizedBox(height: 24),
                
                // Battery
                _InfoRow(
                  icon: Icons.battery_charging_full_rounded,
                  title: 'Battery',
                  value: '82%',
                  subtitle: '2h 15m remaining',
                  valueColor: AppColors.primary,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Divider(color: AppColors.border, height: 1),
                ),
                
                // Connection
                _InfoRow(
                  icon: Icons.bluetooth_rounded,
                  title: 'Connection',
                  value: 'Strong',
                  subtitle: 'BLE 5.2',
                  valueColor: AppColors.primary,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Divider(color: AppColors.border, height: 1),
                ),
                
                // Firmware
                _InfoRow(
                  icon: Icons.memory_rounded,
                  title: 'Firmware',
                  value: 'v1.2.3',
                  subtitle: 'Up to date',
                  valueColor: AppColors.primary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.valueColor,
  });

  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.labelSmall),
              const SizedBox(height: 2),
              Text(value, style: AppTextStyles.bodyMedium.copyWith(color: valueColor, fontWeight: FontWeight.w600)),
              Text(subtitle, style: AppTextStyles.labelSmall.copyWith(fontSize: 10)),
            ],
          ),
        ),
        const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary, size: 20),
      ],
    );
  }
}

/// A pure-Flutter painted mockup of the JustRide Pro device
class _DeviceMockup extends StatelessWidget {
  const _DeviceMockup();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 190,
      decoration: BoxDecoration(
        color: const Color(0xFF222222), // Dark casing
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF333333), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          children: [
            // Screen area
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF111111), width: 1),
                ),
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    // Top bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('JustRide', style: AppTextStyles.labelSmall.copyWith(fontSize: 8, fontStyle: FontStyle.italic)),
                        Row(
                          children: [
                            const Icon(Icons.bluetooth, color: Colors.white, size: 8),
                            const SizedBox(width: 2),
                            Container(width: 12, height: 6, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(1))),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Arrow
                    const Icon(Icons.turn_right_rounded, color: AppColors.primary, size: 40),
                    const SizedBox(height: 4),
                    Text('300 m', style: AppTextStyles.headingSmall.copyWith(fontSize: 16)),
                    Text('TURN RIGHT', style: AppTextStyles.labelSmall.copyWith(fontSize: 7, color: AppColors.primary)),
                    const Spacer(),
                    // Bottom stats
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('42', style: AppTextStyles.headingSmall.copyWith(fontSize: 14)),
                            Text('km/h', style: AppTextStyles.labelSmall.copyWith(fontSize: 6, color: AppColors.primary)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('10.2 km', style: AppTextStyles.labelSmall.copyWith(fontSize: 8, color: Colors.white)),
                            Text('21 min', style: AppTextStyles.labelSmall.copyWith(fontSize: 8, color: Colors.white)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Hardware buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _HardwareButton(),
                _HardwareButton(),
                _HardwareButton(),
              ],
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}

class _HardwareButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF1A1A1A),
        border: Border.all(color: const Color(0xFF2A2A2A), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF333333), width: 1),
          ),
        ),
      ),
    );
  }
}
