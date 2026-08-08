import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/app/theme/app_spacing.dart';
import 'package:seekho_khelo_jeeto/app/theme/app_text_styles.dart';
import 'package:seekho_khelo_jeeto/shared/widgets/typography/app_text.dart';

class WelcomeMessage extends StatelessWidget {
  const WelcomeMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AppText('Assalam-o-Alaikum!', style: AppTextStyles.headline, textAlign: TextAlign.center),
        SizedBox(height: AppSpacing.sm),
        AppText('Main Mithu hoon.', style: AppTextStyles.title, textAlign: TextAlign.center),
        SizedBox(height: AppSpacing.xs),
        AppText('Chalo mil kar seekhte hain!', style: AppTextStyles.body, textAlign: TextAlign.center),
      ],
    );
  }
}
