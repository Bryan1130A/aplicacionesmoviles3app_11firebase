import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: .min,
            spacing: 20,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  label: Text('Ingresa tu correo electronico'),
                ),
                controller: email,
                keyboardType: TextInputType.emailAddress,
              ),
              TextFormField(
                decoration: InputDecoration(label: Text('Ingresa tu password')),
                controller: password,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      Color.fromRGBO(0, 100, 255, 100),
                    ),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  onPressed: () =>
                      loginAction(context, email.text, password.text),
                  icon: Icon(Icons.login),
                  label: Text('Iniciar sesion'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> loginAction(
  BuildContext context,
  String email,
  String password,
) async {
  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    Navigator.pushNamed(context, '/save');
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Error: ${e.code}'),
          content: Text('Usuario no encontrado'),
        ),
      );
    } else if (e.code == 'wrong-password') {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Error: ${e.code}'),
          content: Text('Password incorrecto'),
        ),
      );
    }
  }
}
