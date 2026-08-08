import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/app/theme/app_text_styles.dart';
import 'package:seekho_khelo_jeeto/shared/widgets/typography/app_text.dart';

class AppSubtitle extends StatelessWidget {
  const AppSubtitle(this.text, {super.key, this.color, this.textAlign, this.maxLines, this.overflow});

  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    return AppText(
      text,
      style: AppTextStyles.subtitle,
      color: color,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
