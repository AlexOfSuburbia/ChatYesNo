import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

//IMPORTM Y STLESS
class HerMessageBubble extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme; //Para poder coger colores primerios, secundarios.... de la paleta de colores que cojamos
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: colors.secondary,
          ),
          //color: Colors.black,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              'Hola Mundo',
              style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
        ),
        SizedBox(height: 5),
        _ImageBubble(), //Ctrl punto para crear una clase
        SizedBox(height: 5), //Separación de la imagen
      ],
    );
  }
}

class _ImageBubble
    extends
        StatelessWidget //Ctrl punto en el error y create override
        {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context)
        .size; //Objeto Size: Para darle dimensiones

    return ClipRRect(
      //Para poder redondear la imagen
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        'https://yesno.wtf/assets/no/13-755222c98795431aa2e7d453ab1e75a1.gif', //Nos da error de primeras al llamarlo de otro servidor, porque el servidor del que crea las imagenes solo se fia de su propio servidor
        webHtmlElementStrategy:
            WebHtmlElementStrategy.prefer, //Con esto ahora se ve la imagen
        width: size.width * 0.35,
        height: 150,
        fit: BoxFit.cover, //Que la imagen cubra todo ese "contenedor"
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Text('Estoy enviando una imagen');
          /*return Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
              ? loadingProgress.cumulativeBytesLoaded /loadingProgress.expectedTotalBytes!
                  : null,
            ),
          );*/
        },
      ),
    );
  }
}
