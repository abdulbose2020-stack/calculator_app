import 'package:flutter/material.dart';
import 'widgets/calculator_button.dart';

void main() {
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String display = "0";
  bool justCalculated = false;

void numberPressed(String number) {
  setState(() {
    if (display == "0" || justCalculated) {
      display = number;
      justCalculated = false;
    } else {
      display += number;
    }
  });
}

void backspacePressed() {
  setState(() {
    if (display.length > 1) {
      display = display.substring(0, display.length - 1);
    } else {
      display = "0";
    }
  });
}

void decimalPressed() {
  setState(() {
    // Find the last number after an operator
    int lastOperator = -1;

    for (int i = 0; i < display.length; i++) {
      if (display[i] == '+' ||
          display[i] == '-' ||
          display[i] == '*' ||
          display[i] == '/') {
        lastOperator = i;
      }
    }

    // Get the current number
    String currentNumber = display.substring(lastOperator + 1);

    // Add decimal only if current number doesn't have one
    if (!currentNumber.contains('.')) {
      display += '.';
    }
  });
}

void operatorPressed(String operator) {
  setState(() {
    if (display == "Error") {
      display = "0";
    }

    if (display.endsWith("+") ||
        display.endsWith("-") ||
        display.endsWith("*") ||
        display.endsWith("/")) {
      display = display.substring(0, display.length - 1);
    }

    display += operator;
    justCalculated = false;
  });
}

  String formatResult(double value) {
  if (value == value.toInt()) {
    return value.toInt().toString();
  }
  return value.toString();
}

void clearPressed() {
  setState(() {
    display = "0";
  });
}

  void calculateResult() {
  try {
    if (display.contains("+")) {
      final parts = display.split("+");
      final num1 = double.parse(parts[0]);
      final num2 = double.parse(parts[1]);

      setState(() {
        display = formatResult(num1 + num2);
      });
    } else if (display.contains("-")) {
      final parts = display.split("-");
      final num1 = double.parse(parts[0]);
      final num2 = double.parse(parts[1]);

      setState(() {
        display = formatResult(num1 - num2);
      });
    } else if (display.contains("*")) {
      final parts = display.split("*");
      final num1 = double.parse(parts[0]);
      final num2 = double.parse(parts[1]);

      setState(() {
        display = formatResult(num1 * num2);
      });
    } else if (display.contains("/")) {
      final parts = display.split("/");
      final num1 = double.parse(parts[0]);
      final num2 = double.parse(parts[1]);

      if (num2 == 0) {
        setState(() {
          display = "Error";
        });
      } else {
        setState(() {
          display = formatResult(num1 / num2);
        });
      }
    }
  } catch (e) {
    setState(() {
      display = "Error";
    });
  }

  justCalculated = true;
}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: const Text("Calculator"),
          centerTitle: true,
        ),
        body: Column(
          children: [
            Container(
              height: 150,
              color: Colors.black,
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Text(
                display,
                style: const TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Row 1
            Row(
              children: [
                CalculatorButton(
                  text: "7",
                  color: Colors.grey,
                  onPressed: () => numberPressed("7"),
                ),
                CalculatorButton(
                  text: "8",
                  color: Colors.grey,
                  onPressed: () => numberPressed("8"),
                ),
                CalculatorButton(
                  text: "9",
                  color: Colors.grey,
                  onPressed: () => numberPressed("9"),
                ),
                CalculatorButton(
                  text: "/",
                  color: Colors.orange,
                  onPressed: () => operatorPressed("/"),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Row 2
            Row(
              children: [
                CalculatorButton(
                  text: "4",
                  color: Colors.grey,
                  onPressed: () => numberPressed("4"),
                ),
                CalculatorButton(
                  text: "5",
                  color: Colors.grey,
                  onPressed: () => numberPressed("5"),
                ),
                CalculatorButton(
                  text: "6",
                  color: Colors.grey,
                  onPressed: () => numberPressed("6"),
                ),
                CalculatorButton(
                  text: "*",
                  color: Colors.orange,
                  onPressed: () => operatorPressed("*"),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Row 3
            Row(
              children: [
                CalculatorButton(
                  text: "1",
                  color: Colors.grey,
                  onPressed: () => numberPressed("1"),
                ),
                CalculatorButton(
                  text: "2",
                  color: Colors.grey,
                  onPressed: () => numberPressed("2"),
                ),
                CalculatorButton(
                  text: "3",
                  color: Colors.grey,
                  onPressed: () => numberPressed("3"),
                ),
                CalculatorButton(
                  text: "-",
                  color: Colors.orange,
                  onPressed: () => operatorPressed("-"),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Row 4
Row(
  children: [
    CalculatorButton(
      text: "C",
      color: Colors.red,
      onPressed: () {
        setState(() {
          display = "0";
          justCalculated = false;
        });
      },
    ),
    CalculatorButton(
      text: ".",
      color: Colors.grey,
      onPressed: decimalPressed,
    ),
    CalculatorButton(
      text: "0",
      color: Colors.grey,
      onPressed: () => numberPressed("0"),
    ),
    CalculatorButton(
      text: "=",
      color: Colors.orange,
      onPressed: calculateResult,
    ),
  ],
),

const SizedBox(height: 10),

// Row 5
Row(
  children: [
    
    CalculatorButton(
  text: "AC",
  color: Colors.red,
  onPressed: clearPressed,
),
CalculatorButton(
  text: "⌫",
  color: Colors.grey,
  onPressed: backspacePressed,
),
    CalculatorButton(
      text: "+",
      color: Colors.orange,
      onPressed: () => operatorPressed("+"),
    ),
  ],
),
          ],
        ),
      ),
    );
  }
}