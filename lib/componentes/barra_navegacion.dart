import 'package:flutter/material.dart';

class BarraNavegacion extends StatelessWidget {
  final int currentIndex;

  const BarraNavegacion({super.key, required this.currentIndex});

  void _onItemTapped(BuildContext context, int index) {
    if (index == currentIndex) return;
    switch (index) {
      case 0: Navigator.pushReplacementNamed(context, '/inicio'); break;
      case 1: Navigator.pushReplacementNamed(context, '/mis_gastos'); break;
      case 2: Navigator.pushReplacementNamed(context, '/nuevo_ingreso'); break;
      case 3: break; // Perfil inactivo temporalmente
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) => _onItemTapped(context, index),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF1E4F7A),
      unselectedItemColor: Colors.grey,
      selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
        BottomNavigationBarItem(icon: Icon(Icons.money), label: 'Gastos'),
        BottomNavigationBarItem(icon: Icon(Icons.price_change), label: 'Ingresos'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
      ],
    );
  }
}