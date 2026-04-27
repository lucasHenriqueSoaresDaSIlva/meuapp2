import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Botão Seguir',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SeguirButtonPage(),
    );
  }
}

// Widget principal com estado (StatefulWidget)
class SeguirButtonPage extends StatefulWidget {
  const SeguirButtonPage({super.key});

  @override
  State<SeguirButtonPage> createState() => _SeguirButtonPageState();
}

class _SeguirButtonPageState extends State<SeguirButtonPage> {
  // Variável de estado: false = "Não Seguindo", true = "Seguindo"
  bool isFollowing = false;

  // Método chamado ao clicar no botão
  void _toggleFollow() {
    setState(() {
      // A inversão do valor deve ocorrer DENTRO do setState()
      isFollowing = !isFollowing;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Componente Seguir'),
      ),
      body: Center(
        // O botão fica centralizado na tela
        child: ElevatedButton(
          onPressed: _toggleFollow,
          // Estilo dinâmico baseado no estado isFollowing
          style: ElevatedButton.styleFrom(
            backgroundColor: isFollowing ? Colors.green : Colors.blue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            textStyle: const TextStyle(fontSize: 18),
          ),
          child: Text(isFollowing ? 'Seguindo' : 'Seguir'),
        ),
      ),
    );
  }
}