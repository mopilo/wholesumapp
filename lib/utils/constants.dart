import 'package:flutter/material.dart';

class Env {
  static EnvState _env = EnvState.production;

  static void setEnvironment(EnvState environment) {
    _env = environment;
  }

  static EnvState getEnvironment() {
    return _env;
  }
}

enum EnvState { test, production }

bool isEmail(String? email) {
  if (email!.isEmpty) {
    return false;
  } else {
    const String p = "[a-zA-Z0-9\+\.\_\%\-\+]{1,256}"
        "\\@"
        "[a-zA-Z0-9][a-zA-Z0-9\\-]{0,64}"
        "("
        "\\."
        "[a-zA-Z0-9][a-zA-Z0-9\\-]{0,25}"
        ")+";
    final RegExp regExp = RegExp(p);
    return regExp.hasMatch(email);
  }
}

String validate(String text) {
  if (text.isEmpty) {
    return "Field is required";
  } else {
    return "";
  }
}

// Spacing
const double kPadding = 5;
const double kSmallPadding = 10;
const double kRegularPadding = 15;
const double kMediumPadding = 20;
const double kMacroPadding = 30;
const double kLargePadding = 40;
const double kFullPadding = 60;
const double kSupremePadding = 100;

const double kWidthRatio = 0.9;
const double kIconSize = 24;
const double elevation = 0.0;

double kCalculatedWidth(Size size) => size.width * kWidthRatio;
double kCalculatedMargin(Size size) => size.width * (1 - kWidthRatio) / 2;

// Colors
const Color kPrimaryColor = Color(0xFF70D13D);
const Color kPrimaryColorFade = Color(0xFFB7E89E);
const Color kPrimaryTextColor = Color(0xFF4B5E4E);
const Color kSecondaryTextColor = Color(0xFF2B2B2B);
const Color kSLightGreyTextColor = Color(0xFF808080);
const Color kPrimaryBlueColor = Color(0xFF326CF6);
const Color kPrimaryBlueColorLight = Color(0xff1F6AEC);
const Color kPrimaryDeepBlue = Color(0xff1247C7);
const Color kHeader = Color(0xff2A3E1D);
const Color kInputBorder = Color(0xff94A3B8);
const Color kSecondaryGrayColor = Color(0xFFB8B8B8);
const Color kGeneric = Color(0xFF333333);
const Color kDefault = Color(0xFF555555);
const Color kGreyDivider = Color(0xFFEEEEEE);
const Color kDividerColor = Color(0xFFCCDBE7);
const Color kGreyColor = Color(0xFFDFDFDF);
const Color kGreyTextColor = Color(0xFF6B7280);
const Color kOffWhite = Color(0xFFF5F5F5);
const Color kBlackColor = Color(0xFF000000);
const Color kDarkColor = Color(0xFF080D17);
const Color kWhiteColor = Color(0xFFFFFFFF);
const Color kSlightWhiteColor = Color(0xFFFEFEFE);
const Color kOffWhiteColor = Color(0xFFFAFAFA);
const Color kOffGreenColor = Color(0xFFE2F6D8);
const Color kOffOrangeColor = Color(0xFFFFE5BE);
const Color kColorDeepRed = Color(0xffDD0101);
const Color kColorGreen = Color(0xFF1E791C);
const Color kColorWhite = Colors.white;
const Color kColorOrange = Color(0xFFFF8A00);
const Color kDefaultTextColor = Color(0xFF4A4A4A);
const Color kDefaultDarkTextColor = Color(0xFF181818);

// Border
const double kBorderWidth = 1;
const double kThickBorderWidth = 3;
const BorderRadius kBorderRadius = BorderRadius.all(Radius.circular(kPadding));
const BorderRadius kBorderSmallRadius =
    BorderRadius.all(Radius.circular(kSmallPadding));
const BorderRadius kBorderMidRadius =
    BorderRadius.all(Radius.circular(kRegularPadding));
const BorderRadius kFullBorderRadius = BorderRadius.all(Radius.circular(100));
const BoxDecoration kTextFieldBoxDecoration = BoxDecoration(
    borderRadius: kBorderRadius, border: null, color: Colors.white);
const BoxDecoration kBottomSheetBoxDecoration = BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.only(
    topLeft: Radius.circular(25.0),
    topRight: Radius.circular(25.0),
  ),
);

const InputBorder borderDesign = OutlineInputBorder(
  borderSide: BorderSide(color: Colors.grey),
);
const InputBorder focusedBorderDesign = OutlineInputBorder(
  borderSide: BorderSide(color: Colors.blueGrey),
);
const InputBorder errorBorderDesign = OutlineInputBorder(
  borderSide: BorderSide(color: Colors.red),
);

BoxShadow kBoxShadow(Color color) => BoxShadow(
      color: color,
      spreadRadius: 5,
      blurRadius: 7,
      offset: const Offset(0, 2),
    );

BoxShadow kBoxShadowCondensed(Color color) => BoxShadow(
      color: color,
      spreadRadius: 1,
      blurRadius: 1,
      offset: const Offset(0, 3),
    );

class Failure {
  String message;
  int? statusCode;
  Failure(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class CustomTextStyle {
  final double fontSize;
  final FontWeight fontWeight;

  CustomTextStyle({required this.fontSize, required this.fontWeight});

  TextStyle style() {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }
}
