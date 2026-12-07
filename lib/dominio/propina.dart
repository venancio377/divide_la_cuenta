// =====================================================================
// LÓGICA DE NEGOCIO · RONDA 3 · Propina repartida proporcional
// =====================================================================
import 'division.dart';

/// Propina total en centavos. Ej: propinaTotal(24000, 10) -> 2400.
/// Se usa aritmética de enteros (+50 ~/ 100) para redondear sin decimales.
int propinaTotal(int subtotalCentavos, int porcentaje) =>
    (subtotalCentavos * porcentaje + 50) ~/ 100;

/// Reparte [total] centavos entre varias personas EN PROPORCIÓN a su peso
/// (lo que consumió cada una). Usa el "método del resto mayor":
///   1. A cada quien le toca la parte entera de su proporción.
///   2. Los centavos que sobran se reparten a quien tuvo el resto más grande.
/// Resultado: la suma SIEMPRE es exactamente [total].
Map<String, int> repartirProporcional(int total, Map<String, int> pesos) {
  final nombres = pesos.keys.toList();
  final sumaPesos = pesos.values.fold<int>(0, (a, b) => a + b);

  // Si nadie pesa nada (todos en 0), se reparte en partes iguales.
  if (sumaPesos == 0) {
    final partes = dividirIgual(total, nombres.length);
    return {for (var i = 0; i < nombres.length; i++) nombres[i]: partes[i]};
  }

  final base = <String, int>{};
  final restos = <String, int>{};
  for (final n in nombres) {
    final producto = total * pesos[n]!;
    base[n] = producto ~/ sumaPesos; // parte entera
    restos[n] = producto % sumaPesos; // lo que quedó "colgando"
  }

  // Centavos que faltan por repartir porque cada quien recibió solo la parte entera.
  var faltan = total - base.values.fold<int>(0, (a, b) => a + b);

  // Primero los de resto más grande; si empatan, el primero de la lista.
  final orden = [...nombres]
    ..sort((a, b) {
      final porResto = restos[b]!.compareTo(restos[a]!);
      return porResto != 0
          ? porResto
          : nombres.indexOf(a).compareTo(nombres.indexOf(b));
    });

  for (final n in orden) {
    if (faltan <= 0) break;
    base[n] = base[n]! + 1;
    faltan--;
  }
  return base;
}
