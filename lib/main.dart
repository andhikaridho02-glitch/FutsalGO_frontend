import 'package:material_ui/material_ui.dart';

import 'features/beranda/presentation/pages/beranda_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FutsalGo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.green)),
      home: const BerandaPage(),
    );
  }
}
