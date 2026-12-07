// RONDA 6 · Pruebas de la pantalla (widget test) y del ViewModel
import 'package:divide_la_cuenta/presentacion/cuenta_viewmodel.dart';
import 'package:divide_la_cuenta/presentacion/formato.dart';
import 'package:divide_la_cuenta/presentacion/pantalla_cuenta.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Ayuda: abre la pantalla en una "ventana" grande para que todo se dibuje.
Future<void> abrir(WidgetTester t, CuentaViewModel vm) async {
  t.view.physicalSize = const Size(900, 3000);
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  await t.pumpWidget(MaterialApp(home: PantallaCuenta(vm: vm)));
}

CuentaViewModel vmConEjemplo() {
  final vm = CuentaViewModel();
  for (final n in ['Ana', 'Beto', 'Caro']) {
    vm.agregarParticipante(n);
  }
  vm.agregarPlatillo('Tacos', 9000, ['Ana']);
  vm.agregarPlatillo('Pizza', 12000, ['Ana', 'Beto', 'Caro']);
  vm.agregarPlatillo('Refresco', 3000, ['Caro']);
  return vm;
}

void main() {
  test('pesos() muestra centavos como dinero', () {
    expect(pesos(14300), '\$143.00');
    expect(pesos(5), '\$0.05');
    expect(pesos(26400), '\$264.00');
  });

  testWidgets('sin datos pide agregar participantes y platillos', (t) async {
    await abrir(t, CuentaViewModel());
    expect(find.text('Agrega participantes y platillos'), findsOneWidget);
    expect(find.text('Divide la Cuenta'), findsOneWidget);
  });

  testWidgets('muestra cuánto paga cada quien y el total', (t) async {
    await abrir(t, vmConEjemplo());
    expect(find.text('\$143.00'), findsOneWidget); // Ana
    expect(find.text('\$44.00'), findsOneWidget); // Beto
    expect(find.text('\$77.00'), findsOneWidget); // Caro
    expect(find.text('Subtotal: \$240.00'), findsOneWidget);
    expect(find.text('Propina (10%): \$24.00'), findsOneWidget);
    expect(find.text('Total de la cuenta: \$264.00'), findsOneWidget);
  });

  testWidgets('al cambiar la propina se recalcula todo', (t) async {
    final vm = vmConEjemplo();
    await abrir(t, vm);
    vm.cambiarPropina(20);
    await t.pump();
    expect(find.text('Propina (20%): \$48.00'), findsOneWidget);
    expect(find.text('Total de la cuenta: \$288.00'), findsOneWidget);
  });

  testWidgets('un platillo inválido NO se agrega y se muestra el error', (t) async {
    final vm = vmConEjemplo();
    await abrir(t, vm);
    vm.agregarPlatillo('Agua', 0, ['Ana']);
    await t.pump();
    expect(vm.platillos.length, 3); // sigue igual
    expect(find.text('El precio de "Agua" debe ser mayor a cero'), findsOneWidget);
  });

  testWidgets('muestra el nombre del autor', (t) async {
    await abrir(t, CuentaViewModel());
    expect(find.textContaining('Jonathan Venancio Aguilar Hernandez'), findsOneWidget);
  });
}
