import 'package:flutter/material.dart';
import '../componentes/barra_navegacion.dart';
import '../tema/tema_app.dart';

class PantallaMisGastos extends StatelessWidget {
  const PantallaMisGastos({super.key});

  Widget _crearItemGasto(String titulo, String subtitulo, String monto) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: TemaApp.sombraLigera,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(subtitulo, style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 4),
              Text(monto, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          Row(
            children: [
              Column(
                children: [
                  IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () {}, padding: EdgeInsets.zero, constraints: const BoxConstraints()),
                  const Text('Editar', style: TextStyle(fontSize: 10, color: Colors.blue)),
                ],
              ),
              const SizedBox(width: 15),
              Column(
                children: [
                  IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () {}, padding: EdgeInsets.zero, constraints: const BoxConstraints()),
                  const Text('Eliminar', style: TextStyle(fontSize: 10, color: Colors.red)),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TemaApp.fondo,
      appBar: AppBar(
        flexibleSpace: Container(decoration: const BoxDecoration(gradient: TemaApp.gradienteHeader)),
        title: const Text('Mis gastos', style: TextStyle(color: Colors.white)),
        automaticallyImplyLeading: false, // Oculta flecha por BottomNav
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _crearItemGasto('Comida rápida', 'Alimentos', '\$200'),
          _crearItemGasto('Cine', 'Entretenimiento', '\$150'),
          _crearItemGasto('Gasolina', 'Transporte', '\$300'),
          _crearItemGasto('Despensa', 'Alimentos', '\$800'),
        ],
      ),
      bottomNavigationBar: const BarraNavegacion(currentIndex: 1),
    );
  }
}