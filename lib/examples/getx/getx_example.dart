import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetXExamplePage extends StatefulWidget {
  const GetXExamplePage({super.key});

  @override
  State<GetXExamplePage> createState() => _GetXExamplePageState();
}

class _GetXExamplePageState extends State<GetXExamplePage> {
  late final CounterController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(CounterController());
  }

  @override
  void dispose() {
    Get.delete<CounterController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GetX Example')),
      body: Center(
        child: Obx(
          () => Text(
            'Count: ${controller.count.value}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.increment,
        tooltip: 'Tambah',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class CounterController extends GetxController {
  final RxInt count = 0.obs;

  void increment() {
    count.value++;
  }
}
