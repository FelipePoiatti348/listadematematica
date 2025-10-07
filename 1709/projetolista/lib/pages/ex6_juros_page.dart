import 'package:flutter/material.dart';

class Ex6JurosPage extends StatefulWidget {
  const Ex6JurosPage({super.key});

  @override
  State<Ex6JurosPage> createState() => _Ex6JurosPageState();
}

class _Ex6JurosPageState extends State<Ex6JurosPage> {
  final _cPr = TextEditingController();   // Principal
  final _cTr = TextEditingController();   // Taxa
  final _cTl = TextEditingController();   // Tempo
  double? _resultado;

  void _calcular() {
    final p = double.tryParse(_cPr.text.replaceAll(',', '.'));
    final i = double.tryParse(_cTr.text.replaceAll(',', '.'));
    final t = double.tryParse(_cTl.text.replaceAll(',', '.'));

    if (p == null || i == null || t == null) return;

    // Fórmula de juros simples: M = P * (1 + (i/100) * t)
    setState(() => _resultado = p * (1 + (i / 100) * t));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ex6 – Juros simples')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _cPr,
              decoration: const InputDecoration(labelText: 'Principal (R\$)'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _cTr,
              decoration: const InputDecoration(labelText: 'Taxa (%) por período'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _cTl,
              decoration: const InputDecoration(labelText: 'Número de períodos'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _calcular,
              child: const Text('Calcular valor futuro'),
            ),
            const SizedBox(height: 12),
            if (_resultado != null)
              Text(
                'Valor futuro = R\$ ${_resultado!.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
