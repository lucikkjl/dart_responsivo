import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dashboard Petshop',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Color.fromARGB(255, 255, 250, 248)
      ),
      home: const MediaQueryPage(),
    );
  }
}

class MediaQueryPage extends StatelessWidget {
  const MediaQueryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final padding = MediaQuery.of(context).padding; 

    final isMobile = size.width < 600;
    final isTablet = size.width >= 600 && size.width < 900;
    
    const double cardHeight = 150.0;
    const double spacing = 16.0;
    
    Widget content;
    
    if (isMobile) {
      content = Column(
        mainAxisAlignment: MainAxisAlignment.start, 
        children: [
          Flexible(child: _InfoCard(index: 1, height: cardHeight)),

          Flexible(child: _InfoCard(index: 2, height: cardHeight)),

          Flexible(child: _InfoCard(index: 3, height: cardHeight)),

          Flexible(child: _InfoCard(index: 4, height: cardHeight)),
        ],
      );
    } else if (isTablet) {
      content = Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Flexible(
            child: Row(
              children: [
                Expanded(child: _InfoCard(index: 1, height: cardHeight)),
                const SizedBox(width: spacing),
                Expanded(child: _InfoCard(index: 2, height: cardHeight)),
              ],
            ),
          ),
          const SizedBox(height: spacing),
          Flexible(
            child: Row(
              children: [
                Expanded(child: _InfoCard(index: 3, height: cardHeight)),
                const SizedBox(width: spacing),
                Expanded(child: _InfoCard(index: 4, height: cardHeight)),
              ],
            ),
          ),
        ],
      );
    } else {
      content = Row(
        crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
          Expanded(child: _InfoCard(index: 1, height: cardHeight)),
          const SizedBox(width: spacing),
          Expanded(child: _InfoCard(index: 2, height: cardHeight)),
          const SizedBox(width: spacing),
          Expanded(child: _InfoCard(index: 3, height: cardHeight)),
          const SizedBox(width: spacing),
          Expanded(child: _InfoCard(index: 4, height: cardHeight)),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Petshop'),
        backgroundColor: const Color.fromARGB(255, 243, 216, 205),
        foregroundColor: const Color.fromARGB(255, 61, 61, 61),
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(16, 16 + padding.top, 16, 16 + padding.bottom),
        child: Column(
          children: [
            Expanded(child: content),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final int index;
  final double height;

  const _InfoCard({required this.index, required this.height});

  @override
  Widget build(BuildContext context) {
    String tituloCard;
    String valorCard;
    Color cardColor;

    switch (index) {
      case 1:
        tituloCard = 'Vendas';
        valorCard = 'R\$ 3.450,00';
        cardColor = const Color.fromARGB(255, 243, 216, 205);
        break;
      case 2:
        tituloCard = 'Consultas Veterinárias';
        valorCard = '14';
        cardColor = const Color.fromARGB(255, 243, 216, 205);
        break;
      case 3:
        tituloCard = 'Banhos e Tosas';
        valorCard = '32';
        cardColor = const Color.fromARGB(255, 243, 216, 205);
        break;
      case 4:
        tituloCard = 'Novos Clientes';
        valorCard = '6';
        cardColor = const Color.fromARGB(255, 243, 216, 205);
        break;
      default:
        tituloCard = 'Informação';
        valorCard = '-';
        cardColor = const Color.fromARGB(255, 243, 216, 205);
    }

    return SizedBox(
      height: height,
      width: double.infinity,
      child: Card(
        elevation: 2,
        color: cardColor,
        child: Padding(
          padding: const EdgeInsets.all(16.0), // Espaçamento interno das bordas
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Alinha tudo à esquerda
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // Joga um para cima e outro para baixo
            children: [
              Text(
                tituloCard,
                style: const TextStyle(
                  fontSize: 16, 
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                valorCard,
                style: const TextStyle(
                  fontSize: 28, 
                  fontWeight: FontWeight.bold, // Deixa o valor em destaque (negrito)
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}