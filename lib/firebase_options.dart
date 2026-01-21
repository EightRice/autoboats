import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return web; // Use web config for now
      case TargetPlatform.iOS:
        return web; // Use web config for now
      case TargetPlatform.macOS:
        return web; // Use web config for now
      case TargetPlatform.windows:
        return web; // Use web config for now
      case TargetPlatform.linux:
        return web; // Use web config for now
      case TargetPlatform.fuchsia:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyA8vEKiQfF2PJaNYkAwYcVLTCBRB7xHEeQ',
    appId: '1:389965456018:web:60f72ce4935d93d7f9bc4b',
    messagingSenderId: '389965456018',
    projectId: 'autoboats-24866',
    authDomain: 'autoboats-24866.firebaseapp.com',
    storageBucket: 'autoboats-24866.firebasestorage.app',
    measurementId: 'G-FKC9KBH4CK',
  );
}
