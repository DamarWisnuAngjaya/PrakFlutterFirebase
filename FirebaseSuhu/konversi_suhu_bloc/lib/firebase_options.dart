import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError('Platform not supported');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDDQjKtl-0rq9wA0IvpvjrBuA-7k7m1YsQ',
    authDomain: 'laprakflutter.firebaseapp.com',
    projectId: 'laprakflutter',
    storageBucket: 'laprakflutter.firebasestorage.app',
    messagingSenderId: '494276278566',
    appId: '1:494276278566:web:e568e82a7a9a2bceb2e9e7',
    measurementId: 'G-GSSPJVL8K5',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBEeyMb9XOYa3jHzhty-kOkL0Irse2H_YE',
    appId: '1:494276278566:android:205252e75b08e2e1b2e9e7b2e9e7',
    messagingSenderId: '494276278566',
    projectId: 'laprakflutter',
    storageBucket: 'laprakflutter.firebasestorage.app',
  );
}