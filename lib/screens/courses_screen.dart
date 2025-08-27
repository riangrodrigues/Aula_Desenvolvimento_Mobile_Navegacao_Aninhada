import 'package:flutter/material.dart';

// Telas simples para o conteúdo de cada aba
class TabScreenOne extends StatelessWidget {
  const TabScreenOne({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Conteúdo da Aba A'));
  }
}

class TabScreenTwo extends StatelessWidget {
  const TabScreenTwo({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Conteúdo da Aba B'));
  }
}

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. O DefaultTabController é o que gerencia o estado das abas.
    return DefaultTabController(
      length: 2, // O número de abas que teremos.
      child: Scaffold(
        // 2. A AppBar desta tela conterá a TabBar.
        appBar: AppBar(
          title: const Text('Módulo 2: Cursos'),
          // A TabBar fica na propriedade 'bottom' da AppBar.
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.school), text: 'Aba A'),
              Tab(icon: Icon(Icons.book), text: 'Aba B'),
            ],
          ),
        ),
        // 3. O TabBarView exibe o conteúdo da aba selecionada.
        body: const TabBarView(
          children: [
            // O conteúdo da primeira aba.
            TabScreenOne(),
            // O conteúdo da segunda aba.
            TabScreenTwo(),
          ],
        ),
      ),
    );
  }
}
