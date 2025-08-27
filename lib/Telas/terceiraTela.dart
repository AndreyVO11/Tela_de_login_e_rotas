import 'package:flutter/material.dart';

class terceiraTela extends StatelessWidget {
  final Map<String, dynamic>? dados;

  const terceiraTela({super.key, this.dados});

  @override
  Widget build(BuildContext context) {
    final d = dados ?? {};
    return Scaffold(
      appBar: AppBar(title: const Text("Terceira Tela (Privada, com dados) / Módulo 3")),
      body: Center(
        child: d.isEmpty
            ? const Text("Nenhum dado recebido.")
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Nome: ${d['nome']}"),
                  Text("Nascimento: ${d['nascimento']}"),
                  Text("Telefone: ${d['telefone']}"),
                  const SizedBox(height: 20),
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
