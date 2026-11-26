import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static final AuthService instance = AuthService._init();

  AuthService._init();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool get isAuthenticated => _auth.currentUser != null;
  String? get currentUserId => _auth.currentUser?.uid;
  String get currentUserName =>
      _auth.currentUser?.displayName ??
      _auth.currentUser?.email?.split('@').first ??
      'Usuário';

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await credential.user?.updateDisplayName(name.trim());
    } on FirebaseAuthException catch (error) {
      switch (error.code) {
        case 'email-already-in-use':
          throw Exception('Este e-mail já está cadastrado.');
        case 'weak-password':
          throw Exception('A senha é muito fraca.');
        case 'invalid-email':
          throw Exception('Informe um e-mail válido.');
        default:
          throw Exception(error.message ?? 'Erro ao cadastrar.');
      }
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (error) {
      switch (error.code) {
        case 'user-not-found':
        case 'wrong-password':
        case 'invalid-credential':
          throw Exception('E-mail ou senha inválidos.');
        case 'invalid-email':
          throw Exception('Informe um e-mail válido.');
        default:
          throw Exception(error.message ?? 'Erro ao fazer login.');
      }
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
