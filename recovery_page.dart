import 'package:flutter/material.dart';

class RecoveryPage extends StatelessWidget {
  const RecoveryPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recuperação'), backgroundColor: const Color(0xFF6A1B4D), foregroundColor: Colors.white),
      body: const Center(child: Text('Tela de Recuperação de Senha', style: TextStyle(fontSize: 18))),
    );
  }
}