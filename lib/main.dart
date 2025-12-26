import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String input = "";
  String result = "";

  void onButtonTap(String value) {
    setState(() {
      if (value == "C") {
        input = "";
        result = "";
      } else if (value == "=") {
        try {
          result = _calculate(input);
        } catch (e) {
          result = "Error";
        }
      } else {
        input += value;
      }
    });
  }

  String _calculate(String expr) {
    expr = expr.replaceAll("×", "*").replaceAll("÷", "/");
    final parsed = expr.split(RegExp(r'([+\-*/])'));
    double res = double.parse(parsed[0]);
    int index = parsed[0].length;

    for (int i = 1; i < parsed.length; i++) {
      String op = expr[index];
      double num = double.parse(parsed[i]);
      index += parsed[i].length + 1;

      switch (op) {
        case '+':
          res += num;
          break;
        case '-':
          res -= num;
          break;
        case '*':
          res *= num;
          break;
        case '/':
          res /= num;
          break;
      }
    }
    return res.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF141E30),
              Color(0xFF243B55),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Display
              Padding(
                padding: const EdgeInsets.all(20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            input,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 28,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            result,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Buttons
              Expanded(
                child: GridView.count(
                  crossAxisCount: 4,
                  padding: const EdgeInsets.all(20),
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  children: [
                    ...["7","8","9","÷",
                       "4","5","6","×",
                       "1","2","3","-",
                       "C","0","=","+"]
                        .map((e) => CalcButton(
                              text: e,
                              onTap: () => onButtonTap(e),
                            ))
                        .toList(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CalcButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const CalcButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isOperator = ["+", "-", "×", "÷", "=", "C"].contains(text);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: isOperator
              ? const LinearGradient(
                  colors: [Colors.orange, Colors.deepOrange],
                )
              : const LinearGradient(
                  colors: [Color(0xFF3A3A3A), Color(0xFF1F1F1F)],
                ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(2, 4),
            )
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
