// text_styles.dart
import 'package:flutter/material.dart';
import 'app_constants.dart';

TextStyle monsterRegular(BuildContext context, {Color? color}) => TextStyle(
  fontFamily: AppConstants.fontFamily,
  fontWeight: FontWeight.w400,
  color: color ?? Theme.of(context).colorScheme.onSurface,
);

TextStyle monsterMedium(BuildContext context, {Color? color}) => TextStyle(
  fontFamily: AppConstants.fontFamily,
  fontWeight: FontWeight.w500,
  color: color ?? Theme.of(context).colorScheme.onSurface,
);

TextStyle monsterBold(BuildContext context, {Color? color}) => TextStyle(
  fontFamily: AppConstants.fontFamily,
  fontWeight: FontWeight.w700,
  color: color ?? Theme.of(context).colorScheme.onSurface,
);

TextStyle monsterSemiBold(BuildContext context, {Color? color}) => TextStyle(
  fontFamily: AppConstants.fontFamily,
  fontWeight: FontWeight.w600,
  color: color ?? Theme.of(context).colorScheme.onSurface,
);

TextStyle monsterExtraBold(BuildContext context, {Color? color}) => TextStyle(
  fontFamily: AppConstants.fontFamily,
  fontWeight: FontWeight.w800,
  color: color ?? Theme.of(context).colorScheme.onSurface,
);

TextStyle monsterBlack(BuildContext context, {Color? color}) => TextStyle(
  fontFamily: AppConstants.fontFamily,
  fontWeight: FontWeight.w900,
  color: color ?? Theme.of(context).colorScheme.onSurface,
);