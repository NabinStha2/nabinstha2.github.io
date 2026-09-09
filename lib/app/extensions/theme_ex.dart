import 'package:flutter/material.dart';

import '../configs/colors.dart';
import '../configs/dimensions.dart';

const bold = FontWeight.w700;
const semiBold = FontWeight.w600;
const medium = FontWeight.w500;
const light = FontWeight.w300;

extension ThemeEx on BuildContext {
  ThemeData theme() {
    return ThemeData(
      fontFamily: "CascadiaCode",
      appBarTheme: appBarTheme(),
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.kPrimary,
      textTheme: textTheme().apply(
        bodyColor: AppColors.kBlack,
        displayColor: AppColors.kBlack,
      ),
      textSelectionTheme: textSelectionTheme(),
      colorScheme: colorScheme(),
      iconTheme: iconTheme(),
      highlightColor: AppColors.kTransparent,
      focusColor: AppColors.kSecondary.withValues(alpha: 0.4),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      inputDecorationTheme: inputDecorationTheme(),
    );
  }

  AppBarTheme appBarTheme() {
    return AppBarTheme(
      backgroundColor: AppColors.kTransparent,
      elevation: s0,
      titleTextStyle: Theme.of(this).textTheme.labelLarge!.copyWith(
            fontWeight: FontWeight.w700,
          ),
      foregroundColor: AppColors.kBlack,
      toolbarHeight: s100,
    );
  }

  InputDecorationTheme inputDecorationTheme() {
    return const InputDecorationTheme(
      filled: true,
      fillColor: AppColors.kTransparent,
      alignLabelWithHint: true,
    );
  }

  TextTheme textTheme() {
    return Theme.of(this).textTheme.copyWith(
          headlineLarge: headlineLarge,
          headlineMedium: headlineMedium,
          headlineSmall: headlineSmall,
          titleLarge: titleLarge,
          titleMedium: titleMedium,
          titleSmall: titleSmall,
          labelLarge: labelLarge,
          bodyLarge: bodyLarge,
          bodyMedium: bodyMedium,
          bodySmall: bodySmall,
        );
  }

  TextStyle get headlineLarge => const TextStyle(
        fontSize: s96,
        fontWeight: semiBold,
      );
  TextStyle get headlineMedium => const TextStyle(
        fontSize: s70,
        fontWeight: semiBold,
      );
  TextStyle get headlineSmall => const TextStyle(
        fontSize: s60,
        fontWeight: bold,
      );
  TextStyle get titleLarge => const TextStyle(
        fontSize: s42,
        fontWeight: bold,
      );
  TextStyle get titleMedium => const TextStyle(
        fontSize: s38,
        fontWeight: bold,
      );
  TextStyle get titleSmall => const TextStyle(
        fontSize: s32,
        fontWeight: bold,
      );
  TextStyle get labelLarge => const TextStyle(
        fontSize: s14,
        fontWeight: medium,
      );
  TextStyle get bodyLarge => const TextStyle(
        fontSize: s18,
        fontWeight: medium,
      );
  TextStyle get bodyMedium => const TextStyle(
        fontSize: s14,
        fontWeight: medium,
      );
  TextStyle get bodySmall => const TextStyle(
        fontSize: s12,
        fontWeight: medium,
      );

  TextSelectionThemeData textSelectionTheme() {
    return const TextSelectionThemeData(
      cursorColor: AppColors.kSecondary,
      selectionColor: AppColors.kSecondary,
      selectionHandleColor: AppColors.kSecondary,
    );
  }

  IconThemeData iconTheme() {
    return const IconThemeData(
      color: AppColors.kBlack,
    );
  }

  ColorScheme colorScheme() {
    return ColorScheme.fromSeed(
      seedColor: AppColors.kDeepBlack,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.kDeepBlack,
      onPrimary: AppColors.kPrimary,
      secondary: AppColors.kSecondary,
      onSecondary: AppColors.kDeepBlack,
      error: AppColors.kRed,
      onError: AppColors.kRed100,
      surface: AppColors.kPrimary,
      onSurface: AppColors.kBlack,
      outline: AppColors.grey600,
    );
  }
}
