import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:wholesumapp/app/app.router.dart';

import 'constants.dart';

extension StringExtension on String {
  String get capitalizeFirstCharacter =>
      "${this[0].toUpperCase()}${substring(1)}";

  String get removeUnderScore => replaceAll('_', ' ');

  String get titleCase =>
      split(' ').map((str) => str.capitalizeFirstCharacter).join(' ');

  String addCharAtPosition(String char, int position, {bool repeat = false}) {
    if (!repeat) {
      if (length < position) return this;
      final before = substring(0, position);
      final after = substring(position, length);
      return before + char + after;
    } else {
      if (position == 0) return this;
      final buffer = StringBuffer();
      for (var i = 0; i < length; i++) {
        if (i != 0 && i % position == 0) buffer.write(char);
        buffer.write(String.fromCharCode(runes.elementAt(i)));
      }
      return buffer.toString();
    }
  }

  String get stripHtml => replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '');
}

extension DateExt on DateTime {
  String get dateWithTime =>
      DateFormat('MMM dd, yyyy -').add_jm().format(this);
  String get dateWithoutTime => DateFormat('dd MMMM yyyy').format(this);
  String get date => DateFormat('yyyy-MM-dd').format(this);
  String get birthDate => DateFormat('d-MMMM').format(this);
  String get referral => DateFormat('MMM dd, yyyy - h:mm a').format(this);
}

extension BuildContextExt on BuildContext {
  TextTheme get textTheme => Theme.of(this).textTheme;

  TextStyle? get headlineLarge => textTheme.headlineLarge;
  TextStyle? get bodyMedium => textTheme.bodyMedium;

  TextStyle get tileTitleStyle => GoogleFonts.rubik(
      fontWeight: FontWeight.w400, fontSize: 16, color: kPrimaryColor);

  TextStyle get displaySmall => GoogleFonts.rubik(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: kSecondaryGrayColor);

  TextStyle get appBarTextStyle =>
      tileTitleStyle.copyWith(fontWeight: FontWeight.w500);

  double get height => MediaQuery.of(this).size.height;
  double get width => MediaQuery.of(this).size.width;

  void dismissTrey() => OverlaySupportEntry.of(this)!.dismiss();

  void nextFocus([FocusNode? focusNode]) =>
      FocusScope.of(this).requestFocus(focusNode);

  void unFocus() => FocusScope.of(this).unfocus();

  NavigatorObserver get navigatorObserver => StackedService.routeObserver;

  get onGenerateRoute => StackedRouter().onGenerateRoute;
  GlobalKey<NavigatorState>? get navigatorKey => StackedService.navigatorKey;

  List<NavigatorObserver> get navigatorObservers =>
      <NavigatorObserver>[navigatorObserver];
}

extension ContextExt on BuildContext {
  TextInputFormatter get digitsOnly => FilteringTextInputFormatter.digitsOnly;
  TextInputFormatter get deny => FilteringTextInputFormatter.deny(" ");
  LengthLimitingTextInputFormatter limit({int? max}) =>
      LengthLimitingTextInputFormatter(max);
}

extension DoubleExtensions on double {
  double clampRange({required double min, required double max}) {
    final decimalPercentage = this / 100;
    final x = (decimalPercentage * (max - min)) + min;
    return x;
  }
}

extension HexColor on Color {
  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  String toHex({bool leadingHashSign = true}) =>
      '${leadingHashSign ? '#' : ''}'
      '${a.toInt().toRadixString(16).padLeft(2, '0')}'
      '${r.toInt().toRadixString(16).padLeft(2, '0')}'
      '${g.toInt().toRadixString(16).padLeft(2, '0')}'
      '${b.toInt().toRadixString(16).padLeft(2, '0')}';
}

extension MapExtensions on Map<dynamic, dynamic> {
  Map<String, dynamic> toTypedMap() {
    final Map<String, dynamic> typedMap = {};
    forEach((key, value) {
      typedMap[key.toString()] = value.toString();
    });
    return typedMap;
  }
}

extension Currency on num {
  String get toNaira => NumberFormat.simpleCurrency(name: '').format(this);
  String get toDollar =>
      NumberFormat.simpleCurrency(name: 'USD').format(this);
  String get toDollarWithDecimals =>
      NumberFormat.simpleCurrency(decimalDigits: 5).format(this);
}
