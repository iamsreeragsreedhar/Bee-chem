import 'package:flutter/material.dart';

extension Mediaquery on BuildContext{
  double get screenHeight => MediaQuery.of(this).size.height;
  double get screenWidth  => MediaQuery.of(this).size.width;
} 