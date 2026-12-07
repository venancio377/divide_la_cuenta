// =====================================================================
// ERRORES · RONDA 5 · Cuando la cuenta está mal armada
// =====================================================================

/// Se lanza cuando los datos de la cuenta no tienen sentido
/// (precio negativo, platillo sin dueño, etc.). El [mensaje] se le
/// muestra tal cual al usuario en la pantalla.
class CuentaInvalida implements Exception {
  const CuentaInvalida(this.mensaje);
  final String mensaje;

  @override
  String toString() => 'CuentaInvalida: $mensaje';
}
