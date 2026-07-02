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
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCls0CLn04Z_Io1Nwyw4MwZ-YxOQGsMHxw',
    appId: '1:341751003429:web:493f21806474b0110942cc',
    messagingSenderId: '341751003429',
    projectId: 'face-214008',
    authDomain: 'face-214008.firebaseapp.com',
    databaseURL: 'https://face-214008.firebaseio.com',
    storageBucket: 'face-214008.firebasestorage.app',
    measurementId: 'G-T05HE4JLQD',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBpwKXxW_f7IcuBZTHQThu8GCEed8Z9jGY',
    appId: '1:341751003429:android:798969f2e3fd6f470942cc',
    messagingSenderId: '341751003429',
    projectId: 'face-214008',
    databaseURL: 'https://face-214008.firebaseio.com',
    storageBucket: 'face-214008.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCEcb0LtEID2HVKqdI8AMBblsvda-rSwhw',
    appId: '1:341751003429:ios:8abc18ec3438332b0942cc',
    messagingSenderId: '341751003429',
    projectId: 'face-214008',
    databaseURL: 'https://face-214008.firebaseio.com',
    storageBucket: 'face-214008.firebasestorage.app',
    iosBundleId: 'com.app.alive',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCEcb0LtEID2HVKqdI8AMBblsvda-rSwhw',
    appId: '1:341751003429:ios:8abc18ec3438332b0942cc',
    messagingSenderId: '341751003429',
    projectId: 'face-214008',
    databaseURL: 'https://face-214008.firebaseio.com',
    storageBucket: 'face-214008.firebasestorage.app',
    iosBundleId: 'com.example.alive',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCls0CLn04Z_Io1Nwyw4MwZ-YxOQGsMHxw',
    appId: '1:341751003429:web:c254681d851baf590942cc',
    messagingSenderId: '341751003429',
    projectId: 'face-214008',
    authDomain: 'face-214008.firebaseapp.com',
    databaseURL: 'https://face-214008.firebaseio.com',
    storageBucket: 'face-214008.firebasestorage.app',
    measurementId: 'G-8ZH363ZDLY',
  );
}
