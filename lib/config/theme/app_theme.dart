import 'package:material_ui/material_ui.dart'; //importm para poner los materiales

const _customColor = Color.fromARGB(255, 33, 150, 158);

List<Color> _colorThemes = [
  _customColor,
  Colors.blue,
  const Color.fromARGB(255, 65, 34, 189),
  Colors.tealAccent,
  Colors.black,
  Colors.white,
];

class AppTheme {

  final int selectedColor; //Ctrl Punto y "Create constructor for final fields..." para crear un constructor 

  new({this.selectedColor = 0}) //Quito el required y pongo valor 0 por si no me pasan nada
  : assert(selectedColor >= 0 && selectedColor <= _colorThemes.length-1, 'El color debe estar entre 0 y ${_colorThemes.length}'); //Para que no salga un error si damos un valor fuera del array
  ThemeData theme() {
    return ThemeData(
      // useMaterial3: false, //Para que se vea en la barra de arriba el mismo color
      colorSchemeSeed: _colorThemes[selectedColor], //Indicamos qué paleta de colores vamos a utiizar
      // brightness: Brightness.dark //PARA PONER EN "MODO OSCURO"
    );
  }
}
