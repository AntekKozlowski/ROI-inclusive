import 'package:flutter/material.dart';
import 'dart:math';
import '../models/calculator_data.dart';

class CalculatorViewModel extends ChangeNotifier {
  final CalculatorData _data = CalculatorData();

  int get drinksConsumed => _data.drinksConsumed;
  double get tripCost => _data.tripCost;
  double get drinkPrice => _data.drinkPrice;

  int get drinksNeeded {
    if (_data.drinkPrice <= 0 || _data.tripCost <= 0) return 0;

    return (_data.tripCost / _data.drinkPrice).ceil();
  }

  double get progress {
    if (drinksNeeded == 0) return 0.0;
    return min(_data.drinksConsumed / drinksNeeded, 1.0);
  }

  void updateTripCost(String value) {
    _data.tripCost = double.tryParse(value) ?? 0.0;
    notifyListeners();
  }

  void updateDrinkPrice(String value) {
    _data.drinkPrice = double.tryParse(value) ?? 1.0;
    notifyListeners();
  }

  void drinkOne() {
    _data.drinksConsumed++;
    notifyListeners();
  }

  void reset() {
    _data.drinksConsumed = 0;
    notifyListeners();
  }
}