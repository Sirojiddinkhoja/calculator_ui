import 'package:flutter/material.dart';

class DisplayScreen extends StatelessWidget {
  final String display;
  final double? firstNum;
  final String? pendOperator;
  const DisplayScreen({super.key,required this.firstNum,required this.pendOperator,required this.display});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.deepOrangeAccent.shade200,
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 20),
      child: Column(
        children: [
          SizedBox(height: 20),
          Text(
            "Calculator",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight(400),
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10),
          Column(
            children: [
              Container(
                alignment: Alignment.bottomRight,
                child: Text(
                  display,
                  style: TextStyle(
                    fontSize: 64,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                alignment: Alignment.bottomRight,
                child: Text(
                  firstNum!=null && pendOperator!=null?
                      "$firstNum $pendOperator ":"",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
