import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'animais_screen.dart';
import 'cadastro_usuario_screen.dart';

const Color roxo = Color(0xFF54228F);
const Color azul = Color(0xFF2865C7);
const Color laranja = Color(0xFFF29A32);
const Color fundo = Color(0xFFF7F5FC);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController senhaController =
      TextEditingController();

  bool esconderSenha = true;
  bool carregando = false;

  @override
  void dispose() {
    emailController.dispose();
    senhaController.dispose();
    super.dispose();
  }

  Future<void> entrar() async {
    if (emailController.text.trim().isEmpty ||
        senhaController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha todos os campos'),
        ),
      );
      return;
    }

    setState(() => carregando = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: senhaController.text.trim(),
      );
      final usuario = FirebaseAuth.instance.currentUser;

await usuario?.reload();

final usuarioAtualizado = FirebaseAuth.instance.currentUser;

if (usuarioAtualizado == null || !usuarioAtualizado.emailVerified) {
  await FirebaseAuth.instance.signOut();

  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Confirme seu e-mail antes de entrar. Verifique sua caixa de entrada.'),
    ),
  );

  return;
}

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const AnimaisScreen(),
        ),
      );
    } on FirebaseAuthException {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('E-mail ou senha inválidos'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => carregando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fundo,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool telaGrande = constraints.maxWidth >= 800;

          return SingleChildScrollView(
            child: Center(
              child: Container(
                constraints: const BoxConstraints(
                  maxWidth: 1150,
                ),
                margin: EdgeInsets.all(telaGrande ? 25 : 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: roxo.withOpacity(0.12),
                      blurRadius: 25,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: telaGrande
                    ? SizedBox(
                        height: 680,
                        child: Row(
                          children: [
                            Expanded(
                              flex: 5,
                              child: _buildFormulario(),
                            ),
                            Expanded(
                              flex: 6,
                              child: _buildPainel(),
                            ),
                          ],
                        ),
                      )
                    : Column(
                        children: [
                          _buildPainel(compacto: true),
                          _buildFormulario(),
                        ],
                      ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFormulario() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 35,
        vertical: 35,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Image.asset(
                  'assets/assets/logomarca topa.jpeg',
                  height: 105,
                  width: 105,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'Bem-vindo à TOPA!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.bold,
                  color: roxo,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Entre na sua conta para continuar',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 38),

              const Text(
                'E-mail',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: roxo,
                ),
              ),

              const SizedBox(height: 9),

              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: _decoracaoCampo(
                  'Digite seu e-mail',
                  Icons.email_outlined,
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'Senha',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: roxo,
                ),
              ),

              const SizedBox(height: 9),

              TextField(
                controller: senhaController,
                obscureText: esconderSenha,
                decoration: _decoracaoCampo(
                  'Digite sua senha',
                  Icons.lock_outline,
                ).copyWith(
                  suffixIcon: IconButton(
                    icon: Icon(
                      esconderSenha
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: roxo,
                    ),
                    onPressed: () {
                      setState(() {
                        esconderSenha = !esconderSenha;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: carregando ? null : entrar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: roxo,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor:
                        roxo.withOpacity(0.6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                  ),
                  child: carregando
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          'Entrar',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 16),

              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CadastroUsuarioScreen(),
                      ),
                    );
                  },
                  child: const Text.rich(
                    TextSpan(
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                      children: [
                        TextSpan(
                          text: 'Não tem uma conta? ',
                        ),
                        TextSpan(
                          text: 'Criar conta',
                          style: TextStyle(
                            color: azul,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Center(
                child: Text(
                  'TOPA - Todos pelos Animais',
                  style: TextStyle(
                    color: Colors.black45,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _decoracaoCampo(
    String texto,
    IconData icone,
  ) {
    return InputDecoration(
      hintText: texto,
      prefixIcon: Icon(
        icone,
        color: azul,
      ),
      filled: true,
      fillColor: fundo,
      contentPadding: const EdgeInsets.symmetric(
        vertical: 17,
        horizontal: 15,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: roxo.withOpacity(0.15),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: azul,
          width: 1.8,
        ),
      ),
    );
  }

  Widget _buildPainel({bool compacto = false}) {
    return Container(
      height: compacto ? 270 : double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            roxo,
            azul,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -55,
            right: -45,
            child: _circulo(180),
          ),

          Positioned(
            bottom: -65,
            left: -45,
            child: _circulo(190),
          ),

          Center(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.13),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white30,
                        width: 2,
                      ),
                    ),
                    child:  Icon(
                      Icons.pets_rounded,
                      size: compacto ? 48 : 75,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Amor que transforma vidas!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Cada animal merece uma família, '
                    'um lar e uma nova oportunidade.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Container(
                    width: 65,
                    height: 5,
                    decoration: BoxDecoration(
                      color: laranja,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  if (!compacto) ...[
                    const SizedBox(height: 35),
                    const Text(
                      'Adotar é um ato de amor!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _circulo(double tamanho) {
    return Container(
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.07),
      ),
    );
  }
}