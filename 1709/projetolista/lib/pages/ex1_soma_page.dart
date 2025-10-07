import 'package:flutter/material.dart';

class Ex1SomaPage extends StatefulWidget {
  const Ex1SomaPage({super.key});

  @override
  State<Ex1SomaPage> createState() => _Ex1SomaPageState();
}

class _Ex1SomaPageState extends State<Ex1SomaPage> {
  final n1 = TextEditingController();
  final n2 = TextEditingController();
  double resultado = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exemplo Soma'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: n1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Número 1'),
            ),
            TextField(
              controller: n2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Número 2'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  resultado = double.parse(n1.text) + double.parse(n2.text);
                });
              },
              child: const Text('Somar'),
            ),
            const SizedBox(height: 20),
            Text('Resultado: $resultado'),
          ],
        ),
      ),
    );
  }
}
