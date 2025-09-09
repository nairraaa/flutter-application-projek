import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/counter_provider.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<CounterProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("History"),
      ),
      body: ListView.builder(
        itemCount: state.history.length,
        itemBuilder: (context, i) {
          return ListTile(
            leading: const Icon(Icons.check),
            title: Text("Counter: ${state.history[i]}"),
          );
        },
      ),
    );
  }
}
