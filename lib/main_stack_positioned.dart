
/*import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stack & Positioned',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const StackPositionedPage(),
    );
  }
}

class StackPositionedPage extends StatelessWidget {
  const StackPositionedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stack & Positioned')),
      body: Center(
        child: SizedBox(
          width: 300,
          height: 200,
          child: Stack(
            children: [
              // Camada de fundo
              Container(decoration: BoxDecoration(color: Colors.blue.shade100, borderRadius: BorderRadius.circular(12))),

              // Camada do meio
              Align(
                alignment: Alignment.center,
                child: Container(
                  width: 180,
                  height: 120,
                  decoration: BoxDecoration(color: Colors.blue.shade300, borderRadius: BorderRadius.circular(12)),
                ),
              ),

              // Exemplo de Positioned
              const Positioned(
                top: 16,
                left: 16,
                child: Text('Aqui!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ),

              // Badge no topo-direito
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: Colors.indigo, borderRadius: BorderRadius.circular(20)),
                  child: const Text('Topo', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/
