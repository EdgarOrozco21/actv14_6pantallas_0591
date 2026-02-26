import 'package:flutter/material.dart';
import '../componentes/campo_personalizado.dart';
import '../componentes/boton_personalizado.dart';
import '../componentes/barra_navegacion.dart';
import '../tema/tema_app.dart';

class PantallaNuevoIngreso extends StatefulWidget {
  const PantallaNuevoIngreso({super.key});

  @override
  State<PantallaNuevoIngreso> createState() => _PantallaNuevoIngresoState();
}

class _PantallaNuevoIngresoState extends State<PantallaNuevoIngreso> {
  final _montoCtrl = TextEditingController();
  final _fuenteCtrl = TextEditingController();
  final _fechaCtrl = TextEditingController();

  @override
  void dispose() { _montoCtrl.dispose(); _fuenteCtrl.dispose(); _fechaCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TemaApp.fondo,
      appBar: AppBar(
        flexibleSpace: Container(decoration: const BoxDecoration(gradient: TemaApp.gradienteHeader)),
        title: const Text('Nuevo ingreso', style: TextStyle(color: Colors.white)),
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            CampoPersonalizado(hint: '', label: 'Monto', controller: _montoCtrl),
            CampoPersonalizado(hint: '', label: 'Fuente', controller: _fuenteCtrl),
            CampoPersonalizado(hint: '', label: 'Fecha', controller: _fechaCtrl),
            const SizedBox(height: 20),
            BotonPersonalizado(texto: 'Guardar ingreso', onPressed: () => Navigator.pop(context)),
          ],
        ),
      ),
      bottomNavigationBar: const BarraNavegacion(currentIndex: 2),
    );
  }
}