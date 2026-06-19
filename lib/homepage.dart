import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/counter_provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Text('You have pushed the button this many times:'),
             Consumer<CounterProvider>(builder: ( context ,counterProvider,child){
              return Text(
                '${counterProvider.counter}',
                style: Theme.of(context).textTheme.headlineMedium,
              );
             })
            
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'increment',
            onPressed:(){
              context.read<CounterProvider>().increment();
            } ,
            tooltip: 'Increment',
            child: Icon(Icons.add),
            ),
            FloatingActionButton(
              heroTag: 'Decrement',
              onPressed: (){
                context.read<CounterProvider>().decrement();
              },
              tooltip: 'Decrement',
              child: Icon(Icons.minimize),)
        ],
      ),

    );
  }
}