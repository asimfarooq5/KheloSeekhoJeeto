import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/app/theme/app_spacing.dart';
import 'package:seekho_khelo_jeeto/shared/widgets/typography/caption.dart';

enum AvatarVariant { placeholder, image, initials }

class Avatar extends StatelessWidget {
  const Avatar.placeholder({super.key, this.size = AppSpacing.xxl})
      : variant = AvatarVariant.placeholder,
        imageUrl = null,
        initials = null;

  const Avatar.image({super.key, required this.imageUrl, this.size = AppSpacing.xxl})
      : variant = AvatarVariant.image,
        initials = null;

  const Avatar.initials({super.key, required this.initials, this.size = AppSpacing.xxl})
      : variant = AvatarVariant.initials,
        imageUrl = null;

  final AvatarVariant variant;
  final String? imageUrl;
  final String? initials;
  final double size;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    final Widget content = switch (variant) {
      AvatarVariant.image => ClipOval(
          child: Image.network(imageUrl!, width: size, height: size, fit: BoxFit.cover),
        ),
      AvatarVariant.initials => Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(color: colorScheme.primaryContainer, shape: BoxShape.circle),
          child: AppCaption(initials!, color: colorScheme.onPrimaryContainer),
        ),
      AvatarVariant.placeholder => Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(color: colorScheme.surfaceContainerHighest, shape: BoxShape.circle),
          child: Icon(Icons.person, color: colorScheme.onSurfaceVariant, size: size / 2),
        ),
    };

    return SizedBox(width: size, height: size, child: content);
  }
}
