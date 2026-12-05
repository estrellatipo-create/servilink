
import 'package:flutter/material.dart';
import 'screens/directorio_screen.dart';
import 'screens/registro_trabajador_screen.dart';

void main() {
  runApp(const ServiLinkApp());
}

class ServiLinkApp extends StatelessWidget {
  const ServiLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ServiLink',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1769AA),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F8FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1769AA),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const BienvenidaScreen(),
    );
  }
}

class BienvenidaScreen extends StatelessWidget {
  const BienvenidaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.handyman,
                  size: 100,
                  color: Color(0xFF1769AA),
                ),
                const SizedBox(height: 20),
                const Text(
                  'ServiLink',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1769AA),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Conectamos personas con buenos servicios',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 45),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const DirectorioScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.search),
                    label: const Text(
                      'Ingresar como cliente',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const RegistroTrabajadorScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.engineering),
                    label: const Text(
                      'Ingresar como trabajador',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
