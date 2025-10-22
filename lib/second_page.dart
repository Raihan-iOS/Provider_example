import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/provider%20controller/counter_controller.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Second Page'),
      ),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer<CounterProvider>(

              builder: (context,controller, child) {
                return Text(
                  '${controller.count}',
                  style: TextStyle(fontSize: 24),
                );
              }
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(onPressed: () {
                  context.read<CounterProvider>().increment();
                }, icon: Icon(Icons.add)),
                SizedBox(
                  width: 40,
                ),
                IconButton(onPressed: () {
                  context.read<CounterProvider>().decrement();

                }, icon: Icon(Icons.remove)),
              ],
            ),

          ],
        )
      ),
    );
  }

}

