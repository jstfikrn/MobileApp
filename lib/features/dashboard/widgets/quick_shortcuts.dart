import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';

/// Four quick-destination shortcut chips: Home, Work, Favorites, Recent.
class QuickShortcuts extends StatelessWidget {
  const QuickShortcuts({super.key});

  static const List<_Shortcut> _shortcuts = [
    _Shortcut(icon: Icons.home_rounded, label: 'Home', subtitle: AppConstants.homeTime),
    _Shortcut(icon: Icons.work_rounded, label: 'Work', subtitle: AppConstants.workTime),
    _Shortcut(
      icon: Icons.star_border_rounded,
      label: 'Favorites',
      subtitle: '${AppConstants.favCount} places',
    ),
    _Shortcut(
      icon: Icons.history_rounded,
      label: 'Recent',
      subtitle: '${AppConstants.recentCount} places',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _shortcuts.map((s) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: _ShortcutChip(shortcut: s),
          ),
        );
      }).toList(),
    );
  }
}

// ── Shortcut data model ───────────────────────────────────────────────────────

class _Shortcut {
  const _Shortcut({
    required this.icon,
    required this.label,
    required this.subtitle,
  });
  final IconData icon;
  final String label;
  final String subtitle;
}

// ── Individual chip ───────────────────────────────────────────────────────────

class _ShortcutChip extends StatefulWidget {
  const _ShortcutChip({required this.shortcut});
  final _Shortcut shortcut;

  @override
  State<_ShortcutChip> createState() => _ShortcutChipState();
}

class _ShortcutChipState extends State<_ShortcutChip> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {},
      child: AnimatedContainer(
        duration: AppConstants.animFast,
        padding: const EdgeInsets.symmetric(vertical: AppConstants.spacingMd),
        decoration: BoxDecoration(
          color: _pressed ? AppColors.primaryContainer : AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          border: Border.all(
            color: _pressed ? AppColors.primary : AppColors.border,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(widget.shortcut.icon, color: AppColors.primary, size: 24),
            const SizedBox(height: 6),
            Text(
              widget.shortcut.label,
              style: AppTextStyles.labelLarge.copyWith(fontSize: 12),
            ),
            const SizedBox(height: 2),
            Text(widget.shortcut.subtitle, style: AppTextStyles.labelSmall),
          ],
        ),
      ),
    );
  }
}
