import 'package:material_ui/material_ui.dart';

//ImportM stless y en caso de estar tachado: control punto y migrate

class MessageFieldBox extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    //final size = MediaQuery.of(context).size;
    final colors = Theme.of(context).colorScheme;
    final outlineBorder = OutlineInputBorder(
      borderSide: BorderSide(color: colors.primary),
      borderRadius: BorderRadius.circular(20),
    ); //Defino un borde alrededor de la barra de chat para poner asignarlo
    final textController = TextEditingController();
    final focus_Node = FocusNode();

    final inputDecoration = InputDecoration(
      hint: Text(
        'Finaliza tu frase con ?',
      ), //Ayuda contextual, desaparece cuando la pulsamos
      filled: true,
      suffixIcon: IconButton(
        onPressed: () {
          //borramos su contenido y ponemos abrir y cerrar de llaves y parentesis
          //Cuando pulsas al boton de enviar
          //print('Enviado'); //se ve en consola "Enviado"
          final textValue = textController.value.text;
          print('$textValue');
          textController.clear(); //Se borra cuando pulsamos el botón
        },
        icon: Icon(Icons.send_outlined),
      ),
      enabledBorder: outlineBorder, //Sin pulsarlo se ve el borde alrededor de la barra de chat
      focusedBorder: outlineBorder, //Al pulsarlo se sigue viendo
    );

    return TextFormField(
      
      controller: textController,
      decoration: inputDecoration,
      focusNode: focus_Node,
      onFieldSubmitted: (value) {
        //cuando el campo es enviado
        print(
          "onFieldSubmitted $value",
        ); //Para que se vea cuando pulsamos Intro
        textController.clear(); //Para que se limpie cuando lo enviamos
        focus_Node.requestFocus(); //Para poder seguir escribiendo despues de haber "enviado" el mensaje
      },
      /*onChanged: (value) { 
        print('OnChange $value'); //Para que se vea lo que vale el TextFormField CONSTANTEMENTE
      },*/
    );
    /*return Container(
      color: Colors.red,
      height: 30,
      width: size.width * 0.9
    );*/
  }
}
