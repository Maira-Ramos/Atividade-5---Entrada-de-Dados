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

  TextEditingController gasolinaController = TextEditingController();
  TextEditingController etanolController = TextEditingController();

  String resultado = "";

  void calcular() {

    double gasolina = double.parse(gasolinaController.text);
    double etanol = double.parse(etanolController.text);

    double relacao = etanol / gasolina;

    setState(() {

      if(relacao <= 0.7){
        resultado = "Melhor abastecer com ETANOL";
      }else{
        resultado = "Melhor abastecer com GASOLINA";
      }

    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Álcool ou Gasolina?",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 4, 159, 236),
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              Image.asset(
                "assets/posto.jpeg",
                height: 150,
              ),

              const SizedBox(height: 20),

              const Text(
                "Saiba qual a melhor opção para abastecer",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: gasolinaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Preço da Gasolina",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: etanolController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Preço do Etanol",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: calcular,
                child: const Text("Calcular"),
              ),

              const SizedBox(height: 20),

              Text(
                resultado,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  color: Color.fromARGB(255, 15, 8, 230),
                  fontWeight: FontWeight.bold,
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}