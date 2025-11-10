import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'examples/bloc/bloc_example.dart';
import 'examples/getx/getx_example.dart';
import 'examples/mobx/mobx_example.dart';
import 'examples/provider/provider_example.dart';
import 'examples/redux/redux_example.dart';
import 'examples/riverpod/riverpod_example.dart';

void main() {
  runApp(const ProviderScope(child: StateManagementApp()));
}

class StateManagementApp extends StatelessWidget {
  const StateManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'State Management Showcase',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static final List<_DemoPage> _demos = [
    _DemoPage(
      title: 'Provider',
      subtitle: 'ChangeNotifier + Provider (resmi Flutter)',
      pageBuilder: (_) => const ProviderExamplePage(),
    ),
    _DemoPage(
      title: 'Riverpod',
      subtitle: 'StateProvider tanpa BuildContext',
      pageBuilder: (_) => const RiverpodExamplePage(),
    ),
    _DemoPage(
      title: 'Bloc',
      subtitle: 'Alur Event → Bloc → State',
      pageBuilder: (_) => const BlocExamplePage(),
    ),
    _DemoPage(
      title: 'GetX',
      subtitle: 'Reactive controller dengan Obx',
      pageBuilder: (_) => const GetXExamplePage(),
    ),
    _DemoPage(
      title: 'MobX',
      subtitle: 'Observer + code generation',
      pageBuilder: (_) => MobXExamplePage(),
    ),
    _DemoPage(
      title: 'Redux',
      subtitle: 'Global store dengan reducer tunggal',
      pageBuilder: (_) => ReduxExamplePage(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('State Management Demos')),
      body: ListView.separated(
        itemCount: _demos.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final demo = _demos[index];
          return ListTile(
            title: Text(demo.title),
            subtitle: Text(demo.subtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: demo.pageBuilder));
            },
          );
        },
      ),
    );
  }
}

class _DemoPage {
  const _DemoPage({
    required this.title,
    required this.subtitle,
    required this.pageBuilder,
  });

  final String title;
  final String subtitle;
  final WidgetBuilder pageBuilder;
}
