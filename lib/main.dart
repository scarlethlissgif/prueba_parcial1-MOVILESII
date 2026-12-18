import 'package:flutter/material.dart';
import 'package:prueba_parcial1/navigations/mydrawer.dart';
import 'package:prueba_parcial1/screens/ejercicio1Screen.dart';
import 'package:prueba_parcial1/screens/ejercicio2Screen.dart';
import 'package:prueba_parcial1/screens/ejercicio3Screen.dart';

void main(){
  runApp(AppNav());
}

class AppNav extends StatelessWidget {
  const AppNav({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //quita el sello rojo 
      home: Cuerpo(),
    );
  }
}

class Cuerpo extends StatefulWidget {
  const Cuerpo({super.key});

  @override
  State<Cuerpo> createState() => _CuerpoState();
}

class _CuerpoState extends State<Cuerpo> {

  int indice = 0;

  // lista de títulos que muestra la barra superior
  List<String> titulos = [
    "Inicio",
    "Ejercicio1Screen",
    "Ejercicio2Screen",
    "Ejercicio3Screen",
  ];

  // lista de ventanas (cada una ya trae su propio formulario)
  List<Widget> ventanas = [
    Inicio(),
    Ejercicio1Screen(),
    Ejercicio2Screen(),
    Ejercicio3Screen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // el título cambia según la opción elegida
        title: Text(titulos[indice]),
        backgroundColor: const Color.fromARGB(255, 158, 172, 248), 
        actions: [
          // botón con ícono en la barra superior
          IconButton(
            icon: Icon(Icons.info, color: const Color.fromARGB(255, 224, 8, 8)),
            tooltip: "Información",
            onPressed: () {
              showDialog(context: context, 
              builder: (context) => AlertDialog(
                  title: Text("Ejercicios de Programación"),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Programador: Juan Paz"),
                      SizedBox(height: 20),
                      Text("Carrera: Desarrollo de Software"),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: ()=> Navigator.pop(context),
                      child: Text("Cerrar"),
                    ),
                  ],
                ),
              ); // AlertDialog
            },
          ), // IconButton
        ], // actions
      ), // AppBar

      // Drawer que se resalta con el indice actual
      drawer: Mydrawer(
        indice: indice,
        onElegir: (i){
          setState(() {
            indice = i;
          });
          Navigator.pop(context); // cierra el drawer
        },
      ),

      body: ventanas[indice],
    ); // Scaffold
  }
}

// ====== Opción Inicio: imagen LOCAL + bienvenida ======
class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/img/copito.jpg",   // imagen local
            width: 200,
            height: 200,
          ),
          SizedBox(height: 20),
          Text(
            "Bienvenido a la App de Ejercicios",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}