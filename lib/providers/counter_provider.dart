import 'package:flutter/material.dart';

class CounterProvider extends ChangeNotifier {
  int counter = 0;
  List<int> history = [];

  void increment() {
    counter++;
    history.add(counter);
    notifyListeners();
  }
}
