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
    final privadas = {'/segundaTela', '/terceiraTela', '/app'};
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
      case '/app':
        return MaterialPageRoute(builder: (_) => const AppShell());
      default:
        return MaterialPageRoute(builder: (_) => const primeiraTela());
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rotas Privadas + BottomNav + Tabs',
      initialRoute: '/',
      onGenerateRoute: _generateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}

///
/// AppShell: área principal após login, com BottomNavigationBar.
/// Módulo 1 -> conteúdo simples (pode reutilizar a "segundaTela").
/// Módulo 2 -> possui TabBar (rotas/abas aninhadas).
/// Módulo 3 -> mostra dados (similar à "terceiraTela").
///
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  // Para preservar o estado de cada módulo, usamos IndexedStack
  final _pages = const [
    Modulo1Screen(),
    Modulo2Screen(), // com TabBar
    Modulo3Screen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.lock),
            label: 'Módulo 1',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.tab),
            label: 'Módulo 2 (Tabs)',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Módulo 3',
          ),
        ],
      ),
    );
  }
}

///
/// MÓDULO 1: conteúdo privado simples (equivalente à segundaTela)
///
class Modulo1Screen extends StatelessWidget {
  const Modulo1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return const segundaTela();
  }
}

///
/// MÓDULO 2: tela com TabBar (rotas aninhadas/abas) VISÍVEL juntamente com a BottomNavigation.
///
class Modulo2Screen extends StatelessWidget {
  const Modulo2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Módulo 2 - Abas'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Aba 1', icon: Icon(Icons.filter_1)),
              Tab(text: 'Aba 2', icon: Icon(Icons.filter_2)),
              Tab(text: 'Aba 3', icon: Icon(Icons.filter_3)),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _Modulo2Aba(
              titulo: 'Aba 1',
              descricao:
                  'Conteúdo da Aba 1. A BottomNavigation continua visível.',
            ),
            _Modulo2Aba(
              titulo: 'Aba 2',
              descricao:
                  'Conteúdo da Aba 2. Você pode navegar internamente se quiser.',
            ),
            _Modulo2Aba(
              titulo: 'Aba 3',
              descricao:
                  'Conteúdo da Aba 3. Exemplo de rotas aninhadas simples via Tabs.',
            ),
          ],
        ),
      ),
    );
  }
}

class _Modulo2Aba extends StatelessWidget {
  final String titulo;
  final String descricao;
  const _Modulo2Aba({required this.titulo, required this.descricao});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(titulo, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 12),
              Text(
                descricao,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  // Exemplo de "navegação interna" mantendo BottomNav + TabBar
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => DetalheInternoPage(titulo: titulo),
                    ),
                  );
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Abrir detalhe interno'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DetalheInternoPage extends StatelessWidget {
  final String titulo;
  const DetalheInternoPage({super.key, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalhe - $titulo')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Exemplo de página interna do Módulo 2.\n'
            'A BottomNavigation permanece visível pois esta tela está dentro do mesmo Scaffold da AppShell.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

///
/// MÓDULO 3: mostra dados como a "terceiraTela"
///
class Modulo3Screen extends StatelessWidget {
  const Modulo3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    // simulando os mesmos dados que você passava por arguments
    final dados = {
      "nome": "Julia nunes macedo souza",
      "nascimento": "21/03/2006",
      "telefone": "(64) 9925-64785",
    };
    return terceiraTela(dados: dados);
  }
}
