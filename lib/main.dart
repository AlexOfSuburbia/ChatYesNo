import 'package:material_ui/material_ui.dart'; //SI SALE TACHADO CTRL PUNTO Y PULSAMOS EL NUEVO
import 'package:yesnoapp/config/theme/app_theme.dart';
import 'package:yesnoapp/presentation/screens/chat/chat_screen.dart';
//mateapp Y SALE TODO EL CODIGO
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //Llamamos a la clase creada para el tema. SI DA ERROR MIRAR SI PUDEN SER LOS IMPORT
      theme: AppTheme(selectedColor: 0).theme(), 
      debugShowCheckedModeBanner: false, //Quitamos la pegatina dl Debug de la esquina
      title: 'Material App',
      home: ChatScreen(), //Llama a la clase donde cramos a pantalla
    );
  }
}