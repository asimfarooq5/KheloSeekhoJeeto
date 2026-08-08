import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/app/theme/app_spacing.dart';
import 'package:seekho_khelo_jeeto/shared/widgets/buttons/app_button.dart';

class ContinueButton extends StatelessWidget {
  const ContinueButton({super.key, required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppSpacing.xxl,
      child: AppButton(label: label, onPressed: onPressed ?? () {}),
    );
  }
}
