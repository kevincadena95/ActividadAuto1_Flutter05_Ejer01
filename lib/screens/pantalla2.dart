import 'dart:math';
import 'package:material_ui/material_ui.dart';



class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {

    //Recibir los datos dee la pantalla 1
    final datos = ModalRoute.of(context)!.settings.arguments
        as Map<String, dynamic>;

    double monto = (datos['monto'] as num).toDouble();
    double tasa = (datos['tasa'] as num).toDouble();
    int plazo = datos['plazo'];

    //Calcular cuota mensual
    double cuota = calcularCuota(monto, tasa, plazo);

    //Generar tabla de amortizacion
    List<Map<String, dynamic>> tabla =
        generarAmortizacion(monto, tasa, plazo);

    //Calcular total de pagado y los intereses
    double totalPagado = 0;
    double totalIntereses = 0;

    for (int i = 0; i < tabla.length; i++) {
      totalPagado += tabla[i]['valorCuota'];
      totalIntereses += tabla[i]['interes'];
    }

    totalPagado = redondear(totalPagado);
    totalIntereses = redondear(totalIntereses);

    return DefaultTabController(
      length: 2,

      child: Scaffold(

        appBar: AppBar(
          title: Text("Resultado del crédito"),
        ),

        body: TabBarView(
          children: [

            SingleChildScrollView(
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Resumen del crédito",
                    style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(height: 20),

                  Text(
                    "Monto solicitado: ${formatoMoneda(monto)}",
                  ),
                  SizedBox(height: 10),

                  Text(
                    "Tasa anual: ${tasa.toStringAsFixed(2)}%",
                  ),
                  SizedBox(height: 10),

                  Text(
                    "Plazo: $plazo meses",
                  ),
                  Divider(),

                  Text(
                    "Cuota mensual: ${formatoMoneda(cuota)}",
                  ),
                  SizedBox(height: 10),

                  Text(
                    "Total pagado: ${formatoMoneda(totalPagado)}",
                  ),
                  SizedBox(height: 10),

                  Text(
                    "Total de intereses: ${formatoMoneda(totalIntereses)}",
                  ),
                  SizedBox(height: 10),

                  Text(
                    "Última cuota: ${formatoMoneda(tabla.last['valorCuota'])}",
                  ),
                ],
              ),
            ),

            ListView.builder(
              itemCount: tabla.length,
              itemBuilder: (context, index) {

                var cuotaActual = tabla[index];
                return ListTile(
                  title: Text(
                    "Cuota ${cuotaActual['numero']}",
                  ),
                  subtitle: Text(
                    "Interés: ${formatoMoneda(cuotaActual['interes'])}\n"
                    "Abono a capital: ${formatoMoneda(cuotaActual['abonoCapital'])}\n"
                    "Saldo: ${formatoMoneda(cuotaActual['saldo'])}\n"
                    "Pago: ${formatoMoneda(cuotaActual['valorCuota'])}",
                  ),
                );
              },
            ),
          ],
        ),

        bottomNavigationBar: Material(
          child: TabBar(
            tabs: [
              Tab(
                text: "Resumen",
              ),
              Tab(
                text: "Amortización",
              ),
            ],
          ),
        ),
      ),
    );
  }
}


double redondear(double valor) {
  return (valor * 100).roundToDouble() / 100;
}

//Calcular la cuota mensual
double calcularCuota(double monto, double tasa, int plazo) {

  double i = tasa / (12 * 100);
  double cuota = (monto * i /(1 - pow(1 + i, -plazo))).toDouble();
  return redondear(cuota);
}


//Generar la tabla de amortizacion
List<Map<String, dynamic>> generarAmortizacion(double monto, double tasa, int plazo) {

  List<Map<String, dynamic>> tabla = [];

  double i = tasa / (12 * 100);
  double cuota = calcularCuota(monto, tasa, plazo);
  double saldo = redondear(monto);

  for (int mes = 1; mes <= plazo; mes++) {
    double interes = redondear(saldo * i);
    double abonoCapital;
    double valorCuota;

    if (mes == plazo) {
      abonoCapital = saldo;
      valorCuota = redondear(interes + abonoCapital);
      saldo = 0.00;
    } else {

      valorCuota = cuota;
      abonoCapital = redondear(valorCuota - interes);

      if (abonoCapital > saldo) {
        abonoCapital = saldo;
        valorCuota = redondear(interes + abonoCapital);
      }
      saldo = redondear(saldo - abonoCapital);
    }

    tabla.add({
      'numero': mes,
      'interes': interes,
      'abonoCapital': abonoCapital,
      'saldo': saldo,
      'valorCuota': valorCuota,
    });
  }
  return tabla;
}


String formatoMoneda(double valor) {
  return "\$${valor.toStringAsFixed(2)}";

}