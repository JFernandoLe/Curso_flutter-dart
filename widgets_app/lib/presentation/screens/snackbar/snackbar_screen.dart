import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
class SnackbarScreen extends StatelessWidget {
  static const name='snackbar_screen';
  const SnackbarScreen({super.key});
  void showCustomSnackbar(BuildContext context ){
    ScaffoldMessenger.of(context).clearSnackBars();
    final snackbar=SnackBar(
      content: const Text('Hola mundo'),
      action: SnackBarAction(label: 'Ok!', onPressed: (){}),
      duration: Duration(seconds: 2),
      );
    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }
  void openDialog(BuildContext context){
    showDialog(
      context: context, 
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('¿Estás seguro?'),
        content: const Text('In et excepteur laboris veniam ut commodo incididunt reprehenderit proident laboris voluptate quis esse in.'),
        actions: [
          TextButton(onPressed: context.pop, 
          child: const Text('Cancelar')),
          FilledButton(onPressed: context.pop,child: const Text('Aceptar'),)
        ],
      ),
      );
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Snackbars y dialogues'),
      ),
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
            onPressed: (){
              showAboutDialog(
                context: context,
                children: [
                  const Text('Consectetur ullamco dolore labore proident excepteur reprehenderit ea culpa ex pariatur excepteur do aliqua.')
                ]);
            }, 
            child: Text('Licencias Usadas')
            ),
            FilledButton.tonal(
            onPressed: ()=>openDialog(context), 
            child: Text('Mostrar Diálogo')
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: Text('Mostrar Snackbar'),
        icon: Icon(Icons.remove_red_eye_outlined),
        onPressed: ()=>showCustomSnackbar(context),
        ),
    );
  }
}