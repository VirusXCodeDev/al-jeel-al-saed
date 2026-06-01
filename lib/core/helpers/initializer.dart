import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'cache_helper.dart';

class AppInitializer {
  static Future<void> initialize() async {
    // await _initializeFirebase();
    await _initializeCache();

    debugPrint('✅  App initialized successfully');
  }

  // static Future<void> _initializeFirebase() async {
  //   try {
  //     await Firebase.initializeApp(
  //       options: DefaultFirebaseOptions.currentPlatform,
  //     );
  //     debugPrint('✅  Firebase initialized');
  //   } catch (e) {
  //     debugPrint('❌  Firebase initialization error: $e');
  //   }
  // }

  static Future<void> _initializeCache() async {
    try {
      await CacheHelper.init();
      debugPrint('✅  Cache initialized');
    } catch (e) {
      debugPrint('❌  Cache initialization error: $e');
    }
  }
}
