import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future register({required String email, required String password}) async {
    final credential = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await firestore.collection("users").doc(credential.user!.uid).set({
      "uid": credential.user!.uid,
      "email": email,
      "role": "cashier",
      "createdAt": Timestamp.now(),
    });
  }

  Future login({required String email, required String password}) async {
    await auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future logout() async {
    await auth.signOut();
  }
}
