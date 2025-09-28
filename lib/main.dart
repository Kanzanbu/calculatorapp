import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CalculatorApp',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = ""; // text shown on display
  String _operator = "";
  double? _firstOperand;
  double? _secondOperand;

  // Handles number button taps
  void _onNumberPressed(String number) {
    setState(() {
      _display += number;
    });
  }

  // Handles operator button taps
  void _onOperatorPressed(String operator) {
    setState(() {
      if (_display.isNotEmpty) {
        _firstOperand = double.tryParse(_display);
        _operator = operator;
        _display = ""; // clear for second operand
      }
    });
  }

  // Handles calculation (= button)
  void _onEqualsPressed() {
    setState(() {
      if (_firstOperand != null && _display.isNotEmpty) {
        _secondOperand = double.tryParse(_display);
        double result = 0;

        switch (_operator) {
          case '+':
            result = _firstOperand! + _secondOperand!;
            break;
          case '-':
            result = _firstOperand! - _secondOperand!;
            break;
          case '*':
            result = _firstOperand! * _secondOperand!;
            break;
          case '/':
            if (_secondOperand == 0) {
              _display = "Error (÷0)";
              return;
            }
            result = _firstOperand! / _secondOperand!;
            break;
        }
        _display = result.toString();
        _operator = "";
        _firstOperand = null;
        _secondOperand = null;
      }
    });
  }

  // Handles clear button
  void _onClearPressed() {
    setState(() {
      _display = "";
      _operator = "";
      _firstOperand = null;
      _secondOperand = null;
    });
  }

  // Build calculator button
  Widget _buildButton(String text, {Color? color, VoidCallback? onPressed}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[300],
            padding: const EdgeInsets.all(20),
          ),
          onPressed: onPressed,
          child: Text(
            text,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("CalculatorApp")),
      body: Column(
        children: [
          // Display area
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Text(
                _display,
                style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          // Number and operator buttons
          Column(
            children: [
              Row(
                children: [
                  _buildButton("7", onPressed: () => _onNumberPressed("7")),
                  _buildButton("8", onPressed: () => _onNumberPressed("8")),
                  _buildButton("9", onPressed: () => _onNumberPressed("9")),
                  _buildButton("/", color: Colors.orange, onPressed: () => _onOperatorPressed("/")),
                ],
              ),
              Row(
                children: [
                  _buildButton("4", onPressed: () => _onNumberPressed("4")),
                  _buildButton("5", onPressed: () => _onNumberPressed("5")),
                  _buildButton("6", onPressed: () => _onNumberPressed("6")),
                  _buildButton("*", color: Colors.orange, onPressed: () => _onOperatorPressed("*")),
                ],
              ),
              Row(
                children: [
                  _buildButton("1", onPressed: () => _onNumberPressed("1")),
                  _buildButton("2", onPressed: () => _onNumberPressed("2")),
                  _buildButton("3", onPressed: () => _onNumberPressed("3")),
                  _buildButton("-", color: Colors.orange, onPressed: () => _onOperatorPressed("-")),
                ],
              ),
              Row(
                children: [
                  _buildButton("0", onPressed: () => _onNumberPressed("0")),
                  _buildButton("C", color: Colors.red, onPressed: _onClearPressed),
                  _buildButton("=", color: Colors.green, onPressed: _onEqualsPressed),
                  _buildButton("+", color: Colors.orange, onPressed: () => _onOperatorPressed("+")),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
