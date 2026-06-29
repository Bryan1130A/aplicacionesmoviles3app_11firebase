import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class ReadScreen extends StatelessWidget {
  const ReadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: lista()));
  }
}

Widget lista() {
  return FutureBuilder(
    future: readFire(),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data!;

        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final auto = data[index];
            return Card(
              child: ListTile(
                title: Text(auto['placa']),
                subtitle: Column(
                  children: [
                    Text('Marca ${auto['marca']}'),
                    Text('Precio ${auto['precio']}'),
                  ],
                ),
                trailing: TextButton(
                  onPressed: () => deleteFire(auto['placa']),
                  child: Icon(
                    Icons.delete_forever,
                    color: Colors.redAccent,
                    size: 30,
                  ),
                ),
              ),
            );
          },
        );
      } else {
        return Text('No hay datos');
      }
    },
  );
}

Future<List<dynamic>> readFire() async {
  final ref = FirebaseDatabase.instance.ref();
  final snapshot = await ref.child('autos/').get();

  if (snapshot.exists) {
    return snapshot.children.map((child) {
      final data = Map.from(child.value as Map);

      return {
        'placa': child.key,
        'marca': data['marca'],
        'precio': data['precio'],
      };
    }).toList();
  } else {
    return [];
  }
}

Future<void> deleteFire(String id) async {
  final ref = FirebaseDatabase.instance.ref();
  await ref.child('autos/$id').remove();
}
