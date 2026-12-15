import 'package:firebase_auth/firebase_auth.dart';

/// Todo lo que la app necesita saber de quién ha iniciado sesión.
class AuthService {
  AuthService._internal();

  static final AuthService _instance = AuthService._internal();

  static AuthService get instance => _instance;

  FirebaseAuth get _auth => FirebaseAuth.instance;

  /// Quién está dentro ahora mismo, o null si no hay nadie.
  String? get uid => _auth.currentUser?.uid;

  /// El nombre que puso al registrarse.
  String? get displayName => _auth.currentUser?.displayName;

  /// Avisa cada vez que alguien entra o sale. Es la única fuente de
  /// verdad sobre la sesión: nadie debe fiarse de otra cosa.
  Stream<User?> authChanges() => _auth.authStateChanges();

  /// Avisa cuando cambia el nombre. Hace falta porque al registrarse el
  /// nombre llega un instante después que la sesión, con Inicio ya abierto.
  Stream<String?> nameChanges() =>
      _auth.userChanges().map((user) => user?.displayName);

  Future<void> signIn({required String email, required String password}) {
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    // El nombre no forma parte de la cuenta: se añade después, al perfil.
    await credential.user?.updateDisplayName(name.trim());
  }

  Future<void> signOut() => _auth.signOut();
}

/// Los errores de Firebase llegan en inglés y por código. Aquí se
/// convierten en algo que una persona pueda leer.
String authErrorMessage(FirebaseAuthException error) {
  switch (error.code) {
    case 'invalid-email':
      return 'Ese correo no parece válido. Revísalo.';
    case 'email-already-in-use':
      return 'Ya hay una cuenta con ese correo.';
    case 'weak-password':
      return 'La contraseña es demasiado corta. Prueba con una más larga.';
    case 'user-not-found':
    case 'wrong-password':
    case 'invalid-credential':
      return 'El correo o la contraseña no son correctos.';
    case 'user-disabled':
      return 'Esta cuenta está desactivada.';
    case 'too-many-requests':
      return 'Demasiados intentos seguidos. Espera un momento.';
    case 'network-request-failed':
      return 'Sin conexión. Revisa tu red e inténtalo otra vez.';
    case 'operation-not-allowed':
      return 'El acceso por correo no está activado en el servidor.';
    default:
      return 'No hemos podido completar la operación. Inténtalo de nuevo.';
  }
}