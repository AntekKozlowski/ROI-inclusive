import 'package:flutter/material.dart';

class BeerGlassWidget extends StatelessWidget {
  final double progress;

  const BeerGlassWidget({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    const double glassHeight = 250;

    return Container(
      width: 120,
      height: glassHeight,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 4),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(color: Colors.grey.shade100),

            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOutBack,
              height: glassHeight * progress,
              width: double.infinity,
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.amber.shade700,
                      Colors.amber.shade400,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.shade600.withOpacity(0.5),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    )
                  ]
              ),
            ),

            if (progress > 0)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOutBack,
                bottom: (glassHeight * progress) - 10,
                left: 0,
                right: 0,
                child: Container(
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}