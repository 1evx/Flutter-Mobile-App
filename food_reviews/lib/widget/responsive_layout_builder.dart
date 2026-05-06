import 'package:flutter/material.dart';
import 'package:food_reviews/helper/constants.dart';

class ResponsiveLayoutBuilder extends StatelessWidget {
  const ResponsiveLayoutBuilder(
      {super.key, required this.mobile, required this.webDesktopTable}
    );

  final Widget mobile;
  final Widget webDesktopTable;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
      if (constraints.maxWidth < ResponsiveSizes.mobile.value) {
        return mobile;
      } else {
        return webDesktopTable;
      }
    });
  }
}
