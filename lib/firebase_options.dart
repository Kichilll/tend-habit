import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show kIsWeb;

/// Firebase configuration supporting separate Dev and Live environments.
///
/// Defaults to `dev` (`tend-habit-dev-max`). Pass
/// `--dart-define=FIREBASE_ENV=live` to target the live project (`tend-habit-prod-max`).
class DefaultFirebaseOptions {
  static const String _env = String.fromEnvironment(
    'FIREBASE_ENV',
    defaultValue: 'dev',
  );

  static bool get isLive => _env == 'live';

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return isLive ? webLive : webDev;
    }
    throw UnsupportedError(
      'DefaultFirebaseOptions are currently configured for Web only. '
      'Run `flutterfire configure` to add Android/iOS/Desktop targets.',
    );
  }

  static const FirebaseOptions webDev = FirebaseOptions(
    apiKey: 'AIzaSyAvZT5s4PzVWd-_BSB7BuqVSHtRbbRwUSs',
    appId: '1:798544213605:web:69cc92812b0abe60e9788c',
    messagingSenderId: '798544213605',
    projectId: 'tend-habit-dev-max',
    authDomain: 'tend-habit-dev-max.firebaseapp.com',
    storageBucket: 'tend-habit-dev-max.firebasestorage.app',
  );

  static const FirebaseOptions webLive = FirebaseOptions(
    apiKey: 'AIzaSyDFiuBOd98TcAX3jyMm8u9Hzx3AfuByjvU',
    appId: '1:79525272432:web:59ec0edb57d6aaa9940db5',
    messagingSenderId: '79525272432',
    projectId: 'tend-habit-prod-max',
    authDomain: 'tend-habit-prod-max.firebaseapp.com',
    storageBucket: 'tend-habit-prod-max.firebasestorage.app',
  );
}
