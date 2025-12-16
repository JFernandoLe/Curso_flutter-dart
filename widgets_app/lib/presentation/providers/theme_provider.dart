import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:widgets_app/config/theme/app_theme.dart';

//Estado => isDarkmodeProvider=boolean
final isDarkmodeProvider=StateProvider((ref)=>true); //StateProvider es para mantener alguna pieza de estado

// Listado de colores inmutable
final colorListProvider=Provider((ref)=>colorList); //Provider es para valores inmutables

//Un simple int
final selectedColorProvider=StateProvider((ref)=>4);

//Un objeto de tipo AppTheme (custom)
final themeNotifierProvider=StateNotifierProvider<ThemeNotifier,AppTheme>(
  (ref)=>ThemeNotifier()
); //Para mantener un estado pero para objetos más elaborados, <ThemeNotifier es quien gobernará y es la clase de abajo

//controller o notifier
class ThemeNotifier extends StateNotifier<AppTheme>{
  //STATE=Estado=new AppTheme();
  ThemeNotifier():super(AppTheme());
  void toggleDarkMode(){
    state=state.copyWith(isDarkMode: !state.isDarkMode);
  }
  void changeColorIndex(int colorIndex){
    state=state.copyWith(selectedColor: colorIndex);
  }

}