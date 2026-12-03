import 'package:material_ui/material_ui.dart';

//ImportM stless y en caso de estar tachado: control punto y migrate

class MessageFieldBox extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    //final size = MediaQuery.of(context).size;

    return TextFormField(
      decoration: InputDecoration(
        filled: true,
        suffixIcon: IconButton(
          onPressed: (){}, //borramos su contenido y ponemos abrir y cerrar de llaves y parentesis
          icon: Icon(Icons.send_outlined)
        )
      ),
    );
    /*return Container(
      color: Colors.red,
      height: 30,
      width: size.width * 0.9
    );*/
  }
}
