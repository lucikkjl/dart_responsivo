
/*import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MediaQuery Demo',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepOrange),
      home: const MediaQueryPage(),
    );
  }
}

class MediaQueryPage extends StatelessWidget {
  const MediaQueryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;
    final padding = MediaQuery.of(context).padding; // safe areas

    final isMobile = size.width < 600;
    final isTablet = size.width >= 600 && size.width < 900;
    

    Widget content;
    if (isMobile) {
      content = Column(
        children: _buildCards(countPerRow: 1),
      );
    } else if (isTablet) {
      content = _wrapGrid(2);
    } else {
      content = _wrapGrid(4);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('MediaQuery Demo')),
      body: Padding(
        padding: EdgeInsets.fromLTRB(16, 16 + padding.top, 16, 16 + padding.bottom),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Largura: ${size.width.toStringAsFixed(0)}  Altura: ${size.height.toStringAsFixed(0)}  Orientação: ${orientation.name}'),
            const SizedBox(height: 12),
            Expanded(child: content),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildCards({required int countPerRow}) {
    final cards = List.generate(4, (i) => _InfoCard(index: i + 1));
    if (countPerRow == 1) return cards;
    return [];
  }

  Widget _wrapGrid(int columns) {
    return GridView.count(
      crossAxisCount: columns,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: List.generate(8, (i) => _InfoCard(index: i + 1)),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final int index;
  const _InfoCard({required this.index});
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      child: Center(child: Text('Card \#$index')),
    );
  }
}*/
