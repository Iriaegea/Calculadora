import 'package:calculadora/tipoTecla.dart';
import 'package:material_ui/material_ui.dart';
import 'Tecla.dart';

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
            SizedBox(
              height: 300,
              width: 300,
              child: Teclado()),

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
        Enum tipo;
        String? contenido = contenidoTeclas[indice];

        if(int.tryParse(contenido) != null){
          tipo = TipoTecla.numero;
        }else if(contenido != "C" && contenido != "="){
          tipo = TipoTecla.operacion;
        } else {
          tipo = TipoTecla.finalizar;
        }
        Tecla tecla = Tecla(contenido: contenido, tipo: tipo );
       
        return MiBoton(tecla: tecla, accion: () => print("hola"));
        
       
      }
      
      );
  }
}


class MiBoton extends StatelessWidget {
  final Tecla tecla;
  final void Function() accion;
  const new({super.key, required this.tecla, required this.accion});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(5),
      child: ElevatedButton(onPressed: accion, child: Text(tecla.contenido)));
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

