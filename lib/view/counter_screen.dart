import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task/controller/counter_provider.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CounterProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Provider Counter"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Text(provider.count.toString(), style: TextStyle(fontSize: 40)),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(
            backgroundColor: Colors.white,
            onPressed: provider.increment,
            child: Icon(Icons.add, color: Colors.blueAccent),
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            backgroundColor: Colors.white,
            onPressed: provider.decrement,
            child: Icon(Icons.remove, color: Colors.blueAccent),
          ),
        ],
      ),
    );
  }
}
