import 'package:flutter/material.dart';

class Ex3MinutosPage extends StatefulWidget {
  const Ex3MinutosPage({super.key});

  @override
  State<Ex3MinutosPage> createState() => _Ex3MinutosPageState();
}

class _Ex3MinutosPageState extends State<Ex3MinutosPage> {
  final _c = TextEditingController();
  String? _resultado;

  void _converter() {
    final m = int.tryParse(_c.text);
    if (m == null) return;

    // Divide minutos por 60 para achar as horas inteiras
    final h = m ~/ 60;

    // Pega os minutos restantes
    final min = m % 60;

    setState(() {
      _resultado = '$h:${min.toString().padLeft(2, '0')}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ex3 - Minutos para h:mm')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _c,
              decoration: const InputDecoration(labelText: 'Minutos (int)'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _converter,
              child: const Text('Converter'),
            ),
            const SizedBox(height: 12),
            if (_resultado != null)
              Text(
                _resultado!,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
