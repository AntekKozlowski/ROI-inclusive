import 'package:flutter/material.dart';
import 'viewmodels/calculator_viewmodel.dart';
import 'views/calculator_screen.dart';

void main() {
  runApp(const AllInclusiveApp());
}

class AllInclusiveApp extends StatelessWidget {
  const AllInclusiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'All-Inclusive Calc',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
      ),
      home: CalculatorScreen(viewModel: CalculatorViewModel()),
    );
  }
}