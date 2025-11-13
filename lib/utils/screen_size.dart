import 'package:flutter/material.dart';

class AppMedia {
  static Size size(BuildContext context) => MediaQuery.of(context).size;
  static double height(BuildContext context) => MediaQuery.of(context).size.height;
  static double width(BuildContext context) => MediaQuery.of(context).size.width;
}