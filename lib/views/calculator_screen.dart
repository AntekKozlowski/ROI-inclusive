import 'package:flutter/material.dart';
import '../viewmodels/calculator_viewmodel.dart';
import '../widgets/beer_glass_widget.dart';

class CalculatorScreen extends StatefulWidget {
  final CalculatorViewModel viewModel;

  const CalculatorScreen({super.key, required this.viewModel});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController _costController = TextEditingController();
  final TextEditingController _drinkPriceController = TextEditingController(text: '20');

  @override
  void dispose() {
    _costController.dispose();
    _drinkPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, child) {
        final vm = widget.viewModel;

        return Scaffold(
          appBar: AppBar(
            title: const Text('ROI-inclusive 🍻'),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _costController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Cost of the trip (EUR)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.flight_takeoff),
                  ),
                  onChanged: vm.updateTripCost,
                ),
                const SizedBox(height: 16),

                TextField(
                  controller: _drinkPriceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'average price of a drink/beer (EUR)',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.local_bar),
                  ),
                  onChanged: vm.updateDrinkPrice,
                ),
                const SizedBox(height: 32),

                BeerGlassWidget(progress: vm.progress),

                const SizedBox(height: 24),

                Text(
                  'Drunk: ${vm.drinksConsumed} / ${vm.drinksNeeded > 0 ? vm.drinksNeeded : "?"}',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                if (vm.progress >= 1.0 && vm.drinksNeeded > 0)
                  const Padding(
                    padding: EdgeInsets.only(top: 8.0),
                    child: Text(
                      'Congratulations! The trip paid off! 🎉',
                      style: TextStyle(color: Colors.green, fontSize: 18, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),

                const SizedBox(height: 32),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: vm.drinksNeeded > 0 ? vm.drinkOne : null,
                      icon: const Icon(Icons.local_drink),
                      label: const Text('Drink!', style: TextStyle(fontSize: 18)),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        backgroundColor: Colors.amber,
                        foregroundColor: Colors.black,
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: vm.reset,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset'),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}