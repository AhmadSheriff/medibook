import 'package:firebase_auth/firebase_auth.dart';

import '../contract/services.dart';

class FirebaseAuthService implements AuthService {
  FirebaseAuthService({FirebaseAuth? auth});

  @override
  String? get currentEmail => throw UnimplementedError('TODO: implement currentEmail');

  @override
  Future<void> signIn(String email, String password) {
    throw UnimplementedError('TODO: implement signIn');
  }

  @override
  Future<void> register(String email, String password) {
    throw UnimplementedError('TODO: implement register');
  }

  @override
  Future<void> signOut() {
    throw UnimplementedError('TODO: implement signOut');
  }
}
