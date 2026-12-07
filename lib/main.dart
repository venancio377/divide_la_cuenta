// =====================================================================
// PUNTO DE ENTRADA · RONDA 6 · Aquí arranca la app
// =====================================================================
import 'package:flutter/material.dart';

import 'presentacion/cuenta_viewmodel.dart';
import 'presentacion/pantalla_cuenta.dart';

void main() => runApp(const DivideLaCuentaApp());

class DivideLaCuentaApp extends StatefulWidget {
  const DivideLaCuentaApp({super.key});

  @override
  State<DivideLaCuentaApp> createState() => _DivideLaCuentaAppState();
}

class _DivideLaCuentaAppState extends State<DivideLaCuentaApp> {
  final _vm = CuentaViewModel(); // un solo ViewModel para toda la app

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Divide la Cuenta',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: PantallaCuenta(vm: _vm),
    );
  }
}
