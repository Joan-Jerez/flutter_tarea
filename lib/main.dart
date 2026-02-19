import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Timer timer;
  DateTime now = DateTime.now();

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  String format(DateTime d) =>
      "${d.day}/${d.month}/${d.year}  ${d.hour}:${d.minute}:${d.second}";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tarea Flutter")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset("assets/foto.jpg", width: 150),
            const SizedBox(height: 20),
            const Text("Nombre: Joan", style: TextStyle(fontSize: 20)),
            const Text("Apellido: Jerez", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            Text(format(now), style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
