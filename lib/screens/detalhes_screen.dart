import 'dart:convert';
import 'package:flutter/material.dart';

class DetalhesScreen extends StatelessWidget {

final Map<String, dynamic> animal;

const DetalhesScreen({
super.key,
required this.animal,
});

@override
Widget build(BuildContext context) {

final foto = animal['foto'];

return Scaffold(

appBar: AppBar(
title: Text(animal['nome']),
),

body: Padding(
padding: const EdgeInsets.all(20),

child: Column(

children: [

CircleAvatar(
radius: 80,

backgroundImage:
foto != null &&
foto.toString().trim().isNotEmpty
? MemoryImage(base64Decode(foto.toString()))
: null,

child:
foto == null ||
foto.toString().trim().isEmpty
? const Icon(
Icons.pets,
size: 60,
)
: null,
),

const SizedBox(height: 20),

Text(
animal['nome'],
style: const TextStyle(
fontSize: 28,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 20),

Text('Idade: ${animal['idade']}'),

Text('Porte: ${animal['porte']}'),

const SizedBox(height: 10),

Text(
animal['descricao'],
textAlign: TextAlign.center,
),

],

),

),

);

}

}