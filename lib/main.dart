import 'package:app_11/screens/details_screen.dart';
import 'package:app_11/screens/login_screen.dart';
import 'package:app_11/screens/read_screen.dart';
import 'package:app_11/screens/register_screen.dart';
import 'package:app_11/screens/save_screen.dart';
import 'package:app_11/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const AppFire());
}

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      initialRoute: '/read',
      routes: {
        '/': (context) => WelcomeScreen(),
        '/login': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/save': (context) => SaveScreen(),
        '/read': (context) => ReadScreen(),
        '/details': (context) => DetailsScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
