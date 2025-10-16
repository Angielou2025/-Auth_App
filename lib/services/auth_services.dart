import 'package:firebase_auth/firebase_auth.dart';

class AuthService {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get  currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<String?> signIn({
    required String email,
    required String password,
}) async{
    try {
       await _auth.signInWithEmailAndPassword(
          email: email.trim(),
          password: password,
       );
       return null;
    } on FirebaseAuthException catch (e) {
      return _handleAuthException(e);
    }
  }

 Future<String?> register({
    required String email,
    required String password,
}) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await result.user?.sendEmailVerification();
      return null;
    } on FirebaseAuthException catch (e){
      return _handleAuthException(e);
    }
 }

 Future<void> signOut()async {
    await _auth.signOut();
 }
 
 Future<String?> resetPassword({required String email}) async{
    try{
      await _auth.sendPasswordResetEmail(email: email.trim());
      return null;
    } on FirebaseAuthException catch (e){
      return _handleAuthException(e);
    }
 }

  String _handleAuthException(FirebaseAuthException e){
   switch(e.code){
     case 'User-not-found':
       return 'No user found this email';
     case 'Wrong password':
       return'Wrong password Provided';
     case 'email-already-in-use':
       return 'An Account already exists with this email';
     case 'Invalid-email':
       return 'The email address is invalid';
     case 'weak password':
       return 'The password is to weak';
     case 'operation-is-not-allowed':
       return 'Operation is not allowed , Pls contact Chat-GPT';
     case 'user-disable':
       return 'This User account has been disabled';
     default:
       return'An error occurred,Pls try again';
   }
  }
}