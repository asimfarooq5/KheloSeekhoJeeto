import 'package:seekho_khelo_jeeto/app/theme/app_durations.dart';

abstract final class AppConstants {
  static const String appName = 'Seekho Khelo Jeeto';
  static const String appVersion = '1.0.0';

  static const Duration shortAnimationDuration = AppDurations.fast;
  static const Duration mediumAnimationDuration = AppDurations.medium;
  static const Duration longAnimationDuration = AppDurations.slow;

  static const double maxContentWidth = 1024;
}
