# MyShadow · Plan de pasos

Diario de sueños con interpretación junguiana, construido pantalla a pantalla
desde el diseño de Figma (`Hy1U8RQP7rgiB4GQI8aJTb`).

**Orden de trabajo:** primero datos falsos y pantallas; después red, asincronía
y persistencia. Sin gestor de estado todavía (Provider / Riverpod): los datos
van por parámetros a propósito, para notar cuándo empieza a doler.

---

## Hecho

| Paso | Qué | Commit |
|---|---|---|
| 1 | Estilos del tema: carpetas, colores y tipografías | `84ddbe5` |
| 2 | Navegación con barra inferior flotante | `3cd1f1d` |
| 3 | Pantalla de Inicio: luna, saludo, campo de sueño y botones | `cdd7f4d` |
| 4 | Modelo `Dream` y datos de ejemplo | `fa786d6` |
| 5 | Pantalla de Diario: cabecera, buscador y filtros por etiqueta | `2b93a36` |
| 6 | Hoja de detalle del sueño | `32224c8` |
| 7 | Inicio y Diario comparten la lista de sueños | `e09acbc` |
| 8 | Pantalla de Explora: cita, arquetipo de la semana, carrusel, etapas | `8c04fc8` |
| 9 | Pantalla de Perfil: clima emocional, símbolos, funciones | `a3e2cdd` |
| 10 | Splash, inicio de sesión y registro con `AuthLayout` | `95712a3` |
| 11 | Tema claro y oscuro con `AppPalette` y `ThemeScope` | `208c667` |
| 11c | Guardar el tema elegido con `shared_preferences` | `d807255` |
| — | Ilustraciones de arquetipos desde Figma | `8473057` |
| — | Botón de tema unificado, desenfoque en la barra, campo de sueño | `2aa6160` |
| — | Modal de detalle de arquetipo | `03bb987` |

Los pasos 6 y 9 no llevan número en el commit; se lo he puesto aquí para que
la lista quede seguida.

---

## Siguiente

Hasta aquí la app era una maqueta bonita. A partir del 12 empieza a ser una
app: red, asincronía, errores y datos que sobreviven al cierre.

### Paso 12 · Firebase y guardar los sueños de verdad

El salto grande. Conviene partirlo en dos sesiones.

**12a · Montar Firebase**

- Crear el proyecto en la consola de Firebase (plan Spark, gratis: cubre de
  sobra Firestore y Auth).
- `firebase_core` y `cloud_firestore` en `pubspec.yaml`.
- `flutterfire configure` genera `firebase_options.dart`. Necesita la CLI de
  Firebase y un identificador de paquete para iOS y Android.
- `await Firebase.initializeApp(...)` en `main()`, junto al
  `Preferences.instance.init()` que ya está.

Ese archivo de configuración **no es un secreto** y va al repositorio: la
seguridad de Firebase no viene de esconderlo, viene de las reglas.

**12b · Leer y escribir sueños**

- `Dream.toMap()` y `Dream.fromMap()`. Las fechas se guardan como
  `Timestamp`, no como `DateTime`.
- Colección `/users/{uid}/dreams/`. De momento el `uid` es una constante de
  mentira; en el paso 13 se sustituye por el de verdad y no hay que mover
  ni un dato.
- `AppShell` deja de tener `List<Dream> _dreams` en memoria y pasa a escuchar
  un `Stream` de Firestore con `StreamBuilder`.
- Estados de carga y de error. Una lista vacía porque no hay sueños y una
  lista vacía porque falló la red no son lo mismo.

**Decidido: sin Provider todavía.** Cuatro pantallas reciben los sueños por
parámetro desde `AppShell`, y con un `Stream` por encima la cosa se sostiene.
Meter un gestor de estado a la vez que Firebase son demasiados conceptos
nuevos en el paso más grande. Provider irá en un paso aparte, cuando moleste.

### Paso 13 · Registro e inicio de sesión de verdad

