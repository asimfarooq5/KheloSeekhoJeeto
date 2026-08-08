import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/app/theme/app_spacing.dart';
import 'package:seekho_khelo_jeeto/app/theme/app_text_styles.dart';
import 'package:seekho_khelo_jeeto/shared/widgets/typography/app_text.dart';

class MithuAvatar extends StatelessWidget {
  const MithuAvatar({super.key, this.diameter = AppSpacing.xxl * 3});

  final double diameter;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: diameter,
          height: diameter,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: colorScheme.primaryContainer, shape: BoxShape.circle),
          child: Text('🦜', style: TextStyle(fontSize: diameter / 2)),
        ),
        const SizedBox(height: AppSpacing.sm),
        const AppText('Mithu', style: AppTextStyles.title),
      ],
    );
  }
}
