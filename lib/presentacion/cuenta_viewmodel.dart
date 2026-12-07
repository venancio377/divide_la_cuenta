// =====================================================================
// VIEWMODEL · RONDA 6 · El "cerebro" de la pantalla
// =====================================================================
// La pantalla NO calcula nada: le pide todo a este ViewModel, y este le
// pide los cálculos a la lógica de negocio (lib/dominio/calculadora.dart).
// Así la pantalla queda tonta y fácil de probar.
import 'package:flutter/foundation.dart';

import '../dominio/calculadora.dart';
import '../dominio/excepciones.dart';
import '../dominio/modelos.dart';

class CuentaViewModel extends ChangeNotifier {
  final List<String> participantes = [];
  final List<Platillo> platillos = [];
  int propinaPorcentaje = 10;

  /// Resultado vigente. Es null mientras falten participantes o platillos.
  ResultadoCuenta? resultado;

  /// Mensaje de error para mostrar en rojo. Null si todo está bien.
  String? error;

  void agregarParticipante(String nombre) {
    final limpio = nombre.trim();
    if (limpio.isEmpty) return;
    if (participantes.contains(limpio)) {
      error = 'Hay nombres repetidos: $limpio';
      notifyListeners();
      return;
    }
    participantes.add(limpio);
    error = null;
    _recalcular();
  }

  /// [centavos] va en centavos. Si el platillo no es válido, NO se agrega
  /// y se avisa con [error].
  void agregarPlatillo(String nombre, int centavos, List<String> consumidores) {
    final nuevo = Platillo(
      nombre: nombre.trim(),
      centavos: centavos,
      consumidores: consumidores,
    );
    try {
      // Se prueba la cuenta CON el platillo nuevo antes de aceptarlo.
      calcularCuenta(
        participantes: participantes,
        platillos: [...platillos, nuevo],
        propinaPorcentaje: propinaPorcentaje,
      );
      platillos.add(nuevo);
      error = null;
    } on CuentaInvalida catch (e) {
      error = e.mensaje;
    }
    _recalcular(conservarError: true);
  }

  void cambiarPropina(int porcentaje) {
    propinaPorcentaje = porcentaje;
    _recalcular();
  }

  void reiniciar() {
    participantes.clear();
    platillos.clear();
    resultado = null;
    error = null;
    notifyListeners();
  }

  void _recalcular({bool conservarError = false}) {
    if (participantes.isEmpty || platillos.isEmpty) {
      resultado = null;
    } else {
      try {
        resultado = calcularCuenta(
          participantes: participantes,
          platillos: platillos,
          propinaPorcentaje: propinaPorcentaje,
        );
        if (!conservarError) error = null;
      } on CuentaInvalida catch (e) {
        resultado = null;
        error = e.mensaje;
      }
    }
    notifyListeners();
  }
}
