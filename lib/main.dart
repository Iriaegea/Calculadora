import 'package:material_ui/material_ui.dart';


void main(List<String> args) {
  runApp(MiAplicacion());
}


class MiAplicacion extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Calculadora de Iria", home: Calculadora(), debugShowCheckedModeBanner: false,);
  }
}




class Calculadora extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 100,),
            Container(
              color: Colors.black,
              width: 400,
              height: 100,
              child: Row(
                children: [
                  Expanded(child: Visor()),
                ],
              ),
            ),
            SizedBox( height: 30,),
            Teclado(

            ),

          ],
        ),
      ),
    );
  }
}

class Visor extends StatefulWidget {
  
  const new({super.key});

  @override
  State<Visor> createState() => _VisorState();
}

class _VisorState extends State<Visor> {
  final int _valor=0;

  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8),
      child: Text("$_valor", style: TextStyle(color: Colors.white, fontSize: 40), textAlign: TextAlign.right,));
  }
}

class Teclado extends StatelessWidget {
  
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final contenidoTeclas = ['7', '8', '9', 'x', '4', '5', '6', '%', '1', '2', '3', '+', 'C', '0', '=', '-'];
    return GridView.builder(
      itemCount: contenidoTeclas.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4
      ), 
      itemBuilder: (context, indice) {
        String tecla = contenidoTeclas[indice]; 
       
        return MiBoton(tecla: tecla, accion: );
        
       
      }
      
      );
  }
}


class MiBoton extends StatelessWidget {
  final String tecla;
  final void Function() accion;
  const new({super.key, required this.tecla, required this.accion});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: accion, child: Text(tecla,));
  }
}



/*
La función que recibe cada pulsación puede ser la misma para todas las teclas. Teclado le pasa a esa función el texto pulsado, y la calculadora decide qué significa:
MiBoton(
  tecla: tecla,
  accion: () => alPulsar(tecla),
)
Conecta alPulsar en Calculadora:
Teclado(alPulsar: gestionarTecla)
Y crea gestionarTecla en el estado de Calculadora. Ahí decides qué hacer:
void gestionarTecla(String tecla) {
  setState(() {
    if (tecla == 'AC') {
      modelo.limpiar();
    } else if (tecla == '=') {
      modelo.calcular();
    } else if (['+', '-', '×', '÷'].contains(tecla)) {
      modelo.seleccionarOperacion(tecla);
    } else {
      modelo.agregarDigito(tecla);
    }
  });
}
modelo representa la clase donde guardarás los datos y la lógica de la cuenta. La guía pide separar esa lógica de los widgets; Calculadora recibe la pulsación, llama al método adecuado del modelo y usa setState para actualizar el visor. /Users/iriaegea/Downloads/Calculadora.pdf
 */

