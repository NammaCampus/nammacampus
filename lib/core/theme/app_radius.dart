import 'package:flutter/material.dart';

/// Single source of truth for NammaCampus UI OS corner radius.
class AppRadius {
  static const double small = 4.0;
  static const double chip = 8.0;
  static const double input = 12.0;
  static const double card = 16.0;
  static const double bottomSheet = 20.0;
  static const double dialog = 24.0;
  static const double pill = 999.0;

  static const BorderRadius cardRadius = BorderRadius.all(Radius.circular(card));
  static const BorderRadius bottomSheetRadius = BorderRadius.only(
    topLeft: Radius.circular(bottomSheet),
    topRight: Radius.circular(bottomSheet),
  );
  static const BorderRadius pillRadius = BorderRadius.all(Radius.circular(pill));
}
