import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocExamplePage extends StatelessWidget {
  const BlocExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CartBloc(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Bloc Example')),
        body: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is CartLoaded) {
              if (state.items.isEmpty) {
                return const Center(child: Text('Keranjang kosong'));
              }
              return ListView.builder(
                itemCount: state.items.length,
                itemBuilder: (_, index) => ListTile(
                  leading: const Icon(Icons.shopping_bag_outlined),
                  title: Text(state.items[index]),
                ),
              );
            }
            return const Center(child: Text('Mulai tambahkan produk'));
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            final productId =
                'Produk#${DateTime.now().millisecondsSinceEpoch % 1000}';
            context.read<CartBloc>().add(AddItemToCart(productId));
          },
          tooltip: 'Tambah produk',
          child: const Icon(Icons.add_shopping_cart),
        ),
      ),
    );
  }
}

abstract class CartEvent {}

class AddItemToCart extends CartEvent {
  AddItemToCart(this.productId);

  final String productId;
}

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  CartLoaded(this.items);

  final List<String> items;
}

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
    on<AddItemToCart>(_onAddItem);
  }

  final List<String> _cartItems = [];

  void _onAddItem(AddItemToCart event, Emitter<CartState> emit) async {
    emit(CartLoading());
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _cartItems.add(event.productId);
    emit(CartLoaded(List<String>.from(_cartItems)));
  }
}
