import 'package:flutter/material.dart';

class Mydrawer extends StatelessWidget {
  final int indice;
  final Function(int) onElegir;   // callback para cambiar la ventana

  const Mydrawer({super.key, required this.indice, required this.onElegir});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [

          // drawer header
          DrawerHeader(child: Column(
              children: [
                Text("Hola"),
                Flexible(child: Image.asset("assets/img/welcome.jpg",  
                fit: BoxFit.cover,
    )),
              ],
            )),

          // Inicio (resaltado si indice == 0)
          ListTile(
            leading: Icon(Icons.home),
            title: Text("Inicio"),
            selected: indice == 0,
            selectedTileColor: Colors.blue[100],
            onTap: ()=> onElegir(0),
          ),

          ListTile(
            leading: Icon(Icons.calculate),
            title: Text("Ventana 1"),
            selected: indice == 1,
            selectedTileColor: Colors.blue[100],
            onTap: ()=> onElegir(1),
          ),

          ListTile(
            leading: Icon(Icons.list),
            title: Text("Ventana 2"),
            selected: indice == 2,
            selectedTileColor: Colors.blue[100],
            onTap: ()=> onElegir(2),
          ),

          ListTile(
            leading: Icon(Icons.store),
            title: Text("Ventana 3"),
            selected: indice == 3,
            selectedTileColor: Colors.blue[100],
            onTap: ()=> onElegir(3),
          ),

        ], // children
      ), // ListView
    ); // Drawer
  }
}