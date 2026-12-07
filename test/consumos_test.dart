// RONDA 2 · Pruebas de consumoPorPersona (platillos individuales y compartidos)
import 'package:divide_la_cuenta/dominio/consumos.dart';
import 'package:divide_la_cuenta/dominio/modelos.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const gente = ['Ana', 'Beto', 'Caro'];

  group('RONDA 2 · consumoPorPersona', () {
    test('un platillo individual se le suma completo a su dueño', () {
      final c = consumoPorPersona(gente, const [
        Platillo(nombre: 'Tacos', centavos: 9000, consumidores: ['Ana']),
      ]);
      expect(c, {'Ana': 9000, 'Beto': 0, 'Caro': 0});
    });

    test('un platillo compartido se divide SOLO entre quienes lo comieron', () {
      final c = consumoPorPersona(gente, const [
        Platillo(nombre: 'Pizza', centavos: 10000, consumidores: ['Ana', 'Beto']),
      ]);
      expect(c, {'Ana': 5000, 'Beto': 5000, 'Caro': 0});
    });

    test('compartido entre 3: el centavo sobrante es del primero', () {
      final c = consumoPorPersona(gente, const [
        Platillo(nombre: 'Postre', centavos: 1000, consumidores: gente),
      ]);
      expect(c, {'Ana': 334, 'Beto': 333, 'Caro': 333});
    });

    test('esCompartido es verdadero cuando hay más de un consumidor', () {
      const solo = Platillo(nombre: 'A', centavos: 1, consumidores: ['Ana']);
      const varios = Platillo(nombre: 'B', centavos: 1, consumidores: ['Ana', 'Beto']);
      expect(solo.esCompartido, isFalse);
      expect(varios.esCompartido, isTrue);
    });
  });
}
