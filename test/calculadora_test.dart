// RONDA 4 · La cuenta completa: consumo + propina = lo que paga cada quien
import 'package:divide_la_cuenta/dominio/calculadora.dart';
import 'package:divide_la_cuenta/dominio/modelos.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const gente = ['Ana', 'Beto', 'Caro'];

  group('RONDA 4 · calcularCuenta', () {
    test('ejemplo completo con individuales, compartido y 10% de propina', () {
      final r = calcularCuenta(
        participantes: gente,
        propinaPorcentaje: 10,
        platillos: const [
          Platillo(nombre: 'Tacos', centavos: 9000, consumidores: ['Ana']),
          Platillo(nombre: 'Pizza', centavos: 12000, consumidores: gente),
          Platillo(nombre: 'Refresco', centavos: 3000, consumidores: ['Caro']),
        ],
      );

      expect(r.consumo, {'Ana': 13000, 'Beto': 4000, 'Caro': 7000});
      expect(r.subtotal, 24000);
      expect(r.propinaTotal, 2400);
      expect(r.propina, {'Ana': 1300, 'Beto': 400, 'Caro': 700});
      expect(r.total, {'Ana': 14300, 'Beto': 4400, 'Caro': 7700});
      expect(r.granTotal, 26400);
    });

    test('lo que paga cada quien SIEMPRE suma el gran total (redondeo)', () {
      const casos = [
        [1001, 15],
        [999, 10],
        [12345, 18],
        [1, 20],
        [77777, 12],
      ];
      for (final caso in casos) {
        final r = calcularCuenta(
          participantes: gente,
          propinaPorcentaje: caso[1],
          platillos: [
            Platillo(nombre: 'Algo', centavos: caso[0], consumidores: gente),
            Platillo(nombre: 'Otro', centavos: caso[0] + 3, consumidores: const ['Beto']),
          ],
        );
        final pagado = r.total.values.fold<int>(0, (a, b) => a + b);
        expect(pagado, r.granTotal, reason: 'caso $caso');
      }
    });

    test('sin propina, cada quien paga solo lo que consumió', () {
      final r = calcularCuenta(
        participantes: const ['Ana', 'Beto'],
        propinaPorcentaje: 0,
        platillos: const [
          Platillo(nombre: 'Cena', centavos: 5000, consumidores: ['Ana', 'Beto']),
        ],
      );
      expect(r.total, {'Ana': 2500, 'Beto': 2500});
    });
  });
}
