import 'package:flutter/material.dart';
import '../main.dart';

class primeiraTela extends StatefulWidget {
  const primeiraTela({super.key});

  @override
  State<primeiraTela> createState() => _primeiraTelaState();
}

class _primeiraTelaState extends State<primeiraTela> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _senhaCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _senhaCtrl.dispose();
    super.dispose();
  }

  void _tentarLogin() {
    if (_formKey.currentState?.validate() != true) return;

    final email = _emailCtrl.text.trim();
    final senha = _senhaCtrl.text;

    if (email == kEmailPermitido && senha == kSenhaPermitida) {
      setState(() => isLoggedIn = true);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login realizado com sucesso!')),
      );

      // Agora, em vez de só habilitar botões, mandamos para a AppShell (BottomNav)
      Navigator.of(context).pushReplacementNamed('/app');
    } else {
      setState(() => isLoggedIn = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Credenciais inválidas.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tela de Login")),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: _emailCtrl,
                    decoration: const InputDecoration(
                      labelText: 'E-mail',
                      hintText: 'Digite seu e-mail',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Informe o e-mail';
                      }
                      if (!v.contains('@') || !v.contains('.')) {
                        return 'E-mail inválido';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _senhaCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Senha',
                      hintText: 'Digite sua senha',
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true, // senha sempre escondida (sem botão de mostrar)
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Informe a senha';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _tentarLogin,
                      child: const Text('Entrar'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Use:\nE-mail: AndreyTeste1@gmail.com\nSenha: 12345',
                    textAlign: TextAlign.center,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
