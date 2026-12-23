import 'package:material_ui/material_ui.dart';
import 'package:actauto1_05_ejer01/screens/pantalla1.dart';
import 'package:actauto1_05_ejer01/screens/pantalla2.dart';



void main() {
  runApp(const Ejercicio1());
}

class Ejercicio1 extends StatelessWidget {
  const Ejercicio1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,

      initialRoute: '/',

      routes: {
        '/': (context) => Pantalla1(),
        '/resultado': (context) => Pantalla2(),
      },

    );
  }
}