import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  DateTime? _Currentmonth = DateTime.now();
  DateTime? get Currentmonth => _Currentmonth;
  set Currentmonth(DateTime? value) {
    _Currentmonth = value;
  }

  String _ClassName = '';
  String get ClassName => _ClassName;
  set ClassName(String value) {
    _ClassName = value;
  }
}
