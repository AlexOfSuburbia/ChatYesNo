import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

//IMPORTM Y STLESS
class MyMessageBubble extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme; //Para poder coger colores primerios, secundarios.... de la paleta de colores que cojamos
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: colors.primary,
          ),
          //color: Colors.black,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              'Nulla pariatur ea velit magna officia nostrud.',
              style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255)),
            ),
          ),
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
