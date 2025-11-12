import 'package:flutter/material.dart';

extension SizedBoxExtension  on num {
  SizedBox get w => SizedBox(width: toDouble());

  /// height space
  SizedBox get h => SizedBox(height: toDouble());
}