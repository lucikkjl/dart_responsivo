
/*import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expanded & Flexible',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const ExpandedFlexiblePage(),
    );
  }
}

class ExpandedFlexiblePage extends StatelessWidget {
  const ExpandedFlexiblePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expanded & Flexible')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Sem Expanded (espaço vazio entre os itens):'),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(width: 80, height: 40, color: Colors.red, alignment: Alignment.center, child: const Text('Box 1')),
                const Spacer(), // espaço vazio
                Container(width: 80, height: 40, color: Colors.orange, alignment: Alignment.center, child: const Text('Box 2')),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Com Expanded (divide igualmente):'),
            const SizedBox(height: 8),
            Row(
              children: const [
                Expanded(child: ColoredBox(color: Colors.blue, child: SizedBox(height: 40))),
                SizedBox(width: 8),
                Expanded(child: ColoredBox(color: Colors.green, child: SizedBox(height: 40))),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Com Flexible e flex diferente (1:2):'),
            const SizedBox(height: 8),
            Row(
              children: const [
                Flexible(flex: 1, child: ColoredBox(color: Colors.purple, child: SizedBox(height: 40))),
                SizedBox(width: 8),
                Flexible(flex: 2, child: ColoredBox(color: Colors.pink, child: SizedBox(height: 40))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}*/
