import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'show defaultTargetPlatform, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
/// 
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// 
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    // if (kIsWeb) {
    //   return web;
    // }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      // case TargetPlatform.iOS:
      //   return ios;
      // case TargetPlatform.macOS:
      //   return macos;
      // case TargetPlatform.windows:
      //   return windows;
      // case TargetPlatform.linux:
      //   return linux;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // Các cấu hình bên dưới (web, android, ios, macos, windows, linux)
  // sẽ được Firebase tự sinh ra khi bạn chạy lệnh:
  // flutterfire configure
  // static const FirebaseOptions web = FirebaseOptions(
  //   apiKey: "YOUR_API_KEY",
  //   appId: "YOUR_APP_ID",
  //   messagingSenderId: "YOUR_SENDER_ID",
  //   projectId: "YOUR_PROJECT_ID",
  //   authDomain: "YOUR_PROJECT.firebaseapp.com",
  //   storageBucket: "YOUR_PROJECT.appspot.com",
  //   measurementId: "YOUR_MEASUREMENT_ID",
  // );

  // static const FirebaseOptions android = FirebaseOptions(
  //   apiKey: "YOUR_API_KEY",
  //   appId: "YOUR_APP_ID",
  //   messagingSenderId: "YOUR_SENDER_ID",
  //   projectId: "YOUR_PROJECT_ID",
  //   storageBucket: "YOUR_PROJECT.appspot.com",
  // );


static const FirebaseOptions android = FirebaseOptions(
  apiKey: "AIzaSyA2iehQqX8D_UTjanDKV91LIvtox1WKfNg",
  appId: "1:863675588977:android:1de2d93f9889d594a216d0",
  messagingSenderId: "863675588977",
  projectId: "groceryapp-bc5f7",
  storageBucket: "groceryapp-bc5f7.firebasestorage.app",
  databaseURL: "https://groceryapp-bc5f7-default-rtdb.firebaseio.com",
);


  // static const FirebaseOptions ios = FirebaseOptions(
  //   apiKey: "YOUR_API_KEY",
  //   appId: "YOUR_APP_ID",
  //   messagingSenderId: "YOUR_SENDER_ID",
  //   projectId: "YOUR_PROJECT_ID",
  //   storageBucket: "YOUR_PROJECT.appspot.com",
  //   iosClientId: "YOUR_IOS_CLIENT_ID",
  //   iosBundleId: "YOUR_IOS_BUNDLE_ID",
  // );

  // static const FirebaseOptions macos = ios;

  // static const FirebaseOptions windows = FirebaseOptions(
  //   apiKey: "YOUR_API_KEY",
  //   appId: "YOUR_APP_ID",
  //   messagingSenderId: "YOUR_SENDER_ID",
  //   projectId: "YOUR_PROJECT_ID",
  //   storageBucket: "YOUR_PROJECT.appspot.com",
  // );

  // static const FirebaseOptions linux = FirebaseOptions(
  //   apiKey: "YOUR_API_KEY",
  //   appId: "YOUR_APP_ID",
  //   messagingSenderId: "YOUR_SENDER_ID",
  //   projectId: "YOUR_PROJECT_ID",
  //   storageBucket: "YOUR_PROJECT.appspot.com",
  // );
}
