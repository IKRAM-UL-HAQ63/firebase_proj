import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

// Future<String?> signup(String email, String password) async {
//   try {
//     UserCredential userCredential = await FirebaseAuth.instance
//         .createUserWithEmailAndPassword(email: email, password: password);
//     print('/////// Success ////////');
//   } on FirebaseAuthException catch (e) {
//     if (e.code == 'weak-password') {
//       print('The password provided is too weak.');
//     } else if (e.code == 'email-already-in-use') {
//       print('The account already exists for that email.');
//     }
//   } catch (e) {
//     print(e);
//   }
// }
Future<void> signup(String email, String password) async {
  try {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    debugPrint('✅ User created successfully');
  } on FirebaseAuthException catch (e) {
    debugPrint('❌ FirebaseAuthException: ${e.code} - ${e.message}');
  } catch (e) {
    debugPrint('❌ General Error: $e');
  }
}

Future<String?> signin(String email, password) async {
  try {
    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    debugPrint('/////// Success ////////');
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      debugPrint('No user found for that email.');
    } else if (e.code == 'wrong-password') {
      debugPrint('Wrong password provided for that user.');
    }
  }
}