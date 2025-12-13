import '../model/counter_model.dart';

class CounterController {
  final CounterModel model = CounterModel();

  int get value => model.count;

  void increment() {
    model.count++;
  }

  void decrement() {
    model.count--;
  }
}
