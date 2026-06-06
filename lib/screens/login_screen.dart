import 'package:flutter/material.dart';
import 'animais_screen.dart';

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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF3EEF6),

      body: Center(
        child: Padding(
          padding: EdgeInsets.all(30),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Icon(
                Icons.pets,
                size: 100,
                color: Colors.green,
              ),

              SizedBox(height: 30),

              Text(
                'Bem-vindo!',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'E-mail',
                ),
              ),

              SizedBox(height: 20),

              TextField(
  controller: senhaController,
  obscureText: esconderSenha,

  decoration: InputDecoration(
    labelText: 'Senha',

    suffixIcon: IconButton(
      icon: Icon(
        esconderSenha
            ? Icons.visibility
            : Icons.visibility_off,
      ),

      onPressed: () {
        setState(() {
          esconderSenha = !esconderSenha;
        });
      },
    ),
  ),
),

              SizedBox(height: 30),

              ElevatedButton(
              onPressed: () {

    if (
      emailController.text.trim().isEmpty ||
      senhaController.text.trim().isEmpty
    ) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha todos os campos'),
        ),
      );

      return;
    }
      if (
  emailController.text.trim() != 'admin@ong.com' ||
  senhaController.text.trim() != '123456'
) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('E-mail ou senha inválidos'),
    ),
  );

  return;
}
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AnimaisScreen(),
      ),
    );
  },

  child: const Text('Entrar'),
), // ElevatedButton

], // children
), // Column
), // Padding
), // Center
); // Scaffold
}

}