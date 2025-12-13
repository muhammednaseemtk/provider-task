import 'package:flutter/material.dart';
import '../controller/counter_controller.dart';

class CounterProvider extends ChangeNotifier {
  final CounterController controller = CounterController();

  int get count => controller.value;

  void increment() {
    controller.increment();
    notifyListeners();
  }

  void decrement() {
    controller.decrement();
    notifyListeners();
  }
}
