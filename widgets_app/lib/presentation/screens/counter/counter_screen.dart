import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/presentation/providers/counter_provider.dart';
import 'package:widgets_app/presentation/providers/theme_provider.dart';


class CounterScreen extends ConsumerWidget {
  static const name='counter_screen';
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clickCounter=ref.watch(counterProvider);
    final clickDarkMode=ref.watch(isDarkmodeProvider);
  
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter Screen'),
        actions: [
          IconButton(
            onPressed: (){
              ref.read(isDarkmodeProvider.notifier).
              update((state)=>!state);
            }, 
            //icon: Icon(Icons.light_mode_outlined)),
            icon: Icon(clickDarkMode?Icons.dark_mode_outlined:Icons.light_mode_outlined),
          )
        ],
      ),
      body: Center(
      child: Text('Valor: $clickCounter',style: Theme.of(context).textTheme.titleLarge)
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          final value=ref.read(counterProvider.notifier).state++;
          // ref.read(counterProvider.notifier).
          // update((state)=>state+1);
        },child: Icon(Icons.add),),
    );
  }
}
