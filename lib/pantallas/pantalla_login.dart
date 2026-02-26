import 'package:flutter/material.dart';
import '../componentes/campo_personalizado.dart';
import '../componentes/boton_personalizado.dart';
import '../tema/tema_app.dart';

class PantallaLogin extends StatefulWidget {
  const PantallaLogin({super.key});

  @override
  State<PantallaLogin> createState() => _PantallaLoginState();
}

class _PantallaLoginState extends State<PantallaLogin> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() { _emailCtrl.dispose(); _passCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: TemaApp.gradienteFondo),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.insights, size: 80, color: TemaApp.azulOscuro),
                  const SizedBox(height: 10),
                  const Text('FinanTrack', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 40),
                  CampoPersonalizado(hint: 'Correo electrónico', controller: _emailCtrl),
                  CampoPersonalizado(hint: 'Contraseña', controller: _passCtrl, obscureText: true),
                  const SizedBox(height: 20),
                  BotonPersonalizado(
                    texto: 'Iniciar sesión',
                    onPressed: () => Navigator.pushReplacementNamed(context, '/inicio'),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('¿No tienes cuenta? '),
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/registro'),
                        child: const Text('Regístrate', style: TextStyle(color: TemaApp.azulClaro, fontWeight: FontWeight.bold)),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}