import 'package:flutter/material.dart';
import 'package:flutter_crud_fire/services/firebase_service.dart';

class addNamePageState extends StatefulWidget {
  const addNamePageState({super.key});

  @override
  State<addNamePageState> createState() => _addNamePageStateState();
}

class _addNamePageStateState extends State<addNamePageState> {
  TextEditingController nameController = TextEditingController(text: "");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agregar nuevo usuario')),
      body: Padding(
        padding: const EdgeInsets.only(left: 18, right: 10),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                hintText: 'Ingrese el nuevo nombre',
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () async {
                  await addPeople(nameController.text).then((_) {
                    Navigator.pop(context);
                  });
                },
                child: const Text("Guardar"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
