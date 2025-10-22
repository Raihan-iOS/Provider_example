import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/provider%20controller/counter_controller.dart';
import 'package:provider_example/provider%20controller/theme_provide_controller.dart';
import 'second_page.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
      body: Center(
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
              IconButton(onPressed: (){
                context.read<ThemeProvider>().toggleTheme();
              }, icon: Icon(Icons.sunny)),
              SizedBox(
                height: 40,
              ),
              ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SecondPage(),
                      ),
                    );
                  },
                  child: Text('Go to Second Page')
              )

            ],
          )
      ),
    );
  }
}