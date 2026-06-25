import 'package:flutter/material.dart';

import 'pages/home.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clínica Odontológica',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(primarySwatch: Colors.teal, useMaterial3: true),

      home: const HomePage(),
    );
  }
}
