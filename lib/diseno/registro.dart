// Importa la librería principal de Material Design de Flutter.
import 'package:flutter/material.dart';

// Clase que representa la pantalla de registro.
class RegistroScreen extends StatefulWidget {
  final String usuario; // Parámetro opcional para el usuario.
  const RegistroScreen({super.key, required this.usuario});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  // Controlador para el campo de texto del nombre.
  final TextEditingController _nombreCtrl = TextEditingController();
  // Controlador para el campo de texto de la cédula.
  final TextEditingController _cedulaCtrl = TextEditingController();
  // Controlador para el campo de texto de la ciudad.
  final TextEditingController _ciudadCtrl = TextEditingController();

  // Variable de estado para guardar el texto que se mostrará al presionar el botón.
  String _datos = '';

  @override
  void dispose() {
    // Libera los controladores cuando el widget se destruye.
    _nombreCtrl.dispose();
    // Libera los controladores cuando el widget se destruye.
    _cedulaCtrl.dispose();
    // Libera los controladores cuando el widget se destruye.
    _ciudadCtrl.dispose();
    super.dispose();
  }

  // Método que se ejecuta al presionar "Mostrar datos"
  void _mostrarDatos() {
    setState(() {
      // Usamos comillas triples para el texto multilínea sin usar el signo +
      _datos = '''Nombre: ${_nombreCtrl.text}
       Cédula: ${_cedulaCtrl.text}
       Ciudad: ${_ciudadCtrl.text}''';
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green, // Color verde de la captura
        foregroundColor: Colors.white, // Texto blanco
        title: const Text(
            'Registro de Cliente',
            style: TextStyle(fontFamily: 'serif', fontSize: 20)
        ), // Título de la pantalla
      ),

      // Usamos SingleChildScrollView por si el teclado tapa el contenido
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0), // Margen interior
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch, // Estira los hijos al ancho
          children: [
            const SizedBox(height: 10), // Separador

            // Texto de bienvenida con el usuario recibido
            Text(
              'Bienvenido, ${widget.usuario} "Usuario"}', // Usa ?? por si viene nulo
              style: const TextStyle(fontSize: 18, color: Colors.black54),
            ),

            const SizedBox(height: 20), // Separador

            // --- CAMPO: NOMBRE COMPLETO ---
            TextField(
              controller: _nombreCtrl, // Asigna el controlador
              decoration: const InputDecoration(
                labelText: 'Nombre completo', // Etiqueta
                border: OutlineInputBorder(), // Borde visible
              ),
            ),
            const SizedBox(height: 15), // Separador

            // --- CAMPO: CÉDULA ---
            TextField(
              controller: _cedulaCtrl, // Asigna el controlador
              keyboardType: TextInputType.number, // Teclado numérico para la cédula
              decoration: const InputDecoration(
                labelText: 'Cédula', // Etiqueta
                border: OutlineInputBorder(), // Borde visible
              ),
            ),
            const SizedBox(height: 15), // Separador

            // --- CAMPO: CIUDAD ---
            TextField(
              controller: _ciudadCtrl, // Asigna el controlador
              decoration: const InputDecoration(
                labelText: 'Ciudad', // Etiqueta
                border: OutlineInputBorder(), // Borde visible
              ),
            ),
            const SizedBox(height: 20), // Separador

            // --- BOTÓN: MOSTRAR DATOS ---
            ElevatedButton(
              onPressed: _mostrarDatos, // Llama a la función
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, // Color verde
                foregroundColor: Colors.white, // Texto blanco
                padding: const EdgeInsets.symmetric(vertical: 15), // Botón alto
              ),
              child: const Text(
                  'Mostrar datos',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
              ),
            ),
            const SizedBox(height: 20), // Separador

            // --- RECUADRO DE RESULTADOS ---
            // Se muestra solo si _datos no está vacío
            if (_datos.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16), // Relleno interior
                decoration: BoxDecoration(
                  color: Colors.green[50], // Fondo verde claro
                  border: Border.all(color: Colors.green), // Borde verde
                  borderRadius: BorderRadius.circular(8), // Bordes redondeados
                ),
                child: Text(
                  _datos, // Muestra los datos capturados
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
          ],
        ),
      ),
    );
  }
}