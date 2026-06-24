import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget box(String text, {Color color = Colors.black87}) {
  return Expanded(
    child: Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(16),
      child: Text(
        text,
        style: TextStyle(fontSize: 32, color: color),
      ),
    ),
  );
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            //bar
            Container(
              margin: EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "12:00",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight(500)),
                  ),
                  Row(
                    children: [
                      Icon(Icons.wifi, size: 16),
                      SizedBox(width: 4),
                      Icon(Icons.signal_cellular_alt, size: 16),
                      SizedBox(width: 4),
                      Icon(Icons.battery_full, size: 16),
                    ],
                  ),
                ],
              ),
            ),
            //screen
            Expanded(
              flex: 4,
              child: Container(
                color: Colors.deepOrangeAccent.shade200,
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Text(
                      "Calculator",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight(400),
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10),
                    Column(
                      children: [
                        Container(
                          alignment: Alignment.bottomRight,
                          child: Text("28", style: TextStyle(
                              fontSize: 64, color: Colors.white),),),
                        Container(
                          alignment: Alignment.bottomRight,
                          child:Text("161 - 133 ", style: TextStyle(
                              fontSize: 20, color: Colors.white),)),
                        SizedBox(height: 20),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [
                          Text("History",style: TextStyle(color: Colors.white),),
                          Text("56+789",style: TextStyle(color: Colors.white),),

                        ],)
                      ],)
                  ],
                ),
              ),
            ),
            //keyboard
            Expanded(flex: 7, child: Column(children: [
              Expanded(child:
            Row(children: [box("C",color: Colors.deepOrange),box("()"),box("%"),box("/")],)),
              Expanded(child:
              Row(children: [box("7"),box("8"),box("9"),box("x")],)),
              Expanded(child:
              Row(children: [box("4"),box("5"),box("6"),box("-")],)),
              Expanded(child:
              Row(children: [box("1"),box("2"),box("3"),box("+")],)),
              Expanded(child:
              Row(children: [box("+/-"),box("0"),box("."),box("=",color: Colors.deepOrange)],)),

            ],))
          ],
        ),
      ),
    ),
  );
}
