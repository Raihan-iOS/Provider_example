import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/provider%20controller/counter_controller.dart';
import 'package:provider_example/provider%20controller/theme_provide_controller.dart';

import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return  MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=> ThemeProvider()),

        ChangeNotifierProvider(create:(_)=> CounterProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context,controller, child) {
          return MaterialApp(
            title: 'Flutter Demo',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            ),
            home: const MyHomePage(title: 'Flutter Demo Home Page'),
            themeMode: controller.themeMode,
            darkTheme: ThemeData(brightness: Brightness.dark)
          );
        }
      ),
    );
  }
}

