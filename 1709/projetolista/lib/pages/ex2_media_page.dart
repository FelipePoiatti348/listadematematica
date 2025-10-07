import 'package:flutter/material.dart';

class Ex2MediaPage extends StatefulWidget {
  const Ex2MediaPage({super.key});

  @override
  State<Ex2MediaPage> createState() => _Ex2MediaPageState();
}

class _Ex2MediaPageState extends State<Ex2MediaPage> {
  final _c1 = TextEditingController();
  final _c2 = TextEditingController();
  final _c3 = TextEditingController();
  double? _resultado;

  void _calcular() {
    final n1 = double.tryParse(_c1.text.replaceAll(',', '.'));
    final n2 = double.tryParse(_c2.text.replaceAll(',', '.'));
    final n3 = double.tryParse(_c3.text.replaceAll(',', '.'));

    if (n1 == null || n2 == null || n3 == null) return;

    setState(() => _resultado = (n1 + n2 + n3) / 3);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ex2 - Média aritmética')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _c1,
              decoration: const InputDecoration(labelText: 'Número 1'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _c2,
              decoration: const InputDecoration(labelText: 'Número 2'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _c3,
              decoration: const InputDecoration(labelText: 'Número 3'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _calcular,
              child: const Text('Calcular média'),
            ),
            const SizedBox(height: 12),
            if (_resultado != null)
              Text(
                'Média = ${_resultado!.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
