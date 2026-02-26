import 'package:flutter/material.dart';
import '../componentes/barra_navegacion.dart';
import '../componentes/boton_personalizado.dart';
import '../tema/tema_app.dart';

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TemaApp.fondo,
      body: Stack(
        children: [
          // Header Azul
          Container(
            height: 220,
            decoration: const BoxDecoration(gradient: TemaApp.gradienteHeader),
            child: const SafeArea(
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: 20.0),
                  child: Text('Resumen mensual', style: TextStyle(color: Colors.white, fontSize: 24)),
                ),
              ),
            ),
          ),
          // Contenido superpuesto
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  // Requisito académico
                  const Text('Edgar Orozco - CBTIS 128', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 10),
                  // Card blanca grande
                  Container(
                    width: double.infinity,
                    height: 150,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: TemaApp.sombraLigera,
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Total gastado del mes', style: TextStyle(fontSize: 18, color: Colors.black87)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  // Botones
                  BotonPersonalizado(texto: 'Agregar gasto', onPressed: () => Navigator.pushNamed(context, '/nuevo_gasto')),
                  BotonPersonalizado(texto: 'Ver gastos', onPressed: () => Navigator.pushReplacementNamed(context, '/mis_gastos')),
                  BotonPersonalizado(texto: 'Presupuestos', onPressed: () {}),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BarraNavegacion(currentIndex: 0),
    );
  }
}