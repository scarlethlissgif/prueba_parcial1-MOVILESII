import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Ejercicio3Screen extends StatefulWidget {
  const Ejercicio3Screen({super.key});

  @override
  State<Ejercicio3Screen> createState() => _Ejercicio3State();
}

class _Ejercicio3State extends State<Ejercicio3Screen> {
  String filtro = "Todos";
  final String url = "https://jritsqmet.github.io/web-api/menu2.json";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            filtroBoton("Todos"),
            filtroBoton("Costa"),
            filtroBoton("Sierra"),
            filtroBoton("Amazonia"),
          ],
        ),
        Expanded(
          child: FutureBuilder(
            future: leerMenu(url),
            builder: (context, snapshot){
              if(snapshot.hasError){
                return Center(child: Text("Error: ${snapshot.error}"));
              }
              if(!snapshot.hasData){
                return Center(child: CircularProgressIndicator());
              }

              List<Platillo> lista = snapshot.data!;
              if(filtro != "Todos"){
                lista = lista.where((p) => p.region == filtro).toList();
              }

              return ListView.builder(
                itemCount: lista.length,
                itemBuilder: (context, index){
                  final platillo = lista[index];
                  return Card(
                    margin: EdgeInsets.all(8),
                    child: ListTile(
                      leading: Image.network(platillo.imagen, width: 60, height: 60, fit: BoxFit.cover),
                      title: Text(platillo.nombre),
                      subtitle: Text("${platillo.region} - \$${platillo.precioReal.toStringAsFixed(2)}"),
                      onTap: ()=> Navigator.push(context,
                        MaterialPageRoute(builder: (context)=> Detalle(platillo))),
                    ), // ListTile
                  ); // Card
                },
              ); // ListView.builder
            },
          ), // FutureBuilder
        ),
      ],
    );
  }

  Widget filtroBoton(String nombre){
    return ChoiceChip(
      label: Text(nombre),
      selected: filtro == nombre,
      onSelected: (v) => setState(() { filtro = nombre; }),
    );
  }
}

Future<List<Platillo>> leerMenu(String url) async {
  final resp = await http.get(Uri.parse(url));
  if(resp.statusCode == 200){
    final data = jsonDecode(resp.body);
    List lista = data["platillos"];
    return lista.map((e) => Platillo.fromJson(e)).toList();
  }else{
    throw Exception("No se pudo cargar el JSON");
  }
}

class Platillo {
  final String id;
  final String nombre;
  final double precioReal;
  final String region;
  final List<String> ingredientes;
  final String imagen;
  final double valoracion;
  final String origen;
  final List<String> curiosidades;

  Platillo({
    required this.id,
    required this.nombre,
    required this.precioReal,
    required this.region,
    required this.ingredientes,
    required this.imagen,
    required this.valoracion,
    required this.origen,
    required this.curiosidades,
  });

  factory Platillo.fromJson(Map<String, dynamic> j){
    return Platillo(
      id: j["id"],
      nombre: j["nombre"],
      precioReal: (j["precio"]["real"] as num).toDouble(),
      region: j["region"],
      ingredientes: List<String>.from(j["ingredientes"]),
      imagen: j["imagen"],
      valoracion: (j["valoracion"] as num).toDouble(),
      origen: j["historia"]["origen"],
      curiosidades: List<String>.from(j["historia"]["curiosidades"]),
    );
  }
}

class Detalle extends StatelessWidget {
  final Platillo p;
  const Detalle(this.p, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(p.nombre)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(p.imagen, width: double.infinity, height: 220, fit: BoxFit.cover),
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Valoración: ${p.valoracion}", style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text("Ingredientes:", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(p.ingredientes.join(", ")),
                  SizedBox(height: 10),
                  Text("Origen:", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(p.origen),
                  SizedBox(height: 10),
                  Text("Curiosidades:", style: TextStyle(fontWeight: FontWeight.bold)),
                  ...p.curiosidades.map((c) => Text("• $c")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}