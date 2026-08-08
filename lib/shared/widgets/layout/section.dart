import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/app/theme/app_spacing.dart';
import 'package:seekho_khelo_jeeto/shared/widgets/typography/heading.dart';

class Section extends StatelessWidget {
  const Section({super.key, this.title, required this.child, this.spacing = AppSpacing.sm});

  final String? title;
  final Widget child;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (title != null) ...<Widget>[
          AppHeading(title!),
          SizedBox(height: spacing),
        ],
        child,
      ],
    );
  }
}
