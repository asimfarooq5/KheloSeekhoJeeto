import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/app/theme/app_spacing.dart';
import 'package:seekho_khelo_jeeto/app/theme/app_text_styles.dart';
import 'package:seekho_khelo_jeeto/shared/widgets/typography/app_text.dart';

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key, this.size = AppSpacing.xl, this.message});

  final double size;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(color: colorScheme.primary),
          ),
          if (message != null) ...<Widget>[
            const SizedBox(height: AppSpacing.sm),
            AppText(message!, style: AppTextStyles.body, color: colorScheme.onSurfaceVariant),
          ],
        ],
      ),
    );
  }
}
