import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lad112/providers/counter_notifier.dart';
import 'package:lad112/providers/theme_notifier.dart';

class Firstpage extends ConsumerWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = ref.watch(counterProvider);
    final theme = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text("first page"),
        actions: [
          IconButton(onPressed: (){
            ref.read(themeProvider.notifier).toggleTheme();
          }, icon: Icon(
            theme == ThemeMode.light? 
            Icons.dark_mode :
            Icons.light_mode_outlined))
        ],
      ),
      body: Center(child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(onPressed: (){
            ref.read(counterProvider.notifier).decrement();
          }, icon: Icon(Icons.remove_circle)),
          Text(counter.toString()),
          IconButton(onPressed: (){
            ref.read(counterProvider.notifier).increment();
          }, icon: Icon(Icons.add_circle)),
        ],

      ),),
    );
  }
}