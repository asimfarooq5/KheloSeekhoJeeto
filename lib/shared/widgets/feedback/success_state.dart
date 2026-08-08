import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/app/theme/app_colors.dart';
import 'package:seekho_khelo_jeeto/app/theme/app_spacing.dart';
import 'package:seekho_khelo_jeeto/shared/widgets/typography/body.dart';
import 'package:seekho_khelo_jeeto/shared/widgets/typography/title.dart';

class SuccessState extends StatelessWidget {
  const SuccessState({super.key, required this.title, this.message});

  final String title;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.check_circle_outline, size: AppSpacing.xxl, color: AppColors.success),
            const SizedBox(height: AppSpacing.md),
            AppTitle(title, color: AppColors.success, textAlign: TextAlign.center),
            if (message != null) ...<Widget>[
              const SizedBox(height: AppSpacing.sm),
              AppBody(message!, color: colorScheme.onSurfaceVariant, textAlign: TextAlign.center),
            ],
          ],
        ),
      ),
    );
  }
}
