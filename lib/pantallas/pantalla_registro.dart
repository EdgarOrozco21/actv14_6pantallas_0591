import 'package:flutter/material.dart';
import '../componentes/campo_personalizado.dart';
import '../componentes/boton_personalizado.dart';
import '../tema/tema_app.dart';

class PantallaRegistro extends StatefulWidget {
  const PantallaRegistro({super.key});

  @override
  State<PantallaRegistro> createState() => _PantallaRegistroState();
}

class _PantallaRegistroState extends State<PantallaRegistro> {
  final _nombreCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _passConfirmCtrl = TextEditingController();

  @override
  void dispose() {
    _nombreCtrl.dispose(); _emailCtrl.dispose(); _passCtrl.dispose(); _passConfirmCtrl.dispose(); super.dispose();
  }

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
                children: [
                  const SizedBox(height: 40),
                  const Text('Crear cuenta', style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 40),
                  CampoPersonalizado(hint: 'Nombre', controller: _nombreCtrl),
                  CampoPersonalizado(hint: 'Correo electrónico', controller: _emailCtrl),
                  CampoPersonalizado(hint: 'Contraseña', controller: _passCtrl, obscureText: true),
                  CampoPersonalizado(hint: 'Contraseña', controller: _passConfirmCtrl, obscureText: true),
                  const SizedBox(height: 20),
                  BotonPersonalizado(texto: 'Registrarse', onPressed: () => Navigator.pop(context)),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('¿Ya tienes cuenta? '),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Text('Inicia sesión', style: TextStyle(color: TemaApp.azulOscuro, fontWeight: FontWeight.bold)),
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