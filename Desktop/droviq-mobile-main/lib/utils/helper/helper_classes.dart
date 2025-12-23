import 'package:flutter/foundation.dart';
import 'dart:async';

class Debouncing {
  final int milliseconds;
  VoidCallback? action;
  Timer? _timer;

  Debouncing({required this.milliseconds});

  void run(VoidCallback action) {
    if (_timer != null) {
      _timer!.cancel();
    }
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }
}