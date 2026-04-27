import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const SorteadorApp());
}

class SorteadorApp extends StatelessWidget {
  const SorteadorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sorteador SENAI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const TelaSorteador(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TelaSorteador extends StatefulWidget {
  const TelaSorteador({super.key});

  @override
  State<TelaSorteador> createState() => _TelaSorteadorState();
}

class _TelaSorteadorState extends State<TelaSorteador> {
  // Variável de estado para armazenar o número sorteado
  int numeroSorteado = 0;
  
  // Instância do gerador aleatório
  final Random random = Random();

  // Método para sortear um novo número
  void sortearNumero() {
    setState(() {
      // Gera número entre 1 e 100 (nextInt(100) gera 0-99, então somamos 1)
      numeroSorteado = random.nextInt(100) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sorteador SENAI'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 33, 243, 233),
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Número sorteado em destaque
            Text(
              numeroSorteado == 0 ? '?' : numeroSorteado.toString(),
              style: const TextStyle(
                fontSize: 120,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 33, 229, 243),
                fontFamily: 'monospace',
              ),
            ),
            
            const SizedBox(height: 40), // Espaçamento entre número e botão
            
            // Botão para sortear
            ElevatedButton(
              onPressed: sortearNumero,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 33, 226, 243),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                textStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 5,
              ),
              child: const Text('Tentar a Sorte'),
            ),
            
            const SizedBox(height: 20),
            
            // Texto informativo (opcional - demonstração extra)
            if (numeroSorteado != 0)
              Text(
                'Seu número da sorte é $numeroSorteado!',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
          ],
        ),
      ),
    );
  }
}