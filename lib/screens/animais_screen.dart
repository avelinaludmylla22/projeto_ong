import 'package:flutter/material.dart';
import 'cadastro_animal_screen.dart';

List<Map<String, String>> usuarios = [];

class AnimaisScreen extends StatefulWidget {
  const AnimaisScreen({super.key});

  @override
  State<AnimaisScreen> createState() => _AnimaisScreenState();
}

class _AnimaisScreenState extends State<AnimaisScreen> {
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text('Animais'),

  actions: [
    IconButton(
      icon: const Icon(Icons.logout),

      onPressed: () {
        Navigator.pop(context);
      },
    ),
  ],
),

      body: usuarios.isEmpty
          ? const Center(
              child: Text('Nenhum animal cadastrado'),
            )
          : ListView.builder(
              itemCount: usuarios.length,
              itemBuilder: (context, index) {
                return ListTile(
  title: Text(usuarios[index]['nome'] ?? ''),

  subtitle: Text(
    'Idade: ${usuarios[index]['idade']}\n'
    'Descrição: ${usuarios[index]['descricao']}',
  ),

  onTap: () {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir animal'),
        content: const Text(
          'Deseja excluir este animal?',
        ),

        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },

            child: const Text('Cancelar'),
          ),

          TextButton(
            onPressed: () {
              setState(() {
                usuarios.removeAt(index);
              });

              Navigator.pop(context);
            },

            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  },
);
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {

  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const CadastroAnimalScreen(),
    ),
  );

  setState(() {});


        },

        child: const Icon(Icons.add),
      ),
    );
  }
}