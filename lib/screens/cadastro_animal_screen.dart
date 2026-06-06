import 'package:flutter/material.dart';
import 'animais_screen.dart';
class CadastroAnimalScreen extends StatefulWidget {
  const CadastroAnimalScreen({super.key});

  @override
  State<CadastroAnimalScreen> createState() =>
      _CadastroAnimalScreenState();
}

class _CadastroAnimalScreenState
    extends State<CadastroAnimalScreen> {

  final nomeController = TextEditingController();
  final idadeController = TextEditingController();
  final descricaoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastrar animal'),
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

            SizedBox(height: 20),

            TextField(
              controller: idadeController,
              decoration: const InputDecoration(
                labelText: 'Idade',
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: descricaoController,
              decoration: const InputDecoration(
                labelText: 'Descrição',
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                if (
  nomeController.text.trim().isEmpty ||
  idadeController.text.trim().isEmpty ||
  descricaoController.text.trim().isEmpty
) {

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Preencha todos os campos'),
    ),
  );

  return;
}
              usuarios.add({
  'nome': nomeController.text,
  'idade': idadeController.text,
  'descricao': descricaoController.text,
});

                
                Navigator.pop(context);

              },

              child: const Text(
                'Salvar',
              ),
            ),

          ],
        ),
      ),
    );
  }
}