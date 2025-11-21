import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: 'AIzaSyAK4ZH-3fMpimS24PXmP2AeHSIOAy0J9lc',          // current_key
      appId: '1:200082964774:android:c03b46f87aaeb69b6481e7',   // mobilesdk_app_id
      messagingSenderId: '200082964774',          // project_number
      projectId: 'mon-sirh-mobile',                  // project_id
      storageBucket: 'mon-sirh-mobile.firebasestorage.app',  // storage_bucket
    );
  }
}
