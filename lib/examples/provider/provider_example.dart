import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProviderExamplePage extends StatelessWidget {
  const ProviderExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => Counter(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Provider Example')),
        body: Center(
          child: Consumer<Counter>(
            builder: (_, counter, __) => Text(
              'Count: ${counter.count}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
        floatingActionButton: Consumer<Counter>(
          builder: (_, counter, __) => FloatingActionButton(
            onPressed: counter.increment,
            tooltip: 'Tambah',
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}

class Counter with ChangeNotifier {
  int _count = 0;

  int get count => _count;

  void increment() {
    _count++;
    notifyListeners(); // beri tahu UI agar rebuild
  }
}
