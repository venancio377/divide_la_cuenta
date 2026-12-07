// =====================================================================
// LÓGICA DE NEGOCIO · RONDA 1 · Dividir dinero sin perder centavos
// =====================================================================
// Aquí NO hay pantalla ni API. Es código puro de Dart: recibe números y
// regresa números, por eso es fácil de probar.
//
// REGLA DE ORO: el dinero se maneja SIEMPRE en CENTAVOS (int).
// $10.00 se guarda como 1000. Así nunca hay errores de decimales.

/// Divide [totalCentavos] entre [partes] personas y regresa lo que le toca
/// a cada una. La suma de la lista SIEMPRE es igual al total.
///
/// Ejemplo: dividirIgual(1000, 3) -> [334, 333, 333]
/// El centavo que sobra se le da a los primeros de la lista, siempre igual
/// (así el resultado es predecible y se puede probar).
List<int> dividirIgual(int totalCentavos, int partes) {
  final base = totalCentavos ~/ partes; // lo que le toca a todos
  final sobran = totalCentavos % partes; // centavos que no alcanzaron a repartirse
  return [
    for (var i = 0; i < partes; i++) i < sobran ? base + 1 : base,
  ];
}
