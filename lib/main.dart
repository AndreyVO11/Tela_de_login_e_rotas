import 'package:flutter/material.dart';
import 'package:proj_rotas/Telas/primeiraTela.dart';
import 'package:proj_rotas/Telas/segundaTela.dart';
import 'package:proj_rotas/Telas/terceiraTela.dart';

// >>> credenciais fixas exigidas
const String kEmailPermitido = 'AndreyTeste1@gmail.com';
const String kSenhaPermitida = '12345';

// estado simples de autenticação (poderia ser Provider/Riverpod)
bool isLoggedIn = false;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Route<dynamic>? _generateRoute(RouteSettings settings) {
    // intercepta e protege as rotas privadas
    final privadas = {'/segundaTela', '/terceiraTela'};
    if (privadas.contains(settings.name) && !isLoggedIn) {
      // se não estiver logado, volta para a tela de login
      return MaterialPageRoute(builder: (_) => const primeiraTela());
    }

    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const primeiraTela());
      case '/segundaTela':
        return MaterialPageRoute(builder: (_) => const segundaTela());
      case '/terceiraTela':
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(builder: (_) => terceiraTela(dados: args));
      default:
        return MaterialPageRoute(builder: (_) => const primeiraTela());
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rotas Privadas',
      initialRoute: '/',
      onGenerateRoute: _generateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
