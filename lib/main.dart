import 'package:flutter/material.dart';

//Paquete de Firebase
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_crud_fire/page/add_name_page.dart';
import 'package:flutter_crud_fire/page/edit_name_page.dart';
import 'package:flutter_crud_fire/page/home_page.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      initialRoute: '/',
      routes: {
        '/': (context) => const Home(),
        '/add': (context) => const addNamePageState(),
        '/edit': (context) => const EditNamePage(),
      },
    );
  }
}
