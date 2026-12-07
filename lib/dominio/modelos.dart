// =====================================================================
// MODELO · RONDA 2 · Qué es un platillo
// =====================================================================

/// Un platillo de la cuenta. Puede ser de una persona o compartido.
class Platillo {
  const Platillo({
    required this.nombre,
    required this.centavos,
    required this.consumidores,
  });

  final String nombre;

  /// Precio en CENTAVOS (ej. $90.00 = 9000).
  final int centavos;

  /// Quiénes se lo comieron. Si hay más de uno, es compartido.
  final List<String> consumidores;

  bool get esCompartido => consumidores.length > 1;
}
