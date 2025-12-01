import 'package:flutter/material.dart';

class DataProvider extends ChangeNotifier {
  double _width = 150.0;
  double _height = 150.0;
  double _radius = 0.0;

  double get width => _width;
  double get height => _height;
  double get radius => _radius;

  set width(double newWidth) {
    _width = newWidth;
    notifyListeners();
  }

  set height(double newHeight) {
    _height = newHeight;
    notifyListeners();
  }

  set radius(double newRadius) {
    _radius = newRadius;
    notifyListeners();
  }
}