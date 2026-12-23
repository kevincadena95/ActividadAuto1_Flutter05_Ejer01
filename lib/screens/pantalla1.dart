import 'package:material_ui/material_ui.dart';


class Pantalla1 extends StatelessWidget {
  const Pantalla1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Simulador de Crédito"),
      ),
      body: formulario(context),
    );
  }
}

Widget formulario(BuildContext context) {

  TextEditingController _monto = TextEditingController();
  TextEditingController _tasa = TextEditingController();
  TextEditingController _plazo = TextEditingController();

  return SingleChildScrollView(

    child: Padding(
      padding: EdgeInsets.all(15),

      child: Column(
        children: [

          Text(
            "Simulador de préstamo bancario",
            style: TextStyle(fontSize: 20),
          ),

          SizedBox(height: 20),
          Text(
            "Ingrese los datos para calcular su préstamo."
          ),
          SizedBox(height: 20),

          TextField(
            controller: _monto,
            keyboardType: TextInputType.numberWithOptions(
              decimal: true,
            ),
            decoration: InputDecoration(
              labelText: "Ingrese el monto del préstamo",
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 15),

          // Campo de la tasa de interes
          TextField(
            controller: _tasa,
            keyboardType: TextInputType.numberWithOptions(
              decimal: true,
            ),
            decoration: InputDecoration(
              labelText: "Ingrese la tasa de interés anual (%)",
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 15),

          TextField(
            controller: _plazo,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "Ingrese el plazo en meses",
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 20),

          ElevatedButton(
            onPressed: () => calcularCredito(_monto.text, _tasa.text, _plazo.text, context,
            ),
            child: Text("Calcular crédito"),
          ),
        ],
      ),
    ),
  );
}


void calcularCredito(monto, tasa, plazo, context) {

  double? montoF = double.tryParse(monto.replaceAll(',', '.'));
  double? tasaF = double.tryParse(tasa.replaceAll(',', '.'));
  int? plazoF = int.tryParse(plazo);

  if (monto.isEmpty || tasa.isEmpty || plazo.isEmpty) {
    mostrarError(context, "Todos los campos son obligatorios.");
    return;
  }

  if (montoF == null || tasaF == null || plazoF == null ||
      !montoF.isFinite || !tasaF.isFinite) {
    mostrarError(context, "Ingrese valores numéricos válidos.");
    return;
  }


  if (montoF < 100 || montoF > 50000) {
    mostrarError(context,
        "El monto debe estar entre \$100 y \$50,000.");
    return;
  }


  if (tasaF < 1 || tasaF > 30) {
    mostrarError(context,"La tasa de interés debe estar entre 1% y 30%.");
    return;
  }


  if (plazoF < 3 || plazoF > 72) {
    mostrarError(context,
        "El plazo debe estar entre 3 y 72 meses.");
    return;
  }

  Navigator.pushNamed(context,'/resultado',

    arguments: {
      'monto': montoF,
      'tasa': tasaF,
      'plazo': plazoF,
    },
  );
}

void mostrarError(context, mensaje) {

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("Error"),
      content: Text(mensaje),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Aceptar"),
        ),
      ],
    ),
  );
}