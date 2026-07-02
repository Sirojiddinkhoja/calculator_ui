import 'package:calculator_ui/screen/calculator/component/display_screen.dart';
import 'package:flutter/material.dart';
import 'calculator_mixin.dart';
import 'component/keyboard.dart';
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> with CalculatorMixin{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            //display
            Expanded(
                flex:3,
                child: DisplayScreen(firstNum: firstNum, pendOperator: pendOperator, display: display,
                )
            ),
            //keyboard
            Expanded(
                flex: 7,
                child: Keyboard(onPressed: onPressed)
            ),
          ],
      ),
    ),
    );
  }
}
