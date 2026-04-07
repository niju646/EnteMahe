import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mahe/core/theme/app_bar_theme.dart';
import 'package:mahe/core/theme/button_theme.dart';
import 'package:mahe/core/theme/colors/app_color_schemes.dart';
import 'package:mahe/core/theme/colors/app_colors.dart';
import 'package:mahe/core/theme/input_decoration_theme.dart';
import 'package:mahe/core/theme/text_theme.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: AppColorSchemes.light,
    fontFamily: GoogleFonts.poppins().fontFamily,
    brightness: Brightness.light,
    primarySwatch: Colors.blue,
    appBarTheme: AppAppBarTheme.appBarTheme,
    elevatedButtonTheme: AppButtonTheme.elevatedButtonTheme,
    inputDecorationTheme: lightInputDecorationTheme,
    outlinedButtonTheme: AppButtonTheme.outlinedButtonTheme,
    textTheme: AppTextTheme.lightTextTheme,
    scaffoldBackgroundColor: AppColors.background,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: AppColorSchemes.dark,
    brightness: Brightness.dark,
    primarySwatch: Colors.blue,
    fontFamily: GoogleFonts.poppins().fontFamily,
    textTheme: AppTextTheme.darkTextTheme,
  );
}
