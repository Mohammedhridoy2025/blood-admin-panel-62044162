'''import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

// Import generated Firebase options
import 'firebase_options.dart';

// Screens
import 'package:myapp/screens/home_screen.dart';
import 'package:myapp/screens/donor_registration_screen.dart';
import 'package:myapp/screens/find_donors_screen.dart';
import 'package:myapp/screens/blood_requests_screen.dart';
import 'package:myapp/screens/profile_screen.dart';
import 'package:myapp/screens/login_screen.dart';
import 'package:myapp/screens/create_blood_request_screen.dart';

// Theme Provider
import 'package:myapp/theme/theme_provider.dart';

// Top-level function for background message handling
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("Handling a background message: ${message.messageId}");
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
  initialLocation: '/login',
  routes: [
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
          builder: (context, state) => const DonorRegistrationScreen(),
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

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    _setupFirebaseMessaging();
  }

  void _setupFirebaseMessaging() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permission
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    print('User granted permission: ${settings.authorizationStatus}');

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Got a message whilst in the foreground!');
      print('Message data: ${message.data}');

      if (message.notification != null) {
        print('Message also contained a notification: ${message.notification}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message.notification!.title ?? 'New Message'),
          ),
        );
      }
    });

    // Get the FCM token and save it to Firestore
    // This should ideally be done after user login/registration
    _getAndSaveToken();
  }

  void _getAndSaveToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    print("FCM Token: $token");
    // We will save this token to the user's document in Firestore
    // after they log in or register.
  }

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
''