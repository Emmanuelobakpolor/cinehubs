import 'dart:async';

import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'app_colors.dart';
import 'screens/splash_screen.dart';
import 'services/fcm_service.dart';

final themeNotifier = ValueNotifier<ThemeMode>(ThemeMode.dark);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();

  // Render the app immediately. Firebase/FCM setup can request permission or
  // fail because of a device configuration issue; neither should prevent the
  // user from seeing the app.
  runApp(const CinehubsApp());
  unawaited(_initializeFirebaseAndMessaging());
}

Future<void> _initializeFirebaseAndMessaging() async {
  try {
    // Give native startup a bounded amount of time, rather than leaving the
    // app at its native white launch screen indefinitely.
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp().timeout(const Duration(seconds: 10));
    }

    FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);

    // When user taps a notification while app is in background (not killed),
    // mark the pending tap so HomeScreen can open the notifications screen.
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      FCMService.markNotificationTapped();
    });

    // When user taps a notification that launched the app from killed state.
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      FCMService.markNotificationTapped();
    }

    // Initialise FCM (request permission + upload token). If the user isn't
    // logged in yet, registerAfterLogin() handles the token upload.
    await FCMService.initialize();
  } catch (error, stackTrace) {
    // Notifications are optional. Keep the app usable if Firebase setup fails.
    debugPrint('Firebase/FCM initialization failed: $error');
    debugPrintStack(stackTrace: stackTrace);
  }
}

class CinehubsApp extends StatelessWidget {
  const CinehubsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, mode, _) {
        return MaterialApp(
          title: 'FaithDuke Movies',
          debugShowCheckedModeBanner: false,
          themeMode: mode,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              surface: const Color(0xFFF6F2FD),
            ),
            scaffoldBackgroundColor: const Color(0xFFF6F2FD),
            cardColor: const Color(0xFFEDE6FA),
            fontFamily: 'Roboto',
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFFF6F2FD),
              elevation: 0,
              iconTheme: IconThemeData(color: Color(0xFF1F1636)),
              titleTextStyle: TextStyle(
                color: Color(0xFF1F1636),
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
              ),
            ),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              brightness: Brightness.dark,
              surface: const Color(0xFF170F2B),
            ),
            scaffoldBackgroundColor: const Color(0xFF170F2B),
            cardColor: const Color(0xFF241640),
            fontFamily: 'Roboto',
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF170F2B),
              elevation: 0,
              iconTheme: IconThemeData(color: Colors.white),
              titleTextStyle: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
              ),
            ),
            useMaterial3: true,
          ),
          home: const SplashScreen(),
        );
      },
    );
  }
}
