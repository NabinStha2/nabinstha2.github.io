import 'package:flutter/material.dart';
import 'package:my_portfolio/app/extensions/color_ex.dart';

class AppColors {
  static final Color kPrimary = '#F4F4EF'.toColor();
  static final Color kSecondary = '#C7D3B6'.toColor();
  static final Color kPrimaryMedium = '#fdffa5'.toColor();
  static final Color kCoffee = '#6f4e37'.toColor();
  static const Color kTransparent = Colors.transparent;
  static const Color kTeal = Colors.teal;
  static final Color kTeal200 = Colors.teal.shade200;
  static const Color kBlossom = Color(0xFF50B7CD);
  static const Color kWhite = Colors.white;
  static const Color kBlack = Colors.black;
  static const Color kBlack12 = Colors.black12;
  static const Color kBlack26 = Colors.black26;
  static const Color kDeepBlack = Color(0xFF1F1E2F);
  static final Color kGrey50 = Colors.grey.shade50;
  static final Color kGrey100 = Colors.grey.shade100;
  static final Color kGrey300 = Colors.grey.shade300;
  static final Color kGrey500 = Colors.grey.shade500;
  static const Color kGrey = Colors.grey;
  static final Color kBlue50 = Colors.blue.shade50;
  static const Color kYellow = Colors.yellow;
  static final Color kYellow300 = Colors.yellow.shade300;
  static const Color kGreen = Colors.green;
  static final Color kGreen100 = Colors.green.shade100;
  static const Color kRed = Colors.red;
  static final Color kRed100 = Colors.red.shade100;
  static final Color kIndigo100 = Colors.indigo.shade100;

  static List<Color> kMenuColors = [
    kSecondary,
    kGreen100,
    kBlossom,
    kYellow300,
    kBlack26,
    kIndigo100,
  ];

  static List<Color> kToolColors = [
    kTeal200,
    kRed100,
    kIndigo100,
    kBlue50,
  ];

  // next one
  static const double primaryColorOpacity = 0.1;

  static const Color primaryColor = Color(0xFFF9F9F9);
  static const Color secondaryColor = Color(0xFF363636);
  static const Color accentColor = Color(0xFFFFFFFF);
  static const Color accentColor2 = Color(0xFFEEEEEE);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color black100 = Color(0xFF303030);
  static const Color textSelectionColor = Color(0xFF1C00FF);

  static const Color grey = Color(0xFFE1E1E1);
  static const Color grey100 = Color(0xFFE8E8E8);
  static const Color grey300 = Color(0xFFB6B7B9);
  static const Color grey500 = Color(0xFF868585);
  static const Color grey550 = Color(0xFF8F8E8E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF515151);
  static const Color grey750 = Color(0xFF474747);
  static const Color grey800 = Color(0xFF3D3D3D);

  // Green
  static const Color lightGreen = Color(0xFFE4FFE1);

  // Red
  static const Color errorRed = Color(0xFFFF2019);

  // Project Primary Colors
  // static const Color disneyPlus = Color(0xFF000000);
  static const Color disneyPlus = Color(0xFFB41100);

  static const Color nimbus = Color(0xFFF6C350);
  static const Color nimbusNavTitle = AppColors.black;
  static const Color nimbusSelectedNavTitle = Color(0xFFF6C350);

  static const Color foodybite = Color(0xFF6B79F6);
  static const Color foodybiteNavTitle = Color(0xFFB2B9CF);
  static const Color foodybiteSelectedNavTitle = Color(0xFF212455);
  static const Color foodybiteAppLogo = Color(0xFF808BF6);

  static const Color flutter_catalog = Color(0xFF5A458D);
  static const Color flutterCatalogSelectedNavTitle = Color(0xFF7D54A9);
  static const Color flutterCatalogAppLogo = Color(0xFF7D54A9);

  static const Color login_catalog = Color(0xFFC95089);
  static const Color loginCatalogNavTitle = Color(0xFF2F3446);
  static const Color loginCatalogSelectedNavTitle = Color(0xFFC95089);
  static const Color loginCatalogAppLogo = Color(0xFFC95089);

  static const Color roam = Color(0xFF2762CB);
  static const Color roamNavTitle = Color(0xFF6F8D8C);
  static const Color roamSelectedNavTitle = Color(0xFF2E524B);
  static const Color roamAppLogo = Color(0xFF2762CB);

  static const Color drop = Color(0xFF6A53A1);
  static const Color dropNavTitle = Color(0xFF2A5A4A);
  static const Color dropSelectedNavTitle = Color(0xFFDC7F4A);
  static const Color dropAppLogo = Color(0xFFF5B843);

  static const Color aerium_v1 = Color(0xFF0E1319);
  static const Color aeriumV1NavTitle = Color(0xFF162726);

  static const Color aerium_v2 = primaryColor;
  static const Color aeriumV2NavTitle = Color(0xFFF6C350);
  static const Color aeriumV2SelectedNavTitle = Color(0xFFF6C350);

  static const Color otp_package = drop;
  static const Color otpPackageNavTitle = AppColors.black;
  static const Color otpPackageSelectedNavTitle = drop;
  static const Color otpPackageAppLogo = Color(0xFF8E7AEF);

  static const Color outfitr = Color(0xFF2DB8AF);
  static const Color outfitrNavTitle = Color(0xFF0A0E32);
  static const Color outfitrSelectedNavTitle = Color(0xFF377F8C);
  static const Color outfitrAppLogo = Color(0xFF2DB8AF);
}
