import 'package:flutter/material.dart';
import 'package:free_lance/widget/calculator_button.dart';
import 'package:free_lance/widget/calculator_display.dart';


class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Define grid data structure for clean iteration
    final List<Map<String, dynamic>> buttonGridData = [
      {'label': 'C', 'type': CalculatorButtonType.action},
      {'label': '±', 'type': CalculatorButtonType.action},
      {'label': '%', 'type': CalculatorButtonType.action},
      {'label': '÷', 'type': CalculatorButtonType.operator},
      {'label': '7', 'type': CalculatorButtonType.number},
      {'label': '8', 'type': CalculatorButtonType.number},
      {'label': '9', 'type': CalculatorButtonType.number},
      {'label': '×', 'type': CalculatorButtonType.operator},
      {'label': '4', 'type': CalculatorButtonType.number},
      {'label': '5', 'type': CalculatorButtonType.number},
      {'label': '6', 'type': CalculatorButtonType.number},
      {'label': '-', 'type': CalculatorButtonType.operator},
      {'label': '1', 'type': CalculatorButtonType.number},
      {'label': '2', 'type': CalculatorButtonType.number},
      {'label': '3', 'type': CalculatorButtonType.number},
      {'label': '+', 'type': CalculatorButtonType.operator},
      {'label': '.', 'type': CalculatorButtonType.number},
      {'label': '0', 'type': CalculatorButtonType.number},
      {
        'label': '⌫',
        'type': CalculatorButtonType.number,
      }, // Backspace icon could be used here
      {'label': '=', 'type': CalculatorButtonType.equals},
    ];

    return Scaffold(
      // Use surface color for main background
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets. only(left:5,right:5, ),child: Column(
            children: [
              // Display Area (takes up ~35% of vertical space)
              const Expanded(
                flex: 25,
                child: CalculatorDisplay(
                  displayText: '1,234.56',
                  secondaryText: '1200 + 34.56',
                ),
              ),
              // Button Grid Area (takes up ~65% of vertical space)
              Expanded(
                flex:70,
                child: GridView.builder(
                  physics:
                      const NeverScrollableScrollPhysics(), // Disable internal scrolling
                  itemCount: buttonGridData.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 1.0, // Square buttons
                  ),
                  itemBuilder: (context, index) {
                    final data = buttonGridData[index];
                    return CalculatorButton(
                      label: data['label'] as String,
                      type: data['type'] as CalculatorButtonType,
                    );
                  },
                ),
              ),
           // Small spacing at the bottom
            ],
          ),
        ),
      ),
    );
  }
}
