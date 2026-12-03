import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yesnoapp/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yesnoapp/presentation/widgets/chat/my_message_bubble.dart';
import 'package:yesnoapp/presentation/widgets/shared/message_field_box.dart';

//stles y aparece todo el codigo

class ChatScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          //Ctrl punto en CicleAvatar y wrap padding para crearse sólo. Con ello damos espacio por los lados
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://cdn.pixabay.com/photo/2020/12/27/20/24/smile-5865208_1280.png',
            ), //Para que se vea una imagen "emote"
          ),
        ),
        title: Text('Mi amor 💕'),
        // centerTitle: true
      ),
      body: _ChatView(), //CtrlPunto en el conteiner, Extract Widget, se crea una clase y la llama automaticamente
    );
  }
}

class _ChatView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        //Contrl punto, rap padding. Y Ctrl Punto de nuevo, Wrap with widget, y lo cambiamos por SafeArea
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
        ), //.symmetric y dentro horizontal para que sea solo a los lados
        child: 
        Column(
          //crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 50, //Para que solo hayan 50 elementos
                itemBuilder: (context, index) {
                  return (index % 2 == 0 ? HerMessageBubble() : MyMessageBubble()); //Que devuelva my widget personalizado
                },
              ),
            ),
            MessageFieldBox(),
          ],
        ),
      ),
    ); //Traslada aqui el Container
  }
}
