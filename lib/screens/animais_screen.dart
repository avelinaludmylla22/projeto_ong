import 'package:flutter/material.dart';

class AnimaisScreen extends StatelessWidget {
  const AnimaisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animais'),
      ),
      body: const Center(
        child: Text(
          'Tela de animais',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}