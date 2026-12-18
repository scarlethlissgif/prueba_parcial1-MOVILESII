import 'package:flutter/material.dart';

class Ejercicio1Screen extends StatelessWidget {
  const Ejercicio1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return formulario(context);
  }
}

Widget formulario(context){
  TextEditingController _bruto = TextEditingController();
  TextEditingController _pais = TextEditingController();

  return Center(
    child: Container(
      width: 240,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _bruto,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text("Salario bruto"),
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: _pais,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              label: Text("País"),
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: ()=>calcular(_bruto.text, _pais.text, context),
            child: Text("Calcular"),
          ),
          SizedBox(height: 10),
          FilledButton.tonal(
            onPressed: ()=>limpiar(_bruto, _pais),
            child: Text("Limpiar"),
          ),
        ],
      ),
    ),
  );
}

void limpiar(TextEditingController a, TextEditingController b){
  a.clear();
  b.clear();
}

double? seguroPorPais(String pais){
  String p = pais.toLowerCase().trim();
  if(p == "españa" || p == "espana") return 0.06;
  if(p == "méxico" || p == "mexico") return 0.03;
  if(p == "argentina") return 0.11;
  if(p == "colombia") return 0.08;
  return null;
}

void calcular(bruto, pais, context){
  if(bruto.isEmpty || pais.isEmpty){
    error(context, "Los campos no pueden estar vacíos");
    return;
  }

  double? b = double.tryParse(bruto);
  if(b == null){
    error(context, "Error: el salario debe ser numérico");
    return;
  }
  if(b <= 0){
    error(context, "Error: el salario debe ser mayor a 0");
    return;
  }

  double? seg = seguroPorPais(pais);
  if(seg == null){
    error(context, "Error: país no válido");
    return;
  }

  double seguro = b * seg;
  double base = b - seguro;

  double impuesto = 0;
  if(base <= 1000){
    impuesto = 0;
  }else if(base <= 3000){
    impuesto = (base - 1000) * 0.10;
  }else{
    impuesto = 200 + (base - 3000) * 0.20;
  }

  double descontado = seguro + impuesto;
  double neto = b - descontado;

  showDialog(context: context, builder:(context)=>
    AlertDialog(
      title: Text("Salario neto"),
      content: Text(
        "Seguro social: \$${seguro.toStringAsFixed(2)}\n"
        "Base imponible: \$${base.toStringAsFixed(2)}\n"
        "Impuesto: \$${impuesto.toStringAsFixed(2)}\n"
        "Total descontado: \$${descontado.toStringAsFixed(2)}\n"
        "Salario neto: \$${neto.toStringAsFixed(2)}",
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