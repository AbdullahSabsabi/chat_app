import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, kIsWeb;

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
        return ios; // macOS same as iOS
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBO1EnZCbs8zFs5MPIdpwS0Vabd9872zow',
    appId: '1:1098968314071:web:6ad4771f2c8860be654092',
    messagingSenderId: '1098968314071',
    projectId: 'chat-app-ae2cf',
    authDomain: 'chat-app-ae2cf.firebaseapp.com',
    storageBucket: 'chat-app-ae2cf.firebasestorage.app',
    measurementId: 'G-GEB7DXLH3Z',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCZ4TgVEBcOoUaCH-VSwoVC_XkQALIUuzM',
    appId: '1:1098968314071:android:da54c6b8f1fd07f3654092',
    messagingSenderId: '1098968314071',
    projectId: 'chat-app-ae2cf',
    storageBucket: 'chat-app-ae2cf.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBq5uuD_9Y0yHZC2tSQeeiTKM39MUGjeaU',
    appId: '1:1098968314071:ios:6a04c9a13fd10b80654092',
    messagingSenderId: '1098968314071',
    projectId: 'chat-app-ae2cf',
    storageBucket: 'chat-app-ae2cf.firebasestorage.app',
    iosBundleId: 'com.example.chatapp',
  );
}
