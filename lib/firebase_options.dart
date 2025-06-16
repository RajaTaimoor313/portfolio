import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    throw UnsupportedError(
      'DefaultFirebaseOptions are not supported for this platform.',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAEOxTabHDcrcybRJJr1fXV4Z-T23tUycM',
    authDomain: 'raja-taimoor.firebaseapp.com',
    projectId: 'raja-taimoor',
    storageBucket: 'raja-taimoor.firebasestorage.app',
    messagingSenderId: '847580910094',
    appId: '1:847580910094:web:8dfaabc8feeea07231225f',
    measurementId: 'G-PGF54WKZHY',
  );
}
