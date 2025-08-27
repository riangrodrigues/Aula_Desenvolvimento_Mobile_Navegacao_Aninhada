import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/courses_screen.dart';
import 'screens/settings_screen.dart';

class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  // Guarda o índice da aba atualmente selecionada.
  int _selectedIndex = 0;

  // Lista de telas que serão exibidas. A ordem importa!
  static const List<Widget> _screens = <Widget>[
    HomeScreen(),
    CoursesScreen(), // Nossa tela com as abas aninhadas.
    SettingsScreen(),
  ];

  // Função chamada quando um item da barra de navegação é tocado.
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // O corpo do Scaffold exibe a tela correspondente ao índice selecionado.
      body: _screens.elementAt(_selectedIndex),
      
      // A BottomNavigationBar.
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Início',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Cursos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Ajustes',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber[800],
        onTap: _onItemTapped,
      ),
    );
  }
}
