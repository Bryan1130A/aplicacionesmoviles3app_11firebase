import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SaveScreen extends StatefulWidget {
  const SaveScreen({super.key});

  @override
  State<SaveScreen> createState() => _SaveScreenState();
}

class _SaveScreenState extends State<SaveScreen> {
  final TextEditingController placa = TextEditingController();
  final TextEditingController marca = TextEditingController();
  final TextEditingController precio = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    placa.dispose();
    marca.dispose();
    precio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Guardar Auto")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: placa,
                decoration: const InputDecoration(
                  labelText: "Placa",
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: marca,
                decoration: const InputDecoration(
                  labelText: "Marca",
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: precio,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Precio",
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text("Guardar"),
                  onPressed: () async {
                    try {
                      await save(
                        placa.text,
                        marca.text,
                        double.parse(precio.text),
                      );

                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Auto guardado correctamente"),
                          ),
                        );

                        Navigator.pushReplacementNamed(context, "/read");
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Error: $e"),
                          ),
                        );
                      }
                    }
                  },
                ),
              ),
            ],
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