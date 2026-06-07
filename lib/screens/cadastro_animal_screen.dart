import 'package:flutter/material.dart';
import 'animais_screen.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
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
  final porteController = TextEditingController();
  final descricaoController = TextEditingController();

  File? imagemAnimal;

final ImagePicker picker = ImagePicker();

Future<void> escolherImagem() async {
  final XFile? imagem =
      await picker.pickImage(
    source: ImageSource.gallery,
  );

  if (imagem != null) {
    setState(() {
      imagemAnimal =
          File(imagem.path);
    });
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastrar animal'),
      ),

      body: SingleChildScrollView(
        child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            ElevatedButton(
  onPressed: escolherImagem,
  child: const Text('Escolher foto'),
),

const SizedBox(height: 10),

if (imagemAnimal != null)
  Image.file(
    imagemAnimal!,
    height: 150,
  ),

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
  controller: porteController,
  decoration: const InputDecoration(
    labelText: 'Porte',
  ),
),
             SizedBox(height:20),

            TextField(
              controller: descricaoController,
              decoration: const InputDecoration(
                labelText: 'Descrição',
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () async {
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
      await FirebaseFirestore.instance
     .collection('animais')
      .add({
  'nome': nomeController.text,
  'idade': idadeController.text,
  'porte': porteController.text,
  'descricao': descricaoController.text,
  'foto': imagemAnimal?.path,
});

                
              Navigator.pop(
  context,
  {
    'nome': nomeController.text,
    'idade': idadeController.text,
    'porte': porteController.text,
    'descricao': descricaoController.text,
    'foto': imagemAnimal?.path,
  },
);

              },

              child: const Text(
                'Salvar',
              ),
            ),

          ],
        ),
      )),
    );
    
  }
}