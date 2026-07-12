import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Firebase configuration.
///
/// On mobile, Firebase is configured via `google-services.json` / `GoogleService-Info.plist`.
/// On web, options are compiled in below. These values are not secrets —
/// Firebase API keys are intentionally public and used for client identification.
///
/// For additional security, restrict your API key in the Google Cloud Console
/// to only allow requests from your app's domain or bundle ID.
/// See: https://cloud.google.com/docs/authentication/api-keys#api_key_restrictions
Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "AIzaSyDIRhzApiUT4yhp7f9BJ2sWz6sqk0TTcB8",
            authDomain: "insyte-gtefc8.firebaseapp.com",
            projectId: "insyte-gtefc8",
            storageBucket: "insyte-gtefc8.firebasestorage.app",
            messagingSenderId: "285112012365",
            appId: "1:285112012365:web:3406a94c45bbcb38a51604"));
  } else {
    await Firebase.initializeApp();
  }
}
