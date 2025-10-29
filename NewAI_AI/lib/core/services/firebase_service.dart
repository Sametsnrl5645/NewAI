import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseService {
  static Future<void> initialize() async {
    await Firebase.initializeApp();
    
    // Firebase emulator setup (development)
    if (!kReleaseMode) {
      await _setupEmulators();
    }
  }
  
  static Future<void> _setupEmulators() async {
    try {
      FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
      await FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
      await FirebaseStorage.instance.useStorageEmulator('localhost', 9199);
    } catch (e) {
      print('Emulator setup failed: $e');
    }
  }
  
  // Firestore instance
  static FirebaseFirestore get firestore => FirebaseFirestore.instance;
  
  // Auth instance
  static FirebaseAuth get auth => FirebaseAuth.instance;
  
  // Storage instance
  static FirebaseStorage get storage => FirebaseStorage.instance;
}