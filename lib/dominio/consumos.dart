// =====================================================================
// LÓGICA DE NEGOCIO · RONDA 2 · Cuánto consumió cada quien
// =====================================================================
import 'division.dart';
import 'modelos.dart';

/// Regresa cuánto consumió cada participante (en centavos), sin propina.
///
/// - Un platillo individual se le suma completo a su dueño.
/// - Un platillo compartido se divide SOLO entre quienes lo comieron
///   (no entre todos los de la mesa).
/// - Quien no consumió nada aparece con 0.
Map<String, int> consumoPorPersona(
  List<String> participantes,
  List<Platillo> platillos,
) {
  // Todos empiezan en 0, aunque no hayan pedido nada.
  final consumo = {for (final p in participantes) p: 0};

  for (final platillo in platillos) {
    final partes = dividirIgual(platillo.centavos, platillo.consumidores.length);
    for (var i = 0; i < platillo.consumidores.length; i++) {
      final quien = platillo.consumidores[i];
      consumo[quien] = (consumo[quien] ?? 0) + partes[i];
    }
  }
  return consumo;
}
