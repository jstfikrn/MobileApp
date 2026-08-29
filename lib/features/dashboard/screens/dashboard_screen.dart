import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/bottom_nav_bar.dart';
import '../widgets/app_header.dart';
import '../widgets/device_card.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/quick_shortcuts.dart';
import '../widgets/last_route_card.dart';
import '../widgets/stats_row.dart';
import '../widgets/explore_banner.dart';
import '../../trips/screens/trips_screen.dart';

/// Main dashboard screen — the entry point of the JustRide app.
///
/// Composites all the dashboard widgets into a single scrollable view and
/// wires the [JustRideBottomNavBar].
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppHeader(),
      body: _buildBody(),
      bottomNavigationBar: JustRideBottomNavBar(
        currentIndex: _navIndex,
        onTap: (i) {
          if (i == 1) {
            Navigator.of(context).pushNamed('/trips').then((_) {
              if (mounted) setState(() => _navIndex = 0);
            });
          } else if (i == 3) {
            Navigator.of(context).pushNamed('/device').then((_) {
              if (mounted) setState(() => _navIndex = 0);
            });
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

        // ── Device connection card ─────────────────────────────────────────
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(child: DeviceCard()),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingXl)),

        // ── "Where to?" header row ─────────────────────────────────────────
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Where to?', style: AppTextStyles.headingLarge),
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    children: [
                      Text('View Map', style: AppTextStyles.accentMedium),
                      const SizedBox(width: 2),
                      const Icon(Icons.chevron_right_rounded,
                          color: AppColors.primary, size: 18),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingMd)),

        // ── Search bar ────────────────────────────────────────────────────
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(child: SearchBarWidget()),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingMd)),

        // ── Quick shortcuts ───────────────────────────────────────────────
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(child: QuickShortcuts()),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingXl)),

        // ── Last route card ───────────────────────────────────────────────
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(child: LastRouteCard()),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingMd)),

        // ── Stats row ─────────────────────────────────────────────────────
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(child: StatsRow()),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: AppConstants.spacingMd)),

        // ── Explore banner ────────────────────────────────────────────────
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
          sliver: SliverToBoxAdapter(child: ExploreBanner()),
        ),

        // Bottom breathing room
        const SliverToBoxAdapter(
          child: SizedBox(height: AppConstants.spacingSection),
        ),
      ],
    );
  }
}
