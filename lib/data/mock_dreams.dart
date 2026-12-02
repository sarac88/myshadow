import '../models/dream.dart';

/// Sueños de ejemplo.
final List<Dream> mockDreams = [
  Dream(
    id: '1',
    title: 'La ciudad sobre las nubes',
    body:
        'Caminaba entre edificios flotantes. Todo parecía familiar, pero '
        'nunca había estado allí. Las calles eran de nubes y, al dar un paso, '
        'sentía que podía volar.\n\n'
        'A lo lejos, una ventana brillaba. Quería acercarme, aunque no sabía '
        'qué iba a encontrar. Al cruzarla reconocí las voces de personas que '
        'hacía tiempo no veía.',
    createdAt: DateTime(2026, 11, 11, 7, 32),
    tags: ['Ciudad', 'Vuelo'],
    interpretation:
        'La ciudad flotante podría reflejar un deseo de libertad '
        'o de explorar nuevas posibilidades. Sentir familiaridad en un lugar '
        'desconocido puede conectar con cambios que empiezas a aceptar.',
  ),
  Dream(
    id: '2',
    title: 'El mar dentro de casa',
    body:
        'Abrí la puerta y el pasillo era un océano. El agua estaba tibia y '
        'sentía mucha calma. Caminaba por el fondo sin necesidad de respirar.',
    createdAt: DateTime(2026, 11, 10, 8, 15),
    tags: ['Mar', 'Agua', 'Casa'],
    interpretation:
        'El agua tranquila suele acompañar a momentos en los que '
        'algo emocional deja de dar miedo. La casa inundada señala que ese '
        'cambio ocurre en un terreno íntimo.',
  ),
  Dream(
    id: '3',
    title: 'Un bosque de luces',
    body:
        'Seguía un sendero iluminado entre árboles. Alguien me llamaba '
        'desde el otro lado, pero cada vez que avanzaba la voz se alejaba.',
    createdAt: DateTime(2026, 11, 8, 6, 48),
    tags: ['Bosque'],
  ),
  Dream(
    id: '4',
    title: 'Volver a mi casa de la infancia',
    body:
        'La casa era igual que en mis recuerdos, pero al fondo había una '
        'habitación nueva que no recordaba. No llegué a abrirla.',
    createdAt: DateTime(2026, 11, 6, 7, 10),
    tags: ['Casa'],
  ),
  Dream(
    id: '5',
    title: 'Una escalera sin final',
    body:
        'Subía una escalera de caracol que no terminaba nunca. Cada tramo '
        'era idéntico al anterior, pero la luz cambiaba de color.',
    createdAt: DateTime(2026, 11, 4, 7, 55),
    tags: ['Montaña'],
  ),
];

/// Interpretación falsa, hasta que conectemos la IA (Paso 12).
String fakeInterpretation() {
  return 'Las imágenes de este sueño apuntan a algo que todavía no has '
      'puesto en palabras. Fíjate en qué sentías al despertar: suele decir '
      'más que lo que ocurría en la escena.';
}
