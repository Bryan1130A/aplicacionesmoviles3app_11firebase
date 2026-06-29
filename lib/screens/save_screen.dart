import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class SaveScreen extends StatefulWidget {
  const SaveScreen({super.key});

  @override
  State<SaveScreen> createState() => _SaveScreenState();
}

class _SaveScreenState extends State<SaveScreen> {
  TextEditingController placa = TextEditingController();
  TextEditingController marca = TextEditingController();
  TextEditingController precio = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Save')),
      body: Container(
        // color: Colors.amber,
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Center(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: .min,
              spacing: 20,
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    label: Text(
                      'Ingresa la placa del auto',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                  controller: placa,
                  keyboardType: TextInputType.text,
                ),
                TextFormField(
                  decoration: InputDecoration(
                    label: Text(
                      'Ingresa la marca del auto',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                  controller: marca,
                  keyboardType: TextInputType.text,
                ),
                TextFormField(
                  decoration: InputDecoration(
                    label: Text(
                      'Ingresa el precio del auto',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                  controller: precio,
                  keyboardType: TextInputType.number,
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
                        save(placa.text, marca.text, double.parse(precio.text)),
                    icon: Icon(Icons.save_alt),
                    label: Text('Guardar auto'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> save(String placa, String marca, double precio) async {
  DatabaseReference ref = FirebaseDatabase.instance.ref('autos/$placa');

  await ref.set({'marca': marca, 'precio': precio});
}
