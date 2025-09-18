import 'package:calculator/components/my_buttons.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var userInput = '';
  var answer = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(

          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Align(
                    alignment:
                    Alignment.bottomRight, // Align to the right side
                    child: Text(
                      userInput.toString(),
                      style: TextStyle(fontSize: 30, color: Colors.white),
                    ),
                  ),
                  Text(
                    answer.toString(),
                    style: TextStyle(fontSize: 30, color: Colors.white),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Expanded(
                flex: 3,
                child: Column(
                  children: [
                    Row(
                      children: [
                        MyButtons(
                          title: "Ac",
                          onPress: () {
                            userInput = '';
                            answer = '';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "+/-",
                          onPress: () {
                            userInput += '+/-';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "%",
                          onPress: () {
                            userInput += '%';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "/",
                          color: Colors.orange,
                          onPress: () {
                            userInput += '/';
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        MyButtons(
                          title: "7",
                          onPress: () {
                            userInput += '7';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "8",
                          onPress: () {
                            userInput += '8';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "9",
                          onPress: () {
                            userInput += '9';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "X",
                          color: Colors.orange,
                          onPress: () {
                            userInput += '* ';
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        MyButtons(
                          title: "4",
                          onPress: () {
                            userInput += '4';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "5",
                          onPress: () {
                            userInput += '5';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "6",
                          onPress: () {
                            userInput += '6';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "-",
                          color: Colors.orange,
                          onPress: () {
                            userInput += '-';
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        MyButtons(
                          title: "1",
                          onPress: () {
                            userInput += '1';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "2",
                          onPress: () {
                            userInput += '2';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "3",
                          onPress: () {
                            userInput += '3';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "+",
                          color: Colors.orange,
                          onPress: () {
                            userInput += '+';
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        MyButtons(
                          title: "Del",
                          onPress: () {
                            userInput = userInput.substring(
                              0,
                              userInput.length - 1,
                            );
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "0",
                          onPress: () {
                            userInput += '0';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: ".",
                          onPress: () {
                            userInput += '.';
                            setState(() {});
                          },
                        ),
                        MyButtons(
                          title: "=",
                          color: Colors.orange,
                          onPress: () {
                            equalPressed();
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void equalPressed() {
    String finalUserInput = userInput;
    finalUserInput = userInput.replaceAll('X', '*');

    Parser p = Parser();
    Expression exp = p.parse(finalUserInput);
    ContextModel cm = ContextModel();
    double eval = exp.evaluate(EvaluationType.REAL, cm);
    answer = eval.toString();
    // setState(() {

    //});
  }
}
