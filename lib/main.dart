import 'package:flutter/material.dart';
import 'package:iquar_app/detail_screen/detail_screen.dart';
import 'package:iquar_app/qr_screen/qr_screen.dart';
import 'package:iquar_app/technical_condition/technical_condition_screen.dart';
import 'package:iquar_app/widgets/custom_button.dart';
import 'package:iquar_app/widgets/navigation_extension.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomButton(
              text: 'QR Screen',
              onPressed: () {
                context.push(QrScreen());
              },
            ),
            CustomButton(
              text: 'Detail screen',
              onPressed: () {
                context.push(DetailScreen());
              },
            ),
            CustomButton(
              text: 'Technical condition screen',
              onPressed: () {
                context.push(TechnicalConditionScreen());
              },
            ),
            // CustomButton(text: 'home', onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
