import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ReadScreen extends StatelessWidget {
  const ReadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: lista(),
      ),
    );
  }
}

Widget lista() {
  return FutureBuilder<List<Map<String, dynamic>>>(
    future: readSupabase(),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      if (!snapshot.hasData || snapshot.data!.isEmpty) {
        return const Center(
          child: Text("No hay datos"),
        );
      }

      final data = snapshot.data!;

      return ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          final auto = data[index];

          return Card(
            child: ListTile(
              title: Text(auto['placa'].toString()),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Marca: ${auto['marca']}"),
                  Text("Precio: ${auto['precio']}"),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(
                  Icons.delete_forever,
                  color: Colors.red,
                ),
                onPressed: () async {
                  await deleteSupabase(auto['placa']);
                },
              ),
            ),
          );
        },
      );
    },
  );
}

Future<List<Map<String, dynamic>>> readSupabase() async {
  final response = await Supabase.instance.client
      .from('autos')
      .select();

  return List<Map<String, dynamic>>.from(response);
}

Future<void> deleteSupabase(String placa) async {
  await Supabase.instance.client
      .from('autos')
      .delete()
      .eq('placa', placa);
}