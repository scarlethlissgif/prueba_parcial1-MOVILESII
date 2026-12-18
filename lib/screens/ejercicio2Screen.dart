import 'package:flutter/material.dart';

class Ejercicio2Screen extends StatelessWidget {
  const Ejercicio2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return formulario(context);
  }
}

Widget formulario(context){
  TextEditingController _dist = TextEditingController();
  TextEditingController _efic = TextEditingController();
  TextEditingController _precio = TextEditingController();
  TextEditingController _numPeajes = TextEditingController();
  TextEditingController _costoPeaje = TextEditingController();
  TextEditingController _pasajeros = TextEditingController();
  TextEditingController _idaVuelta = TextEditingController();

  return Center(
    child: SingleChildScrollView(
      child: Container(
        width: 240,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _dist, keyboardType: TextInputType.number,
              decoration: InputDecoration(border: OutlineInputBorder(), label: Text("Distancia ida (km)"))),
            SizedBox(height: 8),
            TextField(controller: _efic, keyboardType: TextInputType.number,
              decoration: InputDecoration(border: OutlineInputBorder(), label: Text("Eficiencia (km/litro)"))),
            SizedBox(height: 8),
            TextField(controller: _precio, keyboardType: TextInputType.number,
              decoration: InputDecoration(border: OutlineInputBorder(), label: Text("Precio por litro"))),
            SizedBox(height: 8),
            TextField(controller: _numPeajes, keyboardType: TextInputType.number,
              decoration: InputDecoration(border: OutlineInputBorder(), label: Text("Número de peajes"))),
            SizedBox(height: 8),
            TextField(controller: _costoPeaje, keyboardType: TextInputType.number,
              decoration: InputDecoration(border: OutlineInputBorder(), label: Text("Costo por peaje"))),
            SizedBox(height: 8),
            TextField(controller: _pasajeros, keyboardType: TextInputType.number,
              decoration: InputDecoration(border: OutlineInputBorder(), label: Text("Pasajeros"))),
            SizedBox(height: 8),
            TextField(controller: _idaVuelta,
              decoration: InputDecoration(border: OutlineInputBorder(), label: Text("¿Ida y vuelta? (si/no)"))),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: ()=>calcular(_dist.text, _efic.text, _precio.text, _numPeajes.text,
                _costoPeaje.text, _pasajeros.text, _idaVuelta.text, context),
              child: Text("Calcular"),
            ),
            SizedBox(height: 10),
            FilledButton.tonal(
              onPressed: ()=>limpiar([_dist,_efic,_precio,_numPeajes,_costoPeaje,_pasajeros,_idaVuelta]),
              child: Text("Limpiar"),
            ),
          ],
        ),
      ),
    ),
  );
}

void limpiar(List<TextEditingController> c){
  for(var x in c){ x.clear(); }
}

void calcular(dist, efic, precio, numPeajes, costoPeaje, pasajeros, idaVuelta, context){
  if(dist.isEmpty || efic.isEmpty || precio.isEmpty || numPeajes.isEmpty ||
    costoPeaje.isEmpty || pasajeros.isEmpty || idaVuelta.isEmpty){
    error(context, "Los campos no pueden estar vacíos");
    return;
  }

  double? d = double.tryParse(dist);
  double? e = double.tryParse(efic);
  double? p = double.tryParse(precio);
  int? np = int.tryParse(numPeajes);
  double? cp = double.tryParse(costoPeaje);
  int? pas = int.tryParse(pasajeros);

  if(d == null || e == null || p == null || np == null || cp == null || pas == null){
    error(context, "Error: los valores numéricos no son válidos");
    return;
  }

  if(e <= 0){
    error(context, "Error: la eficiencia debe ser mayor a 0");
    return;
  }
  if(pas < 1){
    error(context, "Error: debe haber al menos 1 pasajero");
    return;
  }

  String iv = idaVuelta.toLowerCase().trim();
  if(iv != "si" && iv != "no"){
    error(context, "Error: responda si o no");
    return;
  }

  double factor = (iv == "si") ? 2 : 1;
  double distTotal = d * factor;
  double litros = distTotal / e;
  double costoComb = litros * p;
  double costoPeajes = np * cp * factor;
  double costoTotal = costoComb + costoPeajes;
  double cuota = costoTotal / pas;

  String extra = (cuota > 50) ? "\n\n⚠️ Viaje costoso" : "";

  showDialog(context: context, builder:(context)=>
    AlertDialog(
      title: Text("Costo del viaje"),
      content: Text(
        "Litros: ${litros.toStringAsFixed(2)}\n"
        "Costo combustible: \$${costoComb.toStringAsFixed(2)}\n"
        "Costo peajes: \$${costoPeajes.toStringAsFixed(2)}\n"
        "Costo total: \$${costoTotal.toStringAsFixed(2)}\n"
        "Cuota por persona: \$${cuota.toStringAsFixed(2)}$extra",
      ),
      actions: [
        TextButton(onPressed: ()=>Navigator.pop(context), child: Text("Cerrar")),
      ],
    ),
  ); // AlertDialog
}

void error(context, msg){
  showDialog(context: context, builder:(context)=>
    AlertDialog(
      title: Text("Error"),
      content: Text(msg),
      actions: [
        TextButton(onPressed: ()=>Navigator.pop(context), child: Text("Cerrar")),
      ],
    ),
  ); // AlertDialog
}