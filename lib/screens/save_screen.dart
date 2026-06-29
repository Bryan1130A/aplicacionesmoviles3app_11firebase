import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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
      appBar: AppBar(title: const Text('Save')),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Center(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: placa,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    labelText: 'Ingresa la placa del auto',
                  ),
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: marca,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    labelText: 'Ingresa la marca del auto',
                  ),
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: precio,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Ingresa el precio del auto',
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text("Guardar auto"),
                    onPressed: () async {
                      await save(
                        placa.text,
                        marca.text,
                        double.parse(precio.text),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Auto guardado correctamente"),
                        ),
                      );
                    },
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

Future<void> save(
  String placa,
  String marca,
  double precio,
) async {
  await Supabase.instance.client.from('autos').insert({
    'placa': placa,
    'marca': marca,
    'precio': precio,
  });
}