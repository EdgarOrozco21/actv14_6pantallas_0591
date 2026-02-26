import 'package:flutter/material.dart';

class TemaApp {
  static const Color fondo = Color(0xFFF4F6F9); // Fondo gris muy claro
  static const Color azulOscuro = Color(0xFF154360);
  static const Color azulClaro = Color(0xFF2980B9);
  
  static const LinearGradient gradienteFondo = LinearGradient(
    colors: [azulClaro, fondo, fondo],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.4, 1.0],
  );

  static const LinearGradient gradienteHeader = LinearGradient(
    colors: [Color(0xFF1E4F7A), Color(0xFF2E6DA4)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient gradienteBoton = LinearGradient(
    colors: [Color(0xFF34C759), Color(0xFF28A745)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static List<BoxShadow> sombraLigera = [
    const BoxShadow(
      color: Colors.black12,
      blurRadius: 6,
      offset: Offset(0, 3),
    )
  ];
}