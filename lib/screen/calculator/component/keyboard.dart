import 'package:flutter/material.dart';

class Keyboard extends StatelessWidget {
  final void Function(String) onPressed;
  const Keyboard({super.key, required this.onPressed});

  Widget box(String text, {Color color = Colors.black87}) {
    return Expanded(
      child: TextButton(
        onPressed: () => onPressed(text),
        style: TextButton.styleFrom(padding: const EdgeInsets.all(16)),
        child: Text(text, style: TextStyle(color: color, fontSize: 32)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Row(
            children: [
              box("C", color: Colors.deepOrange),
              box("()"),
              box("%"),
              box("/"),
            ],
          ),
        ),
        Expanded(
          child: Row(children: [box("7"), box("8"), box("9"), box("x")]),
        ),
        Expanded(
          child: Row(children: [box("4"), box("5"), box("6"), box("-")]),
        ),
        Expanded(
          child: Row(children: [box("1"), box("2"), box("3"), box("+")]),
        ),
        Expanded(
          child: Row(
            children: [
              box("+/-"),
              box("0"),
              box("."),
              box("=", color: Colors.deepOrange),
            ],
          ),
        ),
      ],
    );
  }
}