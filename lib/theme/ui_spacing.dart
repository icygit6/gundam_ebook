import 'package:flutter/material.dart';

class UiSpace {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  static const EdgeInsets page =
      EdgeInsets.symmetric(horizontal: xl, vertical: lg);
  static const EdgeInsets card = EdgeInsets.all(lg);
  static const EdgeInsets chip =
      EdgeInsets.symmetric(horizontal: md, vertical: sm);
  static const EdgeInsets section = EdgeInsets.only(top: xxl);
}
