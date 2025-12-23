import 'package:flutter/widgets.dart';
import 'package:drov/utils/variables/consts.dart';

extension FigmaLayoutUtils on BuildContext {
  double w(double widthInFigma) {
    final screenWidthInDp = MediaQuery.of(this).size.width;
    return screenWidthInDp * (widthInFigma / figmaScreenWidth);
  }
  double h(double heightInFigma) {
    final screenHeightInDp = MediaQuery.of(this).size.height;
    return screenHeightInDp * (heightInFigma / figmaScreenHeight);
  }
  double fs(double fontSizeInFigma) {
    final screenWidthInDp = MediaQuery.of(this).size.width;
    return screenWidthInDp * (fontSizeInFigma / figmaScreenWidth);
  }
}