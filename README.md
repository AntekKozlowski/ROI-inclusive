# ROI-inclusive🍻 (All-Inclusive ROI Calculator)

![Status](https://img.shields.io/badge/Status-Active-success)
![Language](https://img.shields.io/badge/Language-Dart-blue)
![Framework](https://img.shields.io/badge/Framework-Flutter-02569B?logo=flutter&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey)
![License](https://img.shields.io/badge/License-MIT-green)

A simple, fun, and highly relatable Flutter mobile application. This calculator helps you figure out exactly how many drinks or beers you need to consume for your all-inclusive vacation to "pay for itself."

## 📖 Project Description

The main goal of this app is to provide a humorous utility for holidaymakers. By entering the total cost of the trip and the estimated price of a single drink, the app calculates your target number of drinks. Your progress is visualized by a dynamically filling beer glass.

## ✨ Key Features

* **Real-time Calculation:** The target automatically recalculates whenever the trip cost or drink price is updated.
* **Progress Visualization:** An animated beer glass (complete with floating foam) that fills up with every tap.
* **Clean UI:** A simple, intuitive, and responsive user interface based on Material Design 3.
* **Clean Code:** The application is built using the MVVM (Model-View-ViewModel) architecture, ensuring easy testing and scalability. The source code is fully documented with English comments.

## 🏗️ Architecture (MVVM)

The project strictly follows the MVVM pattern, separating the view layer from the business logic using Flutter's native solutions (`ChangeNotifier` and `ListenableBuilder`):

* **Model (`models/`)**: Stores raw data (trip cost, drink price, drinks consumed).
* **ViewModel (`viewmodels/`)**: Processes data, performs calculations (e.g., ROI calculation), and notifies the view of state changes.
* **View (`views/` & `widgets/`)**: The presentation layer that exclusively renders the UI based on the data provided by the ViewModel.

### Folder Structure

```text
lib/
├── main.dart                      # Application entry point
├── models/
│   └── calculator_data.dart       # Core data structure
├── viewmodels/
│   └── calculator_viewmodel.dart  # Business logic and state management
├── views/
│   └── calculator_screen.dart     # Main calculator screen
└── widgets/
    └── beer_glass_widget.dart     # Independent animated beer glass widget