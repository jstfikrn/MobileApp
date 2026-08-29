import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/bottom_nav_bar.dart';
import '../widgets/device_info_card.dart';
import '../widgets/device_shortcuts.dart';
import '../widgets/device_action_tile.dart';
import '../widgets/device_health_card.dart';
import '../widgets/find_device_card.dart';

class DeviceScreen extends StatefulWidget {
  const DeviceScreen({super.key});

  @override
  State<DeviceScreen> createState() => _DeviceScreenState();
}

class _DeviceScreenState extends State<DeviceScreen> {
  int _navIndex = 3; // Device is index 3

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _DeviceAppBar(),
      body: _buildBody(),
      bottomNavigationBar: JustRideBottomNavBar(
        currentIndex: _navIndex,
        onTap: (i) {
          if (i == 3) return; // Already on Device
          
          if (i == 0) {
            Navigator.of(context).pushReplacementNamed('/dashboard');
          } else if (i == 1) {
            Navigator.of(context).pushReplacementNamed('/trips');
          } else {
            setState(() => _navIndex = i);
          }
        },
      ),
    );
  }

  Widget _buildBody() {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingMd)),

        // Device Info Card
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(child: DeviceInfoCard()),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingMd)),

        // Device Shortcuts
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(child: DeviceShortcuts()),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingMd)),

        // Customize Screens
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(
            child: DeviceActionTile(
              icon: Icons.display_settings_rounded,
              title: 'Customize Screens',
              subtitle: 'Choose what to show on your device',
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingMd)),

        // Button Settings
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(
            child: DeviceActionTile(
              icon: Icons.radio_button_checked_rounded,
              title: 'Button Settings',
              subtitle: 'Customize the actions for device buttons',
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingMd)),

        // Device Health
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(child: DeviceHealthCard()),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingMd)),

        // Find My Device
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(child: FindDeviceCard()),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingMd)),

        // Disconnect Device
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(
            child: DeviceActionTile(
              icon: Icons.link_off_rounded,
              title: 'Disconnect Device',
              subtitle: 'Disconnect from JustRide Pro',
              isDestructive: true,
            ),
          ),
        ),
        
        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingSection)),
      ],
    );
  }
}

class _DeviceAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: AppConstants.pagePadding,
        right: AppConstants.pagePadding,
        bottom: AppConstants.spacingSm,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('Device', style: AppTextStyles.headingLarge),
                Text(
                  'Manage your JustRide device',
                  style: AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary, size: 24),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 16),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined, color: AppColors.textPrimary, size: 24),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}
