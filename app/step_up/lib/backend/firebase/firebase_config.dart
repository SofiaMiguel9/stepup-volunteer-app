import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "AIzaSyB6tN78nu7KTz8r1B-QN3IZ_R2J-XZrfXM",
            authDomain: "stepup-625e4.firebaseapp.com",
            projectId: "stepup-625e4",
            storageBucket: "stepup-625e4.firebasestorage.app",
            messagingSenderId: "1000275718044",
            appId: "1:1000275718044:web:f5bfefe2a451a70ce32259"));
  } else {
    await Firebase.initializeApp();
  }
}
