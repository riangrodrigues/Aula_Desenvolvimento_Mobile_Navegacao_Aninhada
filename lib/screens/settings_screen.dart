import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Módulo 3: Configurações',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
