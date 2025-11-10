import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import 'counter_store.dart';

class MobXExamplePage extends StatelessWidget {
  MobXExamplePage({super.key});

  final CounterStore counterStore = CounterStore();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MobX Example')),
      body: Center(
        child: Observer(
          builder: (_) => Text(
            'Count: ${counterStore.counter}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: counterStore.increment,
        tooltip: 'Tambah',
        child: const Icon(Icons.add),
      ),
    );
  }
}
