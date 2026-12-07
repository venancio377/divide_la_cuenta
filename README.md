# Divide la Cuenta

App para dividir la cuenta del restaurante entre amigos: cada quien paga lo que consumió más su parte proporcional de la propina, sin que se pierda ni un centavo.

**Autor:** Jonathan Venancio Aguilar Hernandez  
**Materia:** Desarrollo Móvil Integral · UTNG  
**Basado en:** Manual paso a paso con TDD del Prof. Anastacio Rodríguez García

## Descripción

Agregas a las personas, los platillos con su precio y quién los comió (uno solo o varios si se compartió), eliges el porcentaje de propina y la app te dice cuánto paga cada quien y el total de la cuenta. Todo el dinero se maneja en centavos enteros para que no haya errores de redondeo: el centavo que sobra se asigna siempre al primero de la lista, y lo que paga cada persona siempre suma exactamente el total.

## Estructura del proyecto

```text
divide_la_cuenta/
├── lib/
│   ├── main.dart                         # PUNTO DE ENTRADA
│   ├── dominio/                          # LÓGICA DE NEGOCIO (sin pantalla)
│   │   ├── division.dart                 # Ronda 1: reparto en partes iguales
│   │   ├── modelos.dart                  # Ronda 2: Platillo
│   │   ├── consumos.dart                 # Ronda 2: cuánto consumió cada quien
│   │   ├── propina.dart                  # Ronda 3: propina y reparto proporcional
│   │   ├── calculadora.dart              # Rondas 4 y 5: cuenta completa y validaciones
│   │   └── excepciones.dart              # Ronda 5: CuentaInvalida
│   └── presentacion/
│       ├── formato.dart                  # Ronda 6: centavos a dinero
│       ├── cuenta_viewmodel.dart         # Ronda 6: VIEWMODEL
│       └── pantalla_cuenta.dart          # Ronda 6: PANTALLA (UI)
├── test/                                 # una prueba por ronda
├── capturas/
└── pubspec.yaml
```

Cada archivo trae un letrero en comentarios (`LÓGICA DE NEGOCIO · RONDA n`, `MODELO`, `VIEWMODEL`, `PANTALLA (UI)`, `PUNTO DE ENTRADA`) para encontrar rápido qué hace cada parte. En esta app no hay un API externo: lo que hace ese papel es la carpeta `lib/dominio`, que tiene toda la lógica sin pantalla.

## Cómo correrlo

Tienes que tener Flutter instalado. Dentro de la carpeta del proyecto:

```bash
flutter create --platforms=android .
flutter pub get
flutter test
flutter run
```

## Capturas de la app funcionando

Capturas tomadas en el celular con la app corriendo:

<img src="capturas/app/app_1.jpg" alt="Platillos agregados con el total y la propina" width="240">
<img src="capturas/app/app_2.jpg" alt="Pantalla inicial vacía" width="240">

## Pruebas con TDD, ronda por ronda

En cada ronda primero escribí la prueba y la corrí sin el código (rojo, porque todavía no existe). Después metí el código de la ronda y la volví a correr (verde).

### Ronda 1. Dividir en partes iguales

**Código:** `lib/dominio/division.dart` (`dividirIgual`).

**Pruebas:** repartir 1000 entre 2 y entre 3, que el sobrante se lo lleve el primero y que la suma siempre sea el total.

```bash
flutter test test/division_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 1 en rojo](capturas/fases/fase_01_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 1 en verde](capturas/fases/fase_01_verde.png)

### Ronda 2. Lo que consumió cada quien

**Código:** `lib/dominio/modelos.dart` y `lib/dominio/consumos.dart`.

**Pruebas:** platillos individuales, compartidos entre varios y personas sin consumo.

```bash
flutter test test/consumos_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 2 en rojo](capturas/fases/fase_02_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 2 en verde](capturas/fases/fase_02_verde.png)

### Ronda 3. Propina y reparto proporcional

**Código:** `lib/dominio/propina.dart`.

**Pruebas:** calcular la propina con redondeo al centavo y repartirla según lo que consumió cada quien.

```bash
flutter test test/propina_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 3 en rojo](capturas/fases/fase_03_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 3 en verde](capturas/fases/fase_03_verde.png)

### Ronda 4. La cuenta completa

**Código:** `lib/dominio/calculadora.dart` (`calcularCuenta`).

**Pruebas:** el ejemplo completo de Ana, Beto y Caro, y que lo que paga cada quien siempre sume el gran total.

```bash
flutter test test/calculadora_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 4 en rojo](capturas/fases/fase_04_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 4 en verde](capturas/fases/fase_04_verde.png)

### Ronda 5. Validaciones y errores

**Código:** `lib/dominio/excepciones.dart` y las validaciones de `calculadora.dart`.

**Pruebas:** sin participantes, nombres repetidos, propina fuera de rango, precio en cero, platillo sin dueño y dueño que no está en la cuenta.

```bash
flutter test test/validaciones_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 5 en rojo](capturas/fases/fase_05_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 5 en verde](capturas/fases/fase_05_verde.png)

### Ronda 6. Pantalla y ViewModel

**Código:** `lib/presentacion/formato.dart`, `cuenta_viewmodel.dart` y `pantalla_cuenta.dart`.

**Pruebas:** que la pantalla muestre lo que paga cada quien, que recalcule al cambiar la propina y que un platillo inválido no se agregue.

```bash
flutter test test/pantalla_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Ronda 6 en rojo](capturas/fases/fase_06_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Ronda 6 en verde](capturas/fases/fase_06_verde.png)

### Suite completa en verde

```bash
flutter test
```

![Suite completa](capturas/flutter_test_final.png)

![Suite completa en verde](capturas/fases/fase_final_verde.png)

## Nota

Hice la lógica primero y la pantalla al final, así todo lo importante (el dinero) quedó probado antes de dibujar nada. Los datos viven en memoria mientras la app está abierta.
