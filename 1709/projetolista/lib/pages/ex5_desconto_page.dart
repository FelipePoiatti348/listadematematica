import 'package:flutter/material.dart';

class Ex5DescontoPage extends StatefulWidget {
  const Ex5DescontoPage({super.key});

  @override
  State<Ex5DescontoPage> createState() => _Ex5DescontoPageState();
}

class _Ex5DescontoPageState extends State<Ex5DescontoPage> {
  final _preco = TextEditingController();
  final _desc = TextEditingController();
  double? _resultado;

  void _calcular() {
    final p = double.tryParse(_preco.text.replaceAll(',', '.'));
    final d = double.tryParse(_desc.text.replaceAll(',', '.'));

    if (p == null || d == null) return;

    setState(() => _resultado = p * (1 - d / 100));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ex5 – Preço com desconto')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _preco,
              decoration: const InputDecoration(labelText: 'Preço'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _desc,
              decoration: const InputDecoration(labelText: 'Desconto (%)'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _calcular,
              child: const Text('Calcular'),
            ),
            const SizedBox(height: 12),
            if (_resultado != null)
              Text(
                'Preço final = R\$ ${_resultado!.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
