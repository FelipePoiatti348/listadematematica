import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/ex1_soma_page.dart';
import 'pages/ex2_media_page.dart';
import 'pages/ex3_minutos_page.dart';
import 'pages/ex4_velocidade_page.dart';
import 'pages/ex5_desconto_page.dart';
import 'pages/ex6_juros_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exercícios Flutter',
      theme: ThemeData(
        colorSchemeSeed: Colors.amberAccent,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/ex1-soma': (context) => const Ex1SomaPage(),
        '/ex2-media': (context) => const Ex2MediaPage(),
        '/ex3-minutos': (context) => const Ex3MinutosPage(),
        '/ex4-velocidade': (context) => const Ex4VelocidadePage(),
        '/ex5-desconto': (context) => const Ex5DescontoPage(),
        '/ex6-juros': (context) => const Ex6JurosPage(),
      },
    );
  }
}
