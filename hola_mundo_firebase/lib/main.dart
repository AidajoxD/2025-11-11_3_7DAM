import 'package:flutter/material.dart';
// Paquetes necesarios para la conexión con Firebase
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Este archivo es generado por 'flutterfire configure'

// --- 1. FUNCIÓN PRINCIPAL (main) ---
void main() async {
  // Asegura que los Widgets de Flutter estén inicializados antes de Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa la conexión con Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Ejecuta la aplicación
  runApp(const MyApp());
}


// --- 2. WIDGET PRINCIPAL (MyApp) ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hola Mundo con Firebase',
      // Define el tema de la aplicación
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Define la pantalla inicial (Home)
      home: const MyHomePage(),
    );
  }
}


// --- 3. PANTALLA INICIAL (MyHomePage) ---
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi App Base'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              '¡Hola Mundo!',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              'Firebase inicializado correctamente.',
              style: TextStyle(fontSize: 16, color: Colors.green),
            ),
          ],
        ),
      ),
    );
  }
}