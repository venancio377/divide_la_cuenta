// =====================================================================
// AYUDA DE PANTALLA · RONDA 6 · Mostrar dinero bonito
// =====================================================================

/// Convierte centavos a texto de pesos. pesos(14300) -> "$143.00"
String pesos(int centavos) {
  final negativo = centavos < 0;
  final c = centavos.abs();
  final cent = (c % 100).toString().padLeft(2, '0');
  return '${negativo ? '-' : ''}\$${c ~/ 100}.$cent';
}
