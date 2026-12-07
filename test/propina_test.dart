// RONDA 3 · Pruebas de la propina y su reparto proporcional
import 'package:divide_la_cuenta/dominio/propina.dart';
import 'package:flutter_test/flutter_test.dart';

int suma(Map<String, int> m) => m.values.fold<int>(0, (a, b) => a + b);

void main() {
  group('RONDA 3 · propinaTotal', () {
    test('10% de \$240.00 son \$24.00', () {
      expect(propinaTotal(24000, 10), 2400);
    });

    test('redondea al centavo más cercano', () {
      expect(propinaTotal(1005, 15), 151); // 150.75 -> 151
    });

    test('0% no deja propina', () {
      expect(propinaTotal(24000, 0), 0);
    });
  });

  group('RONDA 3 · repartirProporcional', () {
    test('reparte en proporción a lo que consumió cada quien', () {
      final r = repartirProporcional(300, {'ana': 700, 'beto': 300});
      expect(r, {'ana': 210, 'beto': 90});
    });

    test('si no alcanza exacto, el resto mayor se lleva el centavo', () {
      final r = repartirProporcional(100, {'a': 1, 'b': 1, 'c': 1});
      expect(r, {'a': 34, 'b': 33, 'c': 33});
    });

    test('si todos pesan 0, se reparte en partes iguales', () {
      expect(repartirProporcional(100, {'a': 0, 'b': 0}), {'a': 50, 'b': 50});
    });

    test('la suma SIEMPRE es el total, aunque los números sean raros', () {
      final r = repartirProporcional(1001, {'a': 333, 'b': 333, 'c': 334});
      expect(suma(r), 1001);
    });
  });
}
