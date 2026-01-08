import 'package:flutter/material.dart';
import "Components/CalculatorButton.dart";

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  String display = "0";
  double firstNumber = 0;
  String operation = "";
  bool resetDisplay = false;

  void onNumberPressed(String number) {
    setState(() {
      // se apertou alguam operação, reseta o numero
      if (resetDisplay) {
        display = number;
        resetDisplay = false;
      } else if (display == "0") { // se por caso o display for zero, suibsitui pelo novo número
          display = number;
      } else if (number == "." && display.contains(".")) { // caso o numero é um ponto e o display já tem um ponto, não adiciona mais um
        return;
      } else { // se n for um novo numero válido, concatena ele
        display += number;
      }
    });
  }

  void onOperatioNPressed(String newOperation) {
    setState(() {
      firstNumber = double.parse(display);

      operation = newOperation;

      // proximo numero q for diigtado vai ser um novo numero
      resetDisplay = true;
    });
  }

  void onActionPressed(String action) {    
    switch (action) {
      case "AC":
        setState(() {
          display = "0";
          firstNumber = 0;
          operation = "";
          resetDisplay = false;
        });
        break;
      case "=":
        setState(() {
          if (operation.isNotEmpty) {
            calculate();
            operation = action;
            firstNumber = double.parse(display);
            resetDisplay = true;
          }
        });
      case "+/-":
        setState(() {
          if(display.startsWith("-")) {
            display = display.substring(1);
          } else {
            display = "-" + display;
          }
        });
    }
  }

  void calculate() {
    var secondNumber = double.parse(display);
    var result = 0.0;

    switch (operation) {
    case "+":
      result = firstNumber + secondNumber;
      break;
    case "-":
      result = firstNumber - secondNumber;
      break;
    case "X":
      result = firstNumber * secondNumber;
      break;
    case "/":
      if (secondNumber == 0) return; // Evita erro
      result = firstNumber / secondNumber;
      break;
    case "%": 
      result = firstNumber % secondNumber;
      break;
    default:
      result = secondNumber;
      break;
    }

    String resultString = result.toString();
    if(resultString.endsWith(".0")) {
      resultString = resultString.substring(0, resultString.length - 2);
      display = resultString;
    } else {
      display = resultString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      theme: .dark(), // deixa o celular no modo claro
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          crossAxisAlignment: .center,
          children: [
            // expandend para q o display da conta ocupe todo o espaço dispniível
            Expanded(
              child: Container(
                alignment: .bottomRight,
                padding: EdgeInsets.all(16),
                child: Text(
                  display,
                  style: TextStyle(fontSize: display.length > 8 ? 40 : 80, color: Colors.white),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                spacing: 16,
                children: [
                  Row(
                    mainAxisAlignment: .spaceEvenly,
                    spacing: 4,
                    children: [
                      //? no onPressed a gente passa uma função que chama as nossas funções
                      CalculatorButton(
                        text: "AC",
                        bgColor: Colors.grey,
                        textColor: Colors.black,
                        onPressed: () => onActionPressed("AC"),
                      ),
                      CalculatorButton(
                        text: "+/-",
                        bgColor: Colors.grey,
                        textColor: Colors.black,
                        onPressed: () => onActionPressed("+/-"),
                      ),
                      CalculatorButton(
                        text: "%",
                        bgColor: Colors.grey,
                        textColor: Colors.black,
                        onPressed: () => onOperatioNPressed("%"),
                      ),
                      CalculatorButton(
                        text: "/",
                        bgColor: Colors.orange,
                        textColor: Colors.white,
                        onPressed: () => onOperatioNPressed("/"),
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: .spaceEvenly,
                    spacing: 4,
                    children: [
                      //? no onPressed a gente passa uma função que chama as nossas funções
                      CalculatorButton(
                        text: "7",
                        bgColor: Colors.grey[850]!,
                        textColor: Colors.white,
                        onPressed: () => onNumberPressed("7"),
                      ),
                      CalculatorButton(
                        text: "8",
                        bgColor: Colors.grey[850]!,
                        textColor: Colors.white,
                        onPressed: () => onNumberPressed("8"),
                      ),
                      CalculatorButton(
                        text: "9",
                        bgColor: Colors.grey[850]!,
                        textColor: Colors.white,
                        onPressed: () => onNumberPressed("9"),
                      ),
                      CalculatorButton(
                        text: "X",
                        bgColor: Colors.orange,
                        textColor: Colors.white,
                        onPressed: () => onOperatioNPressed("X"),
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: .spaceEvenly,
                    spacing: 4,
                    children: [
                      //? no onPressed a gente passa uma função que chama as nossas funções
                      CalculatorButton(
                        text: "4",
                        bgColor: Colors.grey[850]!,
                        textColor: Colors.white,
                        onPressed: () => onNumberPressed("4"),
                      ),
                      CalculatorButton(
                        text: "5",
                        bgColor: Colors.grey[850]!,
                        textColor: Colors.white,
                        onPressed: () => onNumberPressed("5"),
                      ),
                      CalculatorButton(
                        text: "6",
                        bgColor: Colors.grey[850]!,
                        textColor: Colors.white,
                        onPressed: () => onNumberPressed("6"),
                      ),
                      CalculatorButton(
                        text: "-",
                        bgColor: Colors.orange,
                        textColor: Colors.white,
                        onPressed: () => onOperatioNPressed("-"),
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: .spaceEvenly,
                    spacing: 4,
                    children: [
                      //? no onPressed a gente passa uma função que chama as nossas funções
                      CalculatorButton(
                        text: "1",
                        bgColor: Colors.grey[850]!,
                        textColor: Colors.white,
                        onPressed: () => onNumberPressed("1"),
                      ),
                      CalculatorButton(
                        text: "2",
                        bgColor: Colors.grey[850]!,
                        textColor: Colors.white,
                        onPressed: () => onNumberPressed("2"),
                      ),
                      CalculatorButton(
                        text: "3",
                        bgColor: Colors.grey[850]!,
                        textColor: Colors.white,
                        onPressed: () => onNumberPressed("3"),
                      ),
                      CalculatorButton(
                        text: "+",
                        bgColor: Colors.orange,
                        textColor: Colors.white,
                        onPressed: () => onOperatioNPressed("+"),
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsetsGeometry.directional(bottom: 16),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      spacing: 4,
                      children: [
                        //? no onPressed a gente passa uma função que chama as nossas funções
                        Row(
                          spacing: 4,
                          children: [
                            CalculatorButton(
                              text: "0",
                              bgColor: Colors.grey[850]!,
                              textColor: Colors.white,
                              onPressed: () => onNumberPressed("0"),
                            ),
                            CalculatorButton(
                              text: ".",
                              bgColor: Colors.grey[850]!,
                              textColor: Colors.white,
                              onPressed: () => onNumberPressed("."),
                            ),
                          ],
                        ),                    
                        CalculatorButton(
                          text: "=",
                          bgColor: Colors.orange,
                          textColor: Colors.white,
                          onPressed: () => onActionPressed("="),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}