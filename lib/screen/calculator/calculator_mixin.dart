import 'package:calculator_ui/screen/calculator/calculator_screen.dart';
import 'package:flutter/material.dart';

mixin CalculatorMixin on State<CalculatorScreen>{
String display="0";
double? firstNum;
String? pendOperator;
bool resetDisplay=false;

void onPressed(String text){
  setState(() {
    switch(text){
      case "C":
        _clear();
        break;
      case "+":
      case "-":
      case "/":
      case "x":
        _setOperator(text);
        break;
      case "=":
        _calculate();
      break;
      case "+/-":
        _addSign();
        break;
      case "%":
        _percent();
        break;
      case ".":
        _addDecimalPoint();
        break;
      case "()":
        break;
      default:
        _addDigit(text);
    }

  });
}

  void _clear() {
    display="0";
    firstNum=null;
    pendOperator=null;
    resetDisplay=false;
  }

  void _setOperator(String operator) {
  if(firstNum!=null && pendOperator!=null && !resetDisplay){
    _calculate();
  }
  firstNum=double.parse(display);
  pendOperator=operator;
  resetDisplay=true;
  }


  void _addSign() {
  if(display.startsWith("-")){
    display=display.substring(1);
  }
  else if(display !="0"){
    display="-$display";
  }
  }

  void _percent() {
  double number=double.parse(display);
  display=_formatNumber(number/100);
  }

  void _addDecimalPoint() {
  if(resetDisplay){
    display="0";
    resetDisplay=false;
    return;
  }
  if(!display.contains(".")){
    display="$display.";
  }
  }

  void _addDigit(String text) {
   if(display=="0" || resetDisplay){
     display=text;
     resetDisplay=false;
   }
   else{
     display=display+text;
   }
  }

  String _formatNumber(double number) {
  if(number==number.roundToDouble()){
  return number.toInt().toString();
  }
  return number.toString();
  }
  void _calculate() {
  if(firstNum==null || pendOperator==null)return;
  double result=0;
  double secondNum = double.parse(display);
  switch(pendOperator){
    case "+":
      result=firstNum!+secondNum;
      break;
    case "-":
      result=firstNum!-secondNum;
      break;
    case "/":
      result=firstNum!/secondNum;
      break;
    case "x":
      result=firstNum!*secondNum;
      break;
  }
  display=_formatNumber(result);
  firstNum=null;
  pendOperator=null;
  resetDisplay=true;
  }

}