- `firebase_auth` con correo y contraseña.
- Las pantallas ya existen con sus validadores: aquí se enchufan.
- Un widget portero que escucha `authStateChanges()` y decide si toca
  Login o `AppShell`. Sustituye al salto fijo de la splash.
- Reglas de seguridad en Firestore: cada quien lee y escribe solo lo suyo.
- Errores en castellano: correo ya registrado, contraseña débil, usuario no
  encontrado. Firebase los devuelve en inglés y por código.
- Cerrar sesión desde Perfil.

### Paso 14 · Etiquetas al escribir

- El campo ya existe en el modelo (`Dream.tags`) y el Diario ya filtra por
  ellas: falta poder ponérselas a un sueño nuevo.
- Chips seleccionables bajo el campo de Inicio.
- En Firestore las etiquetas son un array, y se consultan con
  `arrayContains`.
- **Decidido: etiquetas libres**, las escribe quien sueña. No hay lista
  cerrada. Hay que normalizar al añadir (espacios, mayúscula inicial, y no
  repetir sin distinguir mayúsculas) para que «mar» y «Mar» no sean dos.
- El `_allTags` del Diario sale de los propios sueños, así que una etiqueta
  nueva aparece sola en el filtro. Ahí no hay nada que tocar.

### Paso 15 · Borrar sueños

- Deslizar para borrar con `Dismissible`, o un menú al mantener pulsado.
- Diálogo de confirmación: borrar es irreversible.
- `SnackBar` con deshacer, que es más amable que preguntar dos veces.
- Borrar en Firestore y ver cómo el `Stream` actualiza la lista solo.

### Paso 16 · Dictado por micrófono

- Paquete `speech_to_text`. El botón del micro ya está puesto en Inicio.
- Permisos nativos, que es la parte pesada:
  - iOS: `NSMicrophoneUsageDescription` y
    `NSSpeechRecognitionUsageDescription` en `Info.plist`.
  - Android: `RECORD_AUDIO` en `AndroidManifest.xml`.
- Pedir el permiso en caliente y aguantar bien el «no».
- El texto va llegando por trozos: hay que ir escribiéndolo en el campo
  mientras se habla.
- Esto hay que probarlo en un móvil de verdad; el simulador no sirve.

---

## Para después

- **Interpretación real por IA**, en lugar de `fakeInterpretation()`. Llamada
  a la API, clave fuera del repositorio, y qué enseñar mientras tarda.
- **Completar el contenido de Explora**: los siete arquetipos sin texto, el
  carrusel tocable, las secciones Símbolos y Prácticas, y las pantallas
  `A07 · Detalle de etapa` y `A08 · Detalle de símbolo`.

---

## Ajustes finos pendientes

Cosas pequeñas que han ido saliendo. Ninguna bloquea nada.

- Márgenes laterales a 26 (`kScreenMargin`) en Inicio y Diario, que siguen a 24.
- La barra de navegación lleva en Figma un borde indigo en el tema oscuro.
  Haría falta un rol nuevo en la paleta: `cardBorder` es transparente ahí y lo
  usan otras cinco tarjetas.
- `profile_content.dart`, líneas 16 y 39: usan lavanda donde Figma pide violeta.
- El desenfoque de la barra está a `sigma: 18`, elegido a ojo. Figma tiene el
  valor bueno.
- Revisar las etiquetas de `mock_dreams.dart` contra las del diseño.

---

## Decisiones tomadas

- **Datos falsos primero.** Nada de HTTP hasta que las pantallas existan.
- **Sin gestor de estado.** Los sueños bajan por parámetros desde `AppShell`.
  Ya los reciben Diario, Perfil y Explora: cuando moleste de verdad, Provider.
- **`google_fonts` fijado a `^8.2.1`.**
- **`SharedPreferencesWithCache`**, no la API antigua. Un `init()` al arrancar
  y después lecturas síncronas.
- **Un widget, no dos.** `ThemeToggleButton` y `SheetCloseButton` salieron de
  duplicados; si algo aparece en dos pantallas, se extrae.
