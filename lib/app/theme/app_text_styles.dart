import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  static const String fontFamily = 'Inter';

  static const TextStyle appBarTitle = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textPrimary,
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle screenTitle = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textPrimary,
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle screenTitleAccent = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.primary,
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textPrimary,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle sectionTitlePlain = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle modalTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle itemTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle itemTitlePrimary = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textPrimary,
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle body = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textPrimary,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodyPlain = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodyPrimary = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.primary,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodyMuted = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textSecondary,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodyHint = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.hint,
    fontSize: 15,
  );

  static const TextStyle input = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
  );

  static const TextStyle inputHint = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.hint,
    fontSize: 18,
  );

  static const TextStyle textButton = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
  );

  static const TextStyle smallAction = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.primary,
    fontSize: 13,
  );

  static const TextStyle captionHint = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.hint,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle date = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textSecondary,
    fontSize: 12,
  );

  static const TextStyle statLabel = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.primary,
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle statValue = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.primary,
    fontSize: 24,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    color: Colors.white,
    fontSize: 15,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle toast = TextStyle(
    fontFamily: fontFamily,
    color: Colors.black,
    fontSize: 17,
    fontWeight: FontWeight.w600,
  );
}
