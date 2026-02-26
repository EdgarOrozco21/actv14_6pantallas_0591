import 'package:flutter/material.dart';
import 'pantallas/pantalla_login.dart';
import 'pantallas/pantalla_registro.dart';
import 'pantallas/pantalla_inicio.dart';
import 'pantallas/pantalla_nuevo_gasto.dart';
import 'pantallas/pantalla_mis_gastos.dart';
import 'pantallas/pantalla_nuevo_ingreso.dart';
import 'tema/tema_app.dart';

void main() {
  runApp(const FinanTrackApp());
}

class FinanTrackApp extends StatelessWidget {
  const FinanTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FinanTrack',
      theme: ThemeData(
        scaffoldBackgroundColor: TemaApp.fondo,
      ),
      initialRoute: '/login',
      onGenerateRoute: (settings) {
        Widget page;
        switch (settings.name) {
          case '/login': page = const PantallaLogin(); break;
          case '/registro': page = const PantallaRegistro(); break;
          case '/inicio': page = const PantallaInicio(); break;
          case '/nuevo_gasto': page = const PantallaNuevoGasto(); break;
          case '/mis_gastos': page = const PantallaMisGastos(); break;
          case '/nuevo_ingreso': page = const PantallaNuevoIngreso(); break;
          default: page = const PantallaLogin();
        }

        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      },
    );
  }
}