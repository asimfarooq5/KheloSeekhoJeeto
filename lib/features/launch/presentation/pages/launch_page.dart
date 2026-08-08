import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/app/theme/app_spacing.dart';
import 'package:seekho_khelo_jeeto/app/theme/app_text_styles.dart';
import 'package:seekho_khelo_jeeto/core/constants/app_constants.dart';
import 'package:seekho_khelo_jeeto/shared/widgets/typography/app_text.dart';

import '../widgets/continue_button.dart';
import '../widgets/mithu_avatar.dart';
import '../widgets/welcome_message.dart';

class LaunchPage extends StatelessWidget {
  const LaunchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AppText(AppConstants.appName, style: AppTextStyles.title),
            SizedBox(height: AppSpacing.xxl),
            MithuAvatar(),
            SizedBox(height: AppSpacing.lg),
            WelcomeMessage(),
            SizedBox(height: AppSpacing.xxl),
            ContinueButton(label: 'Shuru Karein'),
          ],
        ),
      ),
    );
  }
}
