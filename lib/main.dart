import 'package:app_11/screens/details_screen.dart';
import 'package:app_11/screens/login_screen.dart';
import 'package:app_11/screens/read_screen.dart';
import 'package:app_11/screens/register_screen.dart';
import 'package:app_11/screens/save_screen.dart';
import 'package:app_11/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://qicamojkeeiipwbvmcdg.supabase.co',
    anonKey: 'sb_publishable_kfrxZWx9T9qtu2kb2tZxxQ_U36wkA4r',
  );

  runApp(const AppSupabase());
}

class AppSupabase extends StatelessWidget {
  const AppSupabase({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      initialRoute: '/save',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/save': (context) => const SaveScreen(),
        '/read': (context) => const ReadScreen(),
        '/details': (context) => const DetailsScreen(),
      },
    );
  }
}