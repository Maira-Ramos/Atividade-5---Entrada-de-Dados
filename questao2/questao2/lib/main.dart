import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  bool valorCheckbox = false;
  bool valorSwitch = false;

  int valorRadio = 1;

  double valorSlider = 5;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tipos de Entrada"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Checkbox",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            Checkbox(
              value: valorCheckbox,
              onChanged: (bool? valor) {
                setState(() {
                  valorCheckbox = valor!;
                });
              },
            ),

            const SizedBox(height: 20),

            const Text(
              "Switch",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            Switch(
              value: valorSwitch,
              onChanged: (bool valor) {
                setState(() {
                  valorSwitch = valor;
                });
              },
            ),

            const SizedBox(height: 20),

            const Text(
              "Radio",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            Radio(
              value: 1,
              groupValue: valorRadio,
              onChanged: (int? valor) {
                setState(() {
                  valorRadio = valor!;
                });
              },
            ),

            Radio(
              value: 2,
              groupValue: valorRadio,
              onChanged: (int? valor) {
                setState(() {
                  valorRadio = valor!;
                });
              },
            ),

            const SizedBox(height: 20),

            const Text(
              "Slider",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            Slider(
              value: valorSlider,
              min: 0,
              max: 10,
              divisions: 10,
              label: valorSlider.round().toString(),
              onChanged: (double valor) {
                setState(() {
                  valorSlider = valor;
                });
              },
            ),

            Text("Valor do Slider: ${valorSlider.toStringAsFixed(1)}")

          ],
        ),
      ),
    );
  }
}