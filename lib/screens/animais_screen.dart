import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'cadastro_animal_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'detalhes_screen.dart';
import 'login_screen.dart';
List<Map<String, dynamic>> usuarios = [];

class AnimaisScreen extends StatefulWidget {
  const AnimaisScreen({super.key});

  @override
  State<AnimaisScreen> createState() => _AnimaisScreenState();
}

class _AnimaisScreenState extends State<AnimaisScreen> {
  String pesquisa= '';
  Widget build(BuildContext context) {
    debugPrint('UID LOGADO: ${FirebaseAuth.instance.currentUser?.uid}');
    return Scaffold(
      appBar: AppBar(
  title: const Text('Animais'),

  actions: [
    IconButton(
      icon: const Icon(Icons.logout),

      onPressed: () async {
await FirebaseAuth.instance.signOut();

if (mounted) {
Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (_) => const LoginScreen(),
),
);
}
},
    ),
  ],
),

     body: Column(
children: [

Padding(
padding: const EdgeInsets.all(10),

child: TextField(

decoration: const InputDecoration(
hintText: 'Pesquisar animal',
prefixIcon: Icon(Icons.search),
border: OutlineInputBorder(),
),

onChanged: (value) {
setState(() {
pesquisa = value.toLowerCase();
});
},

),

),

Expanded(
child: StreamBuilder(
  stream: FirebaseFirestore.instance
      .collection('animais')
      .snapshots(),

  builder: (context, snapshot) {

    if (!snapshot.hasData) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    final docs = snapshot.data!.docs.where((doc) {
  final animal = doc.data();

  final nome =
      animal['nome']
      .toString()
      .toLowerCase();

  return nome.contains(pesquisa);

}).toList();

    if (docs.isEmpty) {
      return const Center(
        child: Text('Nenhum animal cadastrado'),
      );
    }

    return ListView.builder(
      itemCount: docs.length,

      itemBuilder: (context, index) {

        final animal =
            docs[index].data();

        return ListTile(

leading: Builder(
builder: (_) {
final foto = animal['foto'];

if (foto == null || foto.toString().trim().isEmpty) {
return const CircleAvatar(
radius: 30,
child: Icon(Icons.pets),
);
}

return CircleAvatar(
radius: 30,
backgroundImage: MemoryImage(
base64Decode(foto.toString()),
),
);
},
),

title: Text(
animal['nome'] ?? '',
),

subtitle: Text(
'Idade: ${animal['idade']}\n'
'Porte: ${animal['porte']}',
),

trailing: Row(
mainAxisSize: MainAxisSize.min,

children: [

IconButton(

icon: const Icon(
Icons.visibility,
size: 22,
),

onPressed: () {

Navigator.push(

context,

MaterialPageRoute(

builder: (_) => Scaffold(

appBar: AppBar(
title: Text(
animal['nome'],
),
),

body: SingleChildScrollView(

padding:
const EdgeInsets.all(20),

child: Column(

children: [

CircleAvatar(
radius: 80,

backgroundImage:
(animal['foto'] != null &&
animal['foto']
.toString()
.isNotEmpty)

? MemoryImage(
    base64Decode(animal['foto'].toString()),
  )
: null,

child:
animal['foto'] ==
null

? const Icon(
Icons.pets,
size: 80,
)

: null,
),

const SizedBox(
height: 20,
),

Text(
animal['nome'],

style:
const TextStyle(
fontSize: 28,
fontWeight:
FontWeight.bold,
),
),

const SizedBox(
height: 20,
),

Card(
child: ListTile(
leading:
const Icon(
Icons.cake,
),
title:
const Text(
'Idade',
),
subtitle:
Text(
animal['idade'],
),
),
),

Card(
child: ListTile(
leading:
const Icon(
Icons.pets,
),
title:
const Text(
'Porte',
),
subtitle:
Text(
animal['porte'],
),
),
),

Card(
child: ListTile(
leading:
const Icon(
Icons.description,
),
title:
const Text(
'Descrição',
),
subtitle:
Text(
animal['descricao'],
),
),
),

const SizedBox(
height: 20,
),

ElevatedButton.icon(

onPressed:
() async {

final url =
Uri.parse(
'https://api.whatsapp.com/send?phone=5562986438664',
);

await launchUrl(
url,
mode:
LaunchMode.externalApplication,
);

},

icon:
const Icon(
Icons.chat,
),

label:
const Text(
'Contato',
),

),

],

),

),

),

),

);

},

),

const SizedBox(
width: 4,
),

IconButton(

icon: const Icon(
Icons.edit,
size: 20,
),

onPressed: () async {

Navigator.push(
context,
MaterialPageRoute(
builder: (context) => CadastroAnimalScreen(animal: {
  ...animal,
  'id': snapshot.data!.docs[index].id,
},
),
),
);

},

),

],

),
 onLongPress: () async {
  if (FirebaseAuth.instance.currentUser?.uid != 'AAmOSaqwN9QThXn6Dy931joQpI42') {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Apenas administradores podem excluir animais.'),
    ),
  );
  return;
}
  await showDialog(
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
          onPressed: () async {
            await docs[index].reference.delete();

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
);
},
),
), // fecha Expanded
], // fecha children
), // fecha Column
floatingActionButton:
FirebaseAuth.instance.currentUser?.uid == 'AAmOSaqwN9QThXn6Dy931joQpI42'
? FloatingActionButton(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (_) => const CadastroAnimalScreen(),
),
);
},
child: const Icon(Icons.add),
)
: null,

);
}
}