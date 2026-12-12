// Importa la librería principal de Material Design de Flutter.
import 'package:flutter/material.dart';
// Importa la pantalla de registro. que está en la carpeta diseno.
import 'package:marco_satan_banchon_examen_6sc/diseno/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Sobreescritura del método build para construir la aplicación.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Acceso · AgroInsumos',
      home: const LoginScreen(),
    );
  }
}




