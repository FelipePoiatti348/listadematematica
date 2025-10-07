import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(const HomePage());
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Exercicio')),
      body: ListView(
        children: [
          ListTile(
            leading: const CircleAvatar(child: Text('1')),
            title: const Text('Exercicio 01'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.pushNamed(context, '/ex1-soma'),
          ),
          ListTile(
            leading: const CircleAvatar(child: Text('2')),
            title: const Text('Exercicio 02'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.pushNamed(context, '/ex2-media'),
          ),
          ListTile(
            leading: const CircleAvatar(child: Text('3')),
            title: const Text('Exercicio 03'),
            onTap: () => Navigator.pushNamed(context, '/ex3-minutos'),
          ),
          ListTile(
            leading: const CircleAvatar(child: Text('4')),
            title: const Text('Exercicio 04'),
            onTap: () => Navigator.pushNamed(context, '/ex4-velocidade'),
          ),
          ListTile(
            leading: const CircleAvatar(child: Text('5')),
            title: const Text('Exercicio 05'),
            onTap: () => Navigator.pushNamed(context, '/ex5-desconto'),
          ),
          ListTile(
            leading: const CircleAvatar(child: Text('6')),
            title: const Text('Exercicio 06'),
            onTap: () => Navigator.pushNamed(context, '/ex6-juros'),
          ),
        ],
      ),
    );
  }
}\
