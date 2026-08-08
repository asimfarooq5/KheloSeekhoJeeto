import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/app/theme/app_colors.dart';
import 'package:seekho_khelo_jeeto/app/theme/app_radius.dart';
import 'package:seekho_khelo_jeeto/app/theme/app_spacing.dart';
import 'package:seekho_khelo_jeeto/shared/widgets/typography/caption.dart';

enum AppBadgeVariant { success, warning, error, info }

class AppBadge extends StatelessWidget {
  const AppBadge({super.key, required this.label, this.variant = AppBadgeVariant.info});

  final String label;
  final AppBadgeVariant variant;

  Color _backgroundColor(ColorScheme colorScheme) => switch (variant) {
        AppBadgeVariant.success => AppColors.success,
        AppBadgeVariant.warning => AppColors.warning,
        AppBadgeVariant.error => colorScheme.error,
        AppBadgeVariant.info => AppColors.info,
      };

  Color _foregroundColor(ColorScheme colorScheme) => switch (variant) {
        AppBadgeVariant.success => AppColors.onSuccess,
        AppBadgeVariant.warning => AppColors.onWarning,
        AppBadgeVariant.error => colorScheme.onError,
        AppBadgeVariant.info => AppColors.onInfo,
      };

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
      decoration: BoxDecoration(
        color: _backgroundColor(colorScheme),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: AppCaption(label, color: _foregroundColor(colorScheme)),
    );
  }
}
