import 'package:flutter/material.dart';

class segundaTela extends StatelessWidget {
  const segundaTela({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Segunda Tela (Privada) / Módulo 1")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Conteúdo protegido. Se você acessou, está logado.'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamed('/'),
              child: const Text('Sair para Login'),
            ),
          ],
        ),
      ),
    );
  }
}
