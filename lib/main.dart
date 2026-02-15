import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

// Import generated Firebase options
import 'firebase_options.dart';

// Screens
import 'package:myapp/screens/home_screen.dart';
import 'package:myapp/screens/registration_screen.dart';
import 'package:myapp/screens/find_donors_screen.dart';
import 'package:myapp/screens/blood_requests_screen.dart';
import 'package:myapp/screens/profile_screen.dart';
import 'package:myapp/screens/login_screen.dart';
import 'package:myapp/screens/create_blood_request_screen.dart';
import 'package:myapp/screens/splash_screen.dart';

// Theme Provider
import 'package:myapp/theme/theme_provider.dart';

// Top-level function for background message handling
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

void main() async {
  // Ensure that Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Set the background messaging handler
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

final _router = GoRouter(
  initialLocation: '/splash',
  routes: [
     GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'register',
          builder: (context, state) => const RegistrationScreen(),
        ),
        GoRoute(
          path: 'find-donors',
          builder: (context, state) => const FindDonorsScreen(),
        ),
        GoRoute(
          path: 'requests',
          builder: (context, state) => const BloodRequestsScreen(),
        ),
        GoRoute(
          path: 'profile',
          builder: (context, state) => const ProfileScreen(),
        ),
        GoRoute(
          path: 'create-request',
          builder: (context, state) => const CreateBloodRequestScreen(),
        ),
      ],
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'রক্তদান - কালীপুর তারুণ্যের শক্তি ফাউন্ডেশন',
      theme: Provider.of<ThemeProvider>(context).themeData,
      routerConfig: _router,
      debugShowCheckedModeBanner: false, // Hiding the debug banner
    );
  }
}
