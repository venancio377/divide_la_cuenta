// RONDA 1 · Pruebas de dividirIgual (lógica de negocio, sin pantalla)
import 'package:divide_la_cuenta/dominio/division.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RONDA 1 · dividirIgual', () {
    test('divide exacto entre 2', () {
      expect(dividirIgual(1000, 2), [500, 500]);
    });

    test('el centavo que sobra se lo lleva el primero', () {
      expect(dividirIgual(1000, 3), [334, 333, 333]);
    });

    test('si hay menos centavos que personas, no se pierde nada', () {
      expect(dividirIgual(1, 3), [1, 0, 0]);
    });

    test('la suma SIEMPRE es igual al total', () {
      for (var total = 0; total <= 500; total += 7) {
        for (var partes = 1; partes <= 9; partes++) {
          final reparto = dividirIgual(total, partes);
          expect(reparto.fold<int>(0, (a, b) => a + b), total);
          expect(reparto.length, partes);
        }
      }
    });
  });
}
