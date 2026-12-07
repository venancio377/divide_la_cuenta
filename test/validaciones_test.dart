// RONDA 5 · Errores: qué pasa cuando la cuenta está mal armada
import 'package:divide_la_cuenta/dominio/calculadora.dart';
import 'package:divide_la_cuenta/dominio/excepciones.dart';
import 'package:divide_la_cuenta/dominio/modelos.dart';
import 'package:flutter_test/flutter_test.dart';

/// Ayuda: espera que calcularCuenta lance CuentaInvalida con ESE mensaje.
void esperaError(
  String mensaje, {
  List<String> participantes = const ['Ana', 'Beto'],
  List<Platillo> platillos = const [],
  int propina = 10,
}) {
  expect(
    () => calcularCuenta(
      participantes: participantes,
      platillos: platillos,
      propinaPorcentaje: propina,
    ),
    throwsA(
      isA<CuentaInvalida>().having((e) => e.mensaje, 'mensaje', mensaje),
    ),
  );
}

void main() {
  group('RONDA 5 · validaciones', () {
    test('sin participantes no hay cuenta', () {
      esperaError('Agrega al menos un participante', participantes: const []);
    });

    test('nombres repetidos', () {
      esperaError('Hay nombres repetidos: Ana',
          participantes: const ['Ana', 'Ana']);
    });

    test('la propina debe estar entre 0 y 100', () {
      esperaError('La propina debe estar entre 0 y 100', propina: 101);
      esperaError('La propina debe estar entre 0 y 100', propina: -1);
    });

    test('el precio debe ser mayor a cero', () {
      esperaError(
        'El precio de "Agua" debe ser mayor a cero',
        platillos: const [
          Platillo(nombre: 'Agua', centavos: 0, consumidores: ['Ana']),
        ],
      );
    });

    test('un platillo sin dueño no se puede cobrar', () {
      esperaError(
        'El platillo "Tacos" no tiene dueño',
        platillos: const [
          Platillo(nombre: 'Tacos', centavos: 5000, consumidores: []),
        ],
      );
    });

    test('el dueño tiene que estar en la cuenta', () {
      esperaError(
        '"Zoe" no está en la cuenta',
        platillos: const [
          Platillo(nombre: 'Tacos', centavos: 5000, consumidores: ['Zoe']),
        ],
      );
    });
  });
}
