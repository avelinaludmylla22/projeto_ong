import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'animais_screen.dart';

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {

  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  void cadastrar() async {

if (
nomeController.text.isEmpty ||
emailController.text.isEmpty ||
senhaController.text.isEmpty
) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text('Preencha todos os campos'),
),
);

return;
}

await FirebaseAuth.instance.createUserWithEmailAndPassword(
  email: emailController.text.trim(),
  password: senhaController.text.trim(),
);
Navigator.push( 
context,
MaterialPageRoute(
builder: (_) => const AnimaisScreen(),
),
);

}
  
    
    
  

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Cadastro'),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'E-mail',
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: senhaController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Senha',
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                onPressed: cadastrar,

                child: const Text(
                  'Cadastrar',
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}