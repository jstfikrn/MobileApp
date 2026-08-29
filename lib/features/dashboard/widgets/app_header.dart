import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';

/// Top app-bar area containing the JustRide logo and notification bell.
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: _JustRideLogo(),
      actions: [_NotificationBell()],
    );
  }
}

// ── Logo ─────────────────────────────────────────────────────────────────────

class _JustRideLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'Just',
                style: AppTextStyles.brandLogo.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              TextSpan(
                text: 'Ride',
                style: AppTextStyles.brandLogo.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        Text(
          'RIDE  •  NAVIGATE  •  EXPLORE',
          style: AppTextStyles.brandTagline,
        ),
      ],
    );
  }
}

// ── Notification bell ─────────────────────────────────────────────────────────

class _NotificationBell extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 26),
        ),
        Positioned(
          top: 10,
          right: 10,
          child: Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
