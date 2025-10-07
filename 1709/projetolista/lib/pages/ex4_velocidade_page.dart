import 'package:flutter/material.dart';

class Ex4VelocidadePage extends StatefulWidget {
  const Ex4VelocidadePage({super.key});

  @override
  State<Ex4VelocidadePage> createState() => _Ex4VelocidadePageState();
}

class _Ex4VelocidadePageState extends State<Ex4VelocidadePage> {
  final _c = TextEditingController();
  double? _resultado;

  void _converter() {
    final kmh = double.tryParse(_c.text.replaceAll(',', '.'));
    if (kmh == null) return;

    // Conversão de km/h para m/s
    setState(() => _resultado = kmh / 3.6);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ex4 - km/h → m/s')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _c,
              decoration: const InputDecoration(labelText: 'Velocidade (km/h)'),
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
                '${_resultado!.toStringAsFixed(2)} m/s',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
