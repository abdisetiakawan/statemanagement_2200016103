import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';

class ReduxExamplePage extends StatelessWidget {
  ReduxExamplePage({super.key});

  final Store<CounterState> store = Store<CounterState>(
    counterReducer,
    initialState: const CounterState(0),
  );

  @override
  Widget build(BuildContext context) {
    return StoreProvider<CounterState>(
      store: store,
      child: Scaffold(
        appBar: AppBar(title: const Text('Redux Example')),
        body: Center(
          child: StoreConnector<CounterState, int>(
            converter: (store) => store.state.count,
            builder: (_, count) => Text(
              'Count: $count',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
        floatingActionButton: StoreConnector<CounterState, VoidCallback>(
          converter: (store) =>
              () => store.dispatch(IncrementAction()),
          builder: (_, callback) => FloatingActionButton(
            onPressed: callback,
            tooltip: 'Tambah',
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}

class CounterState {
  const CounterState(this.count);

  final int count;
}

class IncrementAction {}

CounterState counterReducer(CounterState state, dynamic action) {
  if (action is IncrementAction) {
    return CounterState(state.count + 1);
  }
  return state;
}
