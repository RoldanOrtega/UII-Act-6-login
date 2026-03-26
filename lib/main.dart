import 'package:flutter/material.dart';
import 'insesion.dart';
import 'registro.dart';

void main() => runApp(const LecturasApp());

class LecturasApp extends StatelessWidget {
  const LecturasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lecturas-Andrea Roldan 6-I',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: const Color(0xFF6A1B9A), 
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView( // Para evitar errores en pantallas pequeñas
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ICONO DE LIBRO ABIERTO
              const Icon(Icons.menu_book, color: Color(0xFF6A1B9A), size: 80),
              const SizedBox(height: 20),
              // TÍTULO ACTUALIZADO
              const Text(
                "Lecturas\nAndrea Roldan 6-I",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white, 
                  fontSize: 28, 
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2
                ),
              ),
              const SizedBox(height: 60),
              
              _buildMainButton(context, "Iniciar Sesión", const LoginScreen(), const Color(0xFFBB86FC)),
              const SizedBox(height: 20),
              _buildMainButton(context, "Registrarse", const RegisterScreen(), const Color(0xFFBB86FC)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainButton(BuildContext context, String text, Widget page, Color color) {
    return SizedBox(
      width: 280,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => page)),
        child: Text(text, style: const TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}