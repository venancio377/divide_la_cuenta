// =====================================================================
// LÓGICA DE NEGOCIO · RONDAS 4 y 5 · La cuenta completa
// =====================================================================
// Esta es la función que junta todo: consumo + propina + validaciones.
import 'consumos.dart';
import 'excepciones.dart';
import 'modelos.dart';
import 'propina.dart';

/// Lo que regresa [calcularCuenta]. Todo en CENTAVOS.
class ResultadoCuenta {
  const ResultadoCuenta({
    required this.consumo,
    required this.propina,
    required this.total,
    required this.subtotal,
    required this.propinaTotal,
    required this.granTotal,
  });

  final Map<String, int> consumo; // lo que consumió cada quien
  final Map<String, int> propina; // su parte de la propina
  final Map<String, int> total; // consumo + propina = lo que PAGA cada quien
  final int subtotal;
  final int propinaTotal;
  final int granTotal;
}

/// Calcula cuánto paga cada persona. Lanza [CuentaInvalida] si algo está mal.
ResultadoCuenta calcularCuenta({
  required List<String> participantes,
  required List<Platillo> platillos,
  required int propinaPorcentaje,
}) {
  // RONDA 5: primero se validan los datos.
  _validar(participantes, platillos, propinaPorcentaje);

  // RONDA 4: luego se calcula.
  final consumo = consumoPorPersona(participantes, platillos);
  final subtotal = consumo.values.fold<int>(0, (a, b) => a + b);
  final propinaDeTodos = propinaTotal(subtotal, propinaPorcentaje);
  final propina = repartirProporcional(propinaDeTodos, consumo);
  final total = {for (final n in consumo.keys) n: consumo[n]! + propina[n]!};

  return ResultadoCuenta(
    consumo: consumo,
    propina: propina,
    total: total,
    subtotal: subtotal,
    propinaTotal: propinaDeTodos,
    granTotal: subtotal + propinaDeTodos,
  );
}

// ---------------------------------------------------------------------
// VALIDACIONES (RONDA 5)
// ---------------------------------------------------------------------
void _validar(
  List<String> participantes,
  List<Platillo> platillos,
  int propinaPorcentaje,
) {
  if (participantes.isEmpty) {
    throw const CuentaInvalida('Agrega al menos un participante');
  }
  if (propinaPorcentaje < 0 || propinaPorcentaje > 100) {
    throw const CuentaInvalida('La propina debe estar entre 0 y 100');
  }
  final vistos = <String>{};
  for (final p in participantes) {
    if (!vistos.add(p)) throw CuentaInvalida('Hay nombres repetidos: $p');
  }
  for (final platillo in platillos) {
    if (platillo.centavos <= 0) {
      throw CuentaInvalida('El precio de "${platillo.nombre}" debe ser mayor a cero');
    }
    if (platillo.consumidores.isEmpty) {
      throw CuentaInvalida('El platillo "${platillo.nombre}" no tiene dueño');
    }
    for (final quien in platillo.consumidores) {
      if (!participantes.contains(quien)) {
        throw CuentaInvalida('"$quien" no está en la cuenta');
      }
    }
  }
}
