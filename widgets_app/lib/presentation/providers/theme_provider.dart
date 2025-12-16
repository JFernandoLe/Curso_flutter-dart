import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:widgets_app/config/theme/app_theme.dart';

//Estado => isDarkmodeProvider=boolean
final isDarkmodeProvider=StateProvider((ref)=>true);

// Listado de colores inmutable
final colorListProvider=Provider((ref)=>colorList);

//Un simple int
final selectedColorProvider=StateProvider((ref)=>4);