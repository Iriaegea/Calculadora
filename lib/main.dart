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

