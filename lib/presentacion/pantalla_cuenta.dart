// =====================================================================
// PANTALLA (UI) · RONDA 6 · Lo que ve el usuario
// =====================================================================
// Solo dibuja y manda eventos al ViewModel. No hace cuentas.
import 'package:flutter/material.dart';

import 'cuenta_viewmodel.dart';
import 'formato.dart';

class PantallaCuenta extends StatefulWidget {
  const PantallaCuenta({super.key, required this.vm});
  final CuentaViewModel vm;

  @override
  State<PantallaCuenta> createState() => _PantallaCuentaState();
}

class _PantallaCuentaState extends State<PantallaCuenta> {
  final _nombre = TextEditingController();
  final _platillo = TextEditingController();
  final _precio = TextEditingController();
  final Set<String> _seleccionados = {}; // quiénes se comieron el platillo

  @override
  void dispose() {
    _nombre.dispose();
    _platillo.dispose();
    _precio.dispose();
    super.dispose();
  }

  void _agregarPlatillo() {
    // El usuario escribe pesos ("90.50"); el ViewModel recibe centavos (9050).
    final valor = double.tryParse(_precio.text.replaceAll(',', '.')) ?? 0;
    widget.vm.agregarPlatillo(
      _platillo.text,
      (valor * 100).round(),
      _seleccionados.toList(),
    );
    if (widget.vm.error == null) {
      _platillo.clear();
      _precio.clear();
      _seleccionados.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.vm,
      builder: (context, _) {
        final vm = widget.vm;
        final r = vm.resultado;
        return Scaffold(
          appBar: AppBar(title: const Text('Divide la Cuenta')),
          body: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              // ---------- 1. PARTICIPANTES ----------
              const Text('1. ¿Quiénes fueron?',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Row(children: [
                Expanded(
                  child: TextField(
                    key: const Key('campo_nombre'),
                    controller: _nombre,
                    decoration: const InputDecoration(labelText: 'Nombre'),
                  ),
                ),
                IconButton(
                  key: const Key('boton_agregar_persona'),
                  icon: const Icon(Icons.person_add),
                  onPressed: () {
                    vm.agregarParticipante(_nombre.text);
                    _nombre.clear();
                  },
                ),
              ]),
              Wrap(
                spacing: 6,
                children: [for (final p in vm.participantes) Chip(label: Text(p))],
              ),
              const Divider(),

              // ---------- 2. PLATILLOS ----------
              const Text('2. ¿Qué pidieron?',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              TextField(
                key: const Key('campo_platillo'),
                controller: _platillo,
                decoration: const InputDecoration(labelText: 'Platillo'),
              ),
              TextField(
                key: const Key('campo_precio'),
                controller: _precio,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Precio en pesos'),
              ),
              const Text('¿Quién se lo comió? (si son varios, es compartido)'),
              Wrap(
                spacing: 6,
                children: [
                  for (final p in vm.participantes)
                    FilterChip(
                      label: Text(p),
                      selected: _seleccionados.contains(p),
                      onSelected: (v) => setState(() {
                        v ? _seleccionados.add(p) : _seleccionados.remove(p);
                      }),
                    ),
                ],
              ),
              FilledButton(
                key: const Key('boton_agregar_platillo'),
                onPressed: _agregarPlatillo,
                child: const Text('Agregar platillo'),
              ),
              for (final pl in vm.platillos)
                ListTile(
                  dense: true,
                  title: Text(pl.nombre),
                  subtitle: Text(pl.consumidores.join(', ')),
                  trailing: Text(pesos(pl.centavos)),
                ),
              const Divider(),

              // ---------- 3. PROPINA ----------
              Row(children: [
                const Text('3. Propina: '),
                DropdownButton<int>(
                  value: vm.propinaPorcentaje,
                  items: const [0, 10, 15, 20]
                      .map((x) => DropdownMenuItem(value: x, child: Text('$x%')))
                      .toList(),
                  onChanged: (v) => vm.cambiarPropina(v ?? 10),
                ),
              ]),

              // ---------- ERROR ----------
              if (vm.error != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(vm.error!,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center),
                ),

              // ---------- RESULTADO ----------
              if (r == null)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Agrega participantes y platillos',
                      textAlign: TextAlign.center),
                )
              else ...[
                Text('Subtotal: ${pesos(r.subtotal)}'),
                Text('Propina (${vm.propinaPorcentaje}%): ${pesos(r.propinaTotal)}'),
                Text('Total de la cuenta: ${pesos(r.granTotal)}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                for (final nombre in vm.participantes)
                  Card(
                    child: ListTile(
                      title: Text(nombre),
                      subtitle: Text(
                        'Consumo ${pesos(r.consumo[nombre]!)} + propina ${pesos(r.propina[nombre]!)}',
                      ),
                      trailing: Text(pesos(r.total[nombre]!),
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18)),
                    ),
                  ),
              ],
              const SizedBox(height: 16),
              const Text('Autor: Jonathan Venancio Aguilar Hernandez',
                  textAlign: TextAlign.center),
            ],
          ),
        );
      },
    );
  }
}
